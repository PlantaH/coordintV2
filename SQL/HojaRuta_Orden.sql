/* ============================================================================
   CoordInt - Orden de recorrido de la hoja de ruta (arrastrando filas)
   Guarda, por mensajero y fecha de hoja, la posición de cada guía.
   Idempotente: se puede ejecutar más de una vez.
   ============================================================================ */

IF OBJECT_ID('dbo.HojaRutaOrden', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.HojaRutaOrden (
        usuarioID  int          NOT NULL,
        fecha      int          NOT NULL,   -- aaaammdd, igual que FechaFiltro
        guia       varchar(50)  NOT NULL,
        orden      int          NOT NULL,
        modificado datetime     NOT NULL CONSTRAINT DF_HojaRutaOrden_modificado DEFAULT (GETDATE()),
        CONSTRAINT PK_HojaRutaOrden PRIMARY KEY (usuarioID, fecha, guia)
    );
END
GO
