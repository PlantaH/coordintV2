<%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

conn.execute("insert into h(campo, valor) values('" & request("lat") & "','" & request("lon") & "')")

conn.close
set conn = nothing
%>

