
<% 
 
session("fil_tableroContro_EmpresaID") = request("EmpresaID")
session("fil_tableroContro_Periodo") = request("Periodo")


response.redirect "controlrepartidor-cerrados/"
%>