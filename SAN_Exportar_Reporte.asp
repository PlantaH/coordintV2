
<%
if session("SAN_Reporte")<>"" then
	Modo =  1 
	  
	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = Application("String")
	conn.open

	IDS = ""


	sSql = session("SAN_Reporte") 

	set rs =conn.execute(sSql)
	 
	if modo = 1 then
		Response.ContentType = "application/vnd.ms-excel"
		Response.AddHeader "Content-Disposition", "attachment; filename=listadoBancaPrivadaExportado.xls;"
	end if 
	%>
	<table width="100%">
		<tr style="background-color:yellow">
			<td>Identificador</td>
			<td>Fecha_Retiro</td>
			<td>Horario_Retiro</td> 

			<td>Estado</td>
			<td>Asignado</td>				  
			<td>Solicitante</td>
			<td>DireccionSolicitante</td>				  

			<td>Otro_Solicitante_Direcc_Solicitante</td>
			<td>Nivel_Urgencia</td>


			<td>Direccion_Retiro</td>

			<td>Otra_Direccion_Retiro</td>


			<td>Direccion_Intermedia1</td> 

			<td>Direccion_Entrega</td> 

			<td>Horario_Entrega</td>
			<td>Direccion_Retorno</td>
			<td>Acuse_Recepcion</td>
			<td>Debe_retornar_con</td>
		</tr>
	<% 
	while not RS.EOF
		r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
		estado = rs("estado")
		if rs("Historico") then estado = estado & " - Finalizado"
	
		%>
		<tr>	
			<td><%=RS("ID")%></td>
			<td><%=RS("Fecha_Retiro")%></td>
			<td><%=RS("Horario_Retiro")%></td>
			<td><%=estado%></td>	
			<td><%=r_asignado%></td>			
			<td><%=RS("Solicitante")%></td>
			<td><%=RS("direccionSolicitante")%></td>
			<td><%=RS("Otro_Solicitante_Direcc_Solicitante")%></td>
			<td><%=RS("Nivel_Urgencia")%></td>
			<td><%=RS("DireccionRetiro")%></td>
			<td><%=RS("Otra_Direccion_Retiro")%></td>
			<td><%=RS("Direccion_Intermedia1")%></td>
			<td><%=RS("DireccionEntrega")%></td>
			<td><%=RS("Horario_Entrega")%></td>
			<td><%=RS("Direccion_Retorno")%></td>
			<td><%=RS("Acuse_Recepcion")%></td>
			<td><%=RS("Debe_retornar_con")%></td>
		</tr>
		<%
	 

		 
		rs.MoveNext
		 
	wend
	set rs =nothing  

	%>
	</table>
<%end if%>