
  <%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


set rs =conn.execute("  select * from  Solicitudes_API order by id desc")
 
while not RS.EOF
	response.write rs("id")	 & " - " & rs("codseg") & " - " & rs("campo1")& " - guia: " & rs("guia_Numero")
	%>
	<textarea><%=rs("linea")%></textarea>
	<%
	response.write "<hr>"
	rs.MoveNext
wend
 

Set RS = Nothing 
conn.close
set conn = Nothing

 

%>