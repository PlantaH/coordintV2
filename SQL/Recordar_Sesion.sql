/* ============================================================================
   CoordInt - "Mantener la sesión iniciada por 7 días"
   Tabla de tokens de sesión persistente. Se guarda sólo el hash (SHA-1) del
   validador; nunca la contraseña. Idempotente: se puede ejecutar más de una vez.
   ============================================================================ */

IF OBJECT_ID('dbo.UsuariosRecordar', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.UsuariosRecordar (
        Id             int IDENTITY(1,1) NOT NULL CONSTRAINT PK_UsuariosRecordar PRIMARY KEY,
        UsuarioID      int          NOT NULL,
        Selector       char(16)     NOT NULL,
        ValidadorHash  char(40)     NOT NULL,
        Vence          datetime     NOT NULL,
        Creado         datetime     NOT NULL CONSTRAINT DF_UsuariosRecordar_Creado DEFAULT (GETDATE()),
        UserAgent      varchar(255) NULL
    );
    CREATE UNIQUE INDEX UX_UsuariosRecordar_Selector ON dbo.UsuariosRecordar (Selector);
    CREATE INDEX IX_UsuariosRecordar_Usuario ON dbo.UsuariosRecordar (UsuarioID);
END
GO

/* ----------------------------------------------------------------------------
   Cerrar todas las sesiones recordadas de un usuario (p. ej. cambió la clave,
   perdió el celular o se dio de baja):

   DELETE r FROM dbo.UsuariosRecordar r
     JOIN dbo.usuarios u ON u.UsuarioID = r.UsuarioID
    WHERE u.email = 'usuario@dominio.com';

   Cerrar todas las sesiones recordadas de todos los usuarios:

   TRUNCATE TABLE dbo.UsuariosRecordar;
   ---------------------------------------------------------------------------- */
