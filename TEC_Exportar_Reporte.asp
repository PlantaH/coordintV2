
<%
if session("TEC_Reporte")<>"" then
	Modo =  1 
	  
	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = Application("String")
	conn.open

	IDS = ""


	sSql = session("TEC_Reporte")

	set rs =conn.execute(sSql)
	 
	if modo = 1 then
		Response.ContentType = "application/vnd.ms-excel"
		Response.AddHeader "Content-Disposition", "attachment; filename=listadoExportado.xls;"
	end if 
	%>
	<table width="100%">
		<tr style="background-color:yellow">
			<td>DESTINATARIO</td>
			<td>DIRECCION</td>
			<td>TELFONO</td>
			<td>TIPO</td>
			<td>PIEZA</td>
			
			<td>ESTADO</td>
		</tr>
	<% 
	while not RS.EOF
		%>
		<tr>
			<td><%=RS("d_nombre")%></td>
			<td><%=RS("d_map_ad_address")%></td>
			<td><%=RS("telefono")%></td>
			<td><%=RS("tipo")%></td>	
			<td><%=RS("guia")%></td>			
			<td><%=RS("estado")%></td>
		</tr>
		<%
	 

		 
		rs.MoveNext
		 
	wend
	set rs =nothing  

	%>
	</table>
<%end if%>