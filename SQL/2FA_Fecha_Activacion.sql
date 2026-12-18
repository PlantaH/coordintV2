/* ============================================================================
   CoordInt - Fecha de activación de la verificación en dos pasos
   Se completa cuando el usuario vincula su autenticador y se muestra en el
   ABM de usuarios ("Activa desde el dd/mm/aaaa").
   Es idempotente: se puede ejecutar más de una vez.
   Requiere haber ejecutado antes 2FA_Usuarios.sql.
   ============================================================================ */

IF COL_LENGTH('dbo.usuarios', 'TotpActivado') IS NULL
    ALTER TABLE dbo.usuarios ADD TotpActivado datetime NULL;
GO

/* Los usuarios que ya tenían el autenticador activado antes de este script
   quedan sin fecha (el ABM muestra sólo "Activa"). Si se quiere, se puede
   poner una fecha de referencia:

   UPDATE dbo.usuarios SET TotpActivado = '20261130'
    WHERE TotpEnabled = 1 AND TotpActivado IS NULL;
*/
