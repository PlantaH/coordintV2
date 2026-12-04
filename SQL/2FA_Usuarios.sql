/* ============================================================================
   CoordInt - Autenticación en dos pasos (TOTP)
   Agrega a la tabla usuarios las columnas que usa el login con autenticador.
   Es idempotente: se puede ejecutar más de una vez.
   ============================================================================ */

IF COL_LENGTH('dbo.usuarios', 'TotpSecret') IS NULL
    ALTER TABLE dbo.usuarios ADD TotpSecret varchar(64) NULL;
GO

IF COL_LENGTH('dbo.usuarios', 'TotpEnabled') IS NULL
    ALTER TABLE dbo.usuarios ADD TotpEnabled bit NOT NULL
        CONSTRAINT DF_usuarios_TotpEnabled DEFAULT (0);
GO

IF COL_LENGTH('dbo.usuarios', 'TotpLastStep') IS NULL
    ALTER TABLE dbo.usuarios ADD TotpLastStep bigint NULL;
GO

/* ----------------------------------------------------------------------------
   Resetear el autenticador de un usuario (perdió o cambió el celular).
   En su próximo ingreso se le pedirá escanear un QR nuevo.

   UPDATE dbo.usuarios
      SET TotpSecret = NULL, TotpEnabled = 0, TotpLastStep = NULL
    WHERE email = 'usuario@dominio.com';

   Ver quién ya lo tiene activado:

   SELECT UsuarioID, email, TotpEnabled FROM dbo.usuarios WHERE estado = 1 ORDER BY TotpEnabled, email;
   ---------------------------------------------------------------------------- */
