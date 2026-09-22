<%@ Language="VBScript" %>
<%
empresa_logo = session("empresa_logo")

session.Contents.RemoveAll()

session("ClienteID") = session.SessionID * -1	
session("HotelID") = session.SessionID * -1	
session.timeout = 60 '* 24 * 30 ' Extender timeout de la sesión ASP a 30 días si aplica

session("SessionID") = session.SessionID
session("TripPlannerID") = 0
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Cerrando Sesión...</title>
</head>
<body>
  <script>
    // Eliminar los datos del usuario guardados localmente al cerrar sesión
    localStorage.removeItem('userData');
    window.location.href = "login.asp";
  </script>
</body>
</html>