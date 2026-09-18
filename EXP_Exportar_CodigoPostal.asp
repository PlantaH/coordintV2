
<%
Modo =  1 
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""


sSql = "SELECT count(sucursal) as cantidad , sucursal,codigoPostal FROM  Lista_Envios group by  sucursal,codigoPostal order by sucursal"

set rs =conn.execute(sSql)
 
if modo = 1 then
	Response.ContentType = "application/vnd.ms-excel"
	Response.AddHeader "Content-Disposition", "attachment; filename=listadoCodigoPostal.xls;"
end if 
%>
<table width="100%">
	<tr style="background-color:yellow">
		<td>SUCURSAL</td>
		<td>CODIGOPOSTAL</td>
		<td>CANTIDAD</td>
		 
	</tr>
<% 
while not RS.EOF
	sucursal = rs("Sucursal")
	if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4)
	%>
	<tr>
		<td><%=sucursal%></td>
		<td><%=RS("codigoPostal")%></td>
		<td><%=RS("cantidad")%></td>
		 
	</tr>
	<%
 

	 
	rs.MoveNext
	 
wend
 set rs = nothing 
conn.close
set conn = nothing
%>
</table>