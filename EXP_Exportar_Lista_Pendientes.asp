
<%
Modo =  1 
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""


sSql = "SELECT usuarioid, asignado , guia, fechacarga, estado,tipoenvio,motivoNo  FROM  Lista_Envios s  where s.historico = 0 and s.exportado=0 and s.cierreID=0 order  by asignado,fechacarga,estadoid"

set rs =conn.execute(sSql)
 
if modo = 1 then
	Response.ContentType = "application/vnd.ms-excel"
	Response.AddHeader "Content-Disposition", "attachment; filename=listadoPendientesExportado.xls;"
end if 
%>
<table width="100%">
	<tr style="background-color:yellow">
		<td>ASIGNADO</td>
		<td>PIEZA</td>
		<td>TIPO</td>
		<td>FECHA_CARGA</td>
		<td>ESTADO</td>
	</tr>
<% 
ant = ""
total = 0
while not RS.EOF
	total = total + 1
	ant = rs("usuarioid")
	asigant = rs("asignado")%>
	<tr>
		<td><%=RS("asignado")%></td>
		<td><%=RS("guia")%></td>
		<td><%=RS("tipoenvio")%></td>
		<td><%=RS("fechacarga")%></td>
		<td><%=RS("estado")%><%=RS("motivoNo")%></td>
	</tr>
	<%
	rs.MoveNext
	
	if not rs.eof then
		if ant <> rs("usuarioid") then%>
		<tr style="background-color: #f8b2a1 ">
			<td>Total <%=asigant%></td>
			<td><%=total%></td>
			<td></td>
			<td></td>
			<td></td>
		</tr>
		<%total = 0
		end if
	end if
	 
wend%>

<tr style="background-color:#f8b2a1">
			<td>Total <%=asigant%></td>
			<td><%=total%></td>
			<td></td>
			<td></td>
			<td></td>
		</tr><%
		
 set rs = nothing 
conn.close
set conn = nothing
%>
</table>