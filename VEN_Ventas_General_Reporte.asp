
<%
if session("VEN_Reporte")<>"" then
	Modo =  1 
	  
	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = Application("String")
	conn.open

	IDS = ""


	sSql = session("VEN_Reporte")

	set rs =conn.execute(sSql)
	 
	if modo = 1 then
		Response.ContentType = "application/vnd.ms-excel"
		Response.AddHeader "Content-Disposition", "attachment; filename=listadoGenealExportado.xls;"
	end if 
	%>
	<table width="100%">
		<tr style="background-color:yellow">
			 <td>GUIA</td>
			  <td>Nro</td>
			  <td>Tipo</td>	
			  <td>Lote / Sucursal</td>
			  <td>Fecha Carga</td>				  
			  <td>Direccion</td>
			  <td>Destinatario</td>
			  <td>Asignado</td>
			  <td>Estado</td>
			  <td>Finalizado</td>
			  <td>Dif</td>
		</tr>
	<% 
	while not RS.EOF
		r_direccion = "<font color=blue>"  & rs("d_map_ad_address") & "</font>"
		r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
		%>
		<tr>
			<td><%=RS("codSeg")%></td>
			<td><%=RS("guia")%></td>
			<td><%=RS("tipoEnvio")%></td>
			<td>"<%=RS("loteid")%>/<%=RS("sucursal")%>"</td>
			<td>"<%=RS("fechaCarga")%>"</td>
			<td><%=r_direccion%></td>	
			<td><%=RS("d_nombre")%></td>			
			<td><%=r_asignado%></td>
			<td><%=RS("estado")%><%=RS("motivoNo")%></td>
			<td><%=RS("fechaEntrega")%></td>
			<td><%=RS("diferencia")%></td>
		</tr>
		<%
	 

		 
		rs.MoveNext
		 
	wend
	set rs =nothing  

	%>
	</table>
<%end if%>