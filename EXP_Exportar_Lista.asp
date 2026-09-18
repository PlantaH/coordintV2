
<%
Modo =  1 
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""

rrte = request("te")

if rrte = "0" then
	sSql = "SELECT * FROM  Lista_Envios s  where   s.historico = 1 and s.exportado=0 and s.cierreID=0 and estadoID=5 and s.tipoEnvio='' order by guia"
else
	sSql = "SELECT * FROM  Lista_Envios s  where   s.historico = 1 and s.exportado=0 and s.cierreID=0 and estadoID=5 and s.tipoEnvio<>'' order by guia"
end if

set rs =conn.execute(sSql)
 
if modo = 1 then
	Response.ContentType = "application/vnd.ms-excel"
	Response.AddHeader "Content-Disposition", "attachment; filename=listadoExportado.xls;"
end if 
%>
<table width="100%">
	<tr style="background-color:yellow">
		<td>CODIGO</td>
		<td>PIEZA</td>
		<td>TIPO</td>
		<td>NOMBRE</td>
		<td>DIRECCION</td>
		<td>SUC</td>
	</tr>
<% 
while not RS.EOF
	sucursal = rs("Sucursal")
	if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4)
	%>
	<tr>
		<td><%=RS("codseg_Empresar")%></td>
		<td><%=RS("guia")%></td>
		<td><%=RS("tipoEnvio")%></td>
		<td><%=RS("d_nombre")%></td>
		<td><%=RS("d_map_ad_address")%></td>
		<td><%=sucursal%></td>
	</tr>
	<%
 

	 
	rs.MoveNext
	 
wend
 set rs = nothing 
conn.close
set conn = nothing
%>
</table>