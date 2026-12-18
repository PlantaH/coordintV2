/* ============================================================================
   CoordInt - Modulo WhatsApp: menu, pagina y permisos
   Crea el menu "WhatsApp" con la pagina "Mensajes" (URL amigable whatsapp/),
   que aparece en Usuarios - Permisos como el resto.
   Para no depender de la estructura exacta de las tablas, copia como modelo
   el menu y la pagina de Usuarios -> ABMUsuarios (PaginaID 1) y cambia solo
   los datos propios de WhatsApp. Las demas columnas (SolapaID, etc.) quedan
   con los mismos valores que Usuarios.
   Otorga el permiso completo a los usuarios que hoy tienen acceso a
   ABMUsuarios; al resto se le da desde la pantalla de permisos.
   Todo en una transaccion: si algo falla no queda nada a medias.
   Idempotente: se puede ejecutar mas de una vez.
   ============================================================================ */

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRANSACTION;

DECLARE @PagModelo int = 1;      -- Usuarios -> ABMUsuarios
DECLARE @MenuModelo int, @MenuID int, @PaginaID int, @Orden int;
DECLARE @cols nvarchar(max), @vals nvarchar(max), @sql nvarchar(max);

SELECT @MenuModelo = menuID FROM dbo.Paginas WHERE paginaID = @PagModelo;
IF @MenuModelo IS NULL
BEGIN
    RAISERROR('No se encontro la pagina modelo (PaginaID 1).', 16, 1);
    ROLLBACK TRANSACTION;
    RETURN;
END

/* Limpieza de una corrida anterior fallida: permisos sin pagina */
DELETE FROM dbo.Permisos WHERE PaginaID IS NULL;

/* ---- Menu ---- */
SELECT @MenuID = menuID FROM dbo.Menu WHERE nombre = 'WhatsApp';

IF @MenuID IS NULL
BEGIN
    SELECT @Orden = ISNULL(MAX(orden), 0) + 1 FROM dbo.Menu;

    SELECT @cols = NULL, @vals = NULL;
    SELECT
        @cols = ISNULL(@cols + ', ', '') + QUOTENAME(c.name),
        @vals = ISNULL(@vals + ', ', '') +
                    CASE LOWER(c.name)
                        WHEN 'menuid'    THEN '(SELECT ISNULL(MAX(menuID), 0) + 1 FROM dbo.Menu)'
                        WHEN 'nombre'    THEN '''WhatsApp'''
                        WHEN 'orden'     THEN CAST(@Orden AS varchar(10))
                        WHEN 'iconomenu' THEN '''fa fa-whatsapp'''
                        WHEN 'borrado'   THEN '0'
                        ELSE QUOTENAME(c.name)
                    END
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID('dbo.Menu')
      AND c.is_identity = 0 AND c.is_computed = 0
      AND TYPE_NAME(c.system_type_id) NOT IN ('timestamp', 'rowversion')
    ORDER BY c.column_id;

    SET @sql = N'INSERT INTO dbo.Menu (' + @cols + N') SELECT ' + @vals
             + N' FROM dbo.Menu WHERE menuID = ' + CAST(@MenuModelo AS nvarchar(10));
    EXEC (@sql);

    SELECT @MenuID = menuID FROM dbo.Menu WHERE nombre = 'WhatsApp';
END

/* ---- Pagina ---- */
SELECT @PaginaID = paginaID FROM dbo.Paginas WHERE LinkAmigable = 'whatsapp';

IF @PaginaID IS NULL
BEGIN
    SELECT @cols = NULL, @vals = NULL;
    SELECT
        @cols = ISNULL(@cols + ', ', '') + QUOTENAME(c.name),
        @vals = ISNULL(@vals + ', ', '') +
                    CASE LOWER(c.name)
                        WHEN 'paginaid'     THEN '(SELECT ISNULL(MAX(paginaID), 0) + 1 FROM dbo.Paginas)'
                        WHEN 'menuid'       THEN CAST(@MenuID AS varchar(10))
                        WHEN 'nombre'       THEN '''Mensajes'''
                        WHEN 'link'         THEN '''WSP_Mensajes_Principal.asp'''
                        WHEN 'linkamigable' THEN '''whatsapp'''
                        WHEN 'orden'        THEN '1'
                        WHEN 'icono'        THEN '''fa-circle'''
                        WHEN 'borrado'      THEN '0'
                        ELSE QUOTENAME(c.name)
                    END
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID('dbo.Paginas')
      AND c.is_identity = 0 AND c.is_computed = 0
      AND TYPE_NAME(c.system_type_id) NOT IN ('timestamp', 'rowversion')
    ORDER BY c.column_id;

    SET @sql = N'INSERT INTO dbo.Paginas (' + @cols + N') SELECT ' + @vals
             + N' FROM dbo.Paginas WHERE paginaID = ' + CAST(@PagModelo AS nvarchar(10));
    EXEC (@sql);

    SELECT @PaginaID = paginaID FROM dbo.Paginas WHERE LinkAmigable = 'whatsapp';
END

/* ---- Permisos: mismos usuarios que administran Usuarios ---- */
INSERT INTO dbo.Permisos (UsuarioID, PaginaID, Consulta, Alta, Baja, Modi)
SELECT p.UsuarioID, @PaginaID, 1, 1, 1, 1
FROM dbo.Permisos p
WHERE p.PaginaID = @PagModelo
  AND p.Consulta = 1
  AND NOT EXISTS (SELECT 1 FROM dbo.Permisos x WHERE x.UsuarioID = p.UsuarioID AND x.PaginaID = @PaginaID);

COMMIT TRANSACTION;

SELECT m.menuID, m.nombre AS Menu, p.paginaID, p.Nombre AS Pagina, p.Link, p.LinkAmigable,
       (SELECT COUNT(*) FROM dbo.Permisos x WHERE x.PaginaID = p.paginaID) AS UsuariosConPermiso
FROM dbo.Paginas p
INNER JOIN dbo.Menu m ON m.menuID = p.menuID
WHERE p.LinkAmigable = 'whatsapp';
GO
