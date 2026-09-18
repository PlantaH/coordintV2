
<%
Modo =  1
ano = request("ano")*100
mes = request("mes")

Periodo = ano+mes
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""

sSql =  "exec Cierre_Alta " & Periodo & "," & session("usuarioID")
set rs =conn.execute(sSql)
  

Set RS = Nothing 
conn.close
set conn = Nothing

response.redirect "ventascerradas/" 

%>