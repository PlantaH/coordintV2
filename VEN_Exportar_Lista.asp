
<%
Modo =  1 
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""


sSql = "select  campo14 as tipoEn,Guia_Numero,d_Nombre,d_map_ad_address,CodSeg,convert(varchar,FechaControl ,103) as fecha from Solicitudes_API where Exportado=0 and ConProblema=0"

set rs =conn.execute(sSql)
 
if modo = 1 then
	Response.ContentType = "application/vnd.ms-excel"
	Response.AddHeader "Content-Disposition", "attachment; filename=listadoExportado.xls;"
end if 
%>
<table width="100%">
	<tr style="background-color:yellow">
		<td>PIEZA</td>
		<td>PACK</td>
		<td>NOMBRE</td>
		<td>DIRECCION</td>
		<td>CODSEG</td>
		<td>FECHA</td>
	</tr>
<% 
while not RS.EOF
	
	%>
	<tr>
		<td><%=RS("Guia_Numero")%></td>
		<td><%=RS("tipoEn")%></td>
		<td><%=RS("d_nombre")%></td>
		<td><%=RS("d_map_ad_address")%></td>
		<td><%=rs("CodSeg")%></td>
		<td><%=rs("fecha")%></td>
	</tr>
	<%
 

	 
	rs.MoveNext
	 
wend
 set rs = nothing 
conn.close
set conn = nothing
%>
</table>