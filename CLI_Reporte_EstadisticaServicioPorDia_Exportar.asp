<%

Function Fecha2US(f)
	Dim fe, v
	fe = f
	if instr(fe , "/")>0 then v = split(fe,"/")
	if instr(fe , "-")>0 then v = split(fe,"-")	
	Fecha2US = v(1) & "/" & v(0) & "/" & v(2)
End Function
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""




if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = "OK"
	 
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	Sector = request("Sector")
	centroCostos = request("centroCostos")
	
	nomFile = "rp_cli_" & fechaDesde & "_" & fechaHasta & ".xls"
	
	sSql = "SELECT * FROM  Lista_Envios_Cliente s  where Exportado=1 and (Fecha_RetiroInt>=" & fechaDesde & " and Fecha_RetiroInt<=" & fechaHasta & " )   "
	if Sector <>"" then sSql = sSql & " and sector='" & Sector & "' "
	if centroCostos <>"" then sSql = sSql & " and centroCostos='" & centroCostos & "' "
  
	 set rs = conn.execute(sSql) 	
	   


	if clienteID<>"" then
		 Response.ContentType = "application/xls"
		 Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		%>
		 
		<table>
			<tr>
				<td>Identificador</td>
				<td>Fecha_Carga</td>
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
				<td>Cuenta Contable</td>
				<td>Centro Costo</td>					
				<td>Precio</td>	
				<td>Demora</td>
			</tr>
		
			<%total=0
			TotalFinal = 0
			while not RS.EOF 
				r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
				estado = rs("estado")
				if rs("Historico") then estado = estado & " - Finalizado"
				
				
				TotalFinal = TotalFinal + replace(rs("precio"),",",".") %> 
	
				<tr>
					<td><%=RS("codigoID") %></td>
					<td><%=Fecha2US(FormatDateTime(RS("FechaControl"),2)) %>&nbsp;<%=FormatDateTime(RS("FechaControl"),4) %></td>
					<td><%=RS("Fecha_Retiro") %></td>
					<td><%=RS("Horario_Retiro") %></td>
					<td><%=estado%></td>
					<td><%=r_asignado%></td>
					<%if RS("Solicitanteid") = 10 then %>
						<td><%=RS("otro_Solicitante") %></td>
					<%else%>
						<td><%=RS("Solicitante") %></td>
					<%end if%>
					<td><%=RS("direccionSolicitante") %></td>
					<td><%=RS("Otro_Solicitante_Direcc_Solicitante") %></td>
					<td><%=RS("Nivel_Urgencia") %></td>
					<td><%=RS("DireccionRetiro") %></td>
					<td><%=RS("Otra_Direccion_Retiro") %></td>
					<td><%=RS("Direccion_Intermedia1") %></td>
					<td><%=RS("DireccionEntrega") %></td>
					<td><%=RS("Horario_Entrega") %></td>
					<td><%=RS("Direccion_Retorno") %></td>
					<td><%=RS("Acuse_Recepcion") %></td>
					<td><%=RS("Debe_retornar_con") %></td>
					<td><%=RS("sector") %></td>
					<td><%=RS("centroCostos") %></td>
					<td><%=RS("precio") %></td>
					<td><%=RS("demora") %></td>
					 
					 
				</tr>
			
				<%
				 
			 
				rs.MoveNext
				 
			wend%>
			<tr>
				<td>TOTAL</td>
				<%for i=1 to 19%>
					<td></td>
				<%next%>
				<td><%=TotalFinal%></td>
				<td></td>
			</tr>			 
		</table>
		<%

	end if

end if
conn.close
set conn = nothing%>
 