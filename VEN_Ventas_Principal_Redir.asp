<%
session("VEN_Modo") = request("m")

response.redirect "ventas/?modo=aa" '& request("m")
%>

