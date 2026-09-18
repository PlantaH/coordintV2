 

<%
'response.write "proximamente..."
'response.end

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


sSql = "update Solicitudes_Canceladas set borrado=1 where ID="&request("ID")
conn.execute(sSql) 
 
conn.close
set conn = nothing

backURL = Application("Dominio")  & "canceladas/"

 
response.redirect backURL  
%>