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

	clienteID = "SAN"
	
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	Sector = request("Sector")
	centroCostos = request("centroCostos")
	
	nomFile = "rp_cli_gen_" & fechaDesde & "_" & fechaHasta & ".xls"
	
	Dias =  0
	set rDi = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_DiasHabiles(" & fechaDesde  & "," & fechaHasta & ")    ") 
 	if not rDi.eof then Dias =  rDi("cantidad")
	 
	set rs = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_ServicioPorDia(" & fechaDesde  & "," & fechaHasta & ",'" & Sector & "','" & centroCostos & "')  order by  nombrePrecio  ") 
	
 
	set rsC = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_ServicioPorDia_Cancelado(" & fechaDesde  & "," & fechaHasta & ",'" & Sector & "','" & centroCostos & "')   ") 
	if not rsC.eof then cancelados = rsC("cantidad")
	set rsC = nothing
	
	
	set rsD = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_ServicioPorDia_Demora(" & fechaDesde  & "," & fechaHasta & ",'" & Sector & "','" & centroCostos & "')  order by  demora  ") 
	
	if sector = "" then sector = "General"	
	   


	if clienteID<>"" then
		 Response.ContentType = "application/xls"
		 Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		%>
		 
		<table >
        <tr>
			<td >
				<table >
					<tr>
						 
						<td>Servicio</td>
						<td>Cantidad</td> 	
						<td>Total</td>			
						<td>Promedio</td> 	  
					</tr>
					
				 
					
					<%
					 
					Total = 0
					TotalFinal = 0
					while not rs.eof
							
							
							TotalFinal = TotalFinal + (replace(rs("nombrePrecio"),",",".")*rs("cantidad")) 
							Total = Total + rs("cantidad")%>            
							<tr>
								 
								<td ><%=rs("nombrePrecio")%></td>
								<td><%=rs("cantidad")%></td> 
								<td ><%=replace(rs("nombrePrecio"),",",".")*rs("cantidad")%></td> 
								<td ><%=round(rs("cantidad")/Dias,2)%></td>  
								 
							</tr>
						<%  
						 
						rs.movenext
						response.flush()
					wend%>
					
					<tr>		 
						<td >Total</td>
						<td ><%=Total%></td>
						<td ><%=TotalFinal%></td>						
						<td ><%=round(Total/Dias,2)%></td>
					</tr>
					
					<tr>		 
						<td >&nbsp;</td>
						<td >&nbsp;</td>
						<td >&nbsp;</td>
						<td >&nbsp;</td>
					</tr>
				</table >
				<table >				
					<tr>		 
						<td >Dias Trabajados</td>
						<td ><%=Dias%></td> 
						<td >&nbsp;</td>
					</tr>
					
					<tr>		 
						<td >&nbsp;</td>
						<td >&nbsp;</td>
						<td >&nbsp;</td>
					</tr>
					
					
					<tr>		 
						<td >ANALISIS ANULADOS</td>
						<td >CANTIDAD</td>
						<td >PORCENTAJE</td>
					</tr>
					
					<tr>		 
						<td >TOTAL CASOS DESPACHADOS</td>
						<td ><%=total + Cancelados%></td> 
						<td >100%</td>
					</tr>
					<tr>		 
						<td >CASOS ANULADOS</td>
						<td ><%=Cancelados%></td> 
						<td ><%=round(cancelados*100 /(total + Cancelados),2) %>%</td>
					</tr>
					<tr>		 
						<td >TOTAL CASOS EFECTUADOS</td>
						<td ><%=total%></td> 
						<td ><%=round(total*100 /(total + Cancelados),2) %>%</td>
					</tr>
					
					<tr>		 
						<td >&nbsp;</td>
						<td >&nbsp;</td>
						<td >&nbsp;</td>
					</tr>
					<tr>		 
						<td >&nbsp;</td>
						<td >&nbsp;</td>
						<td >&nbsp;</td>
					</tr>
					
					
					
					
					<tr>
						 
						<td  >DEMORAS</td>
						<td >CANTIDAD</td> 			
						<td >TOT.Min. / TOT.Hs.</td> 	  
					</tr>
					<%
					 
					Total = 0
					while not rsD.eof
							
							
						if rsD("demoraID") <> 0 then
							if rsD("demoraID") = 1 then canMin = 15
							if rsD("demoraID") = 2 then canMin = 30
							if rsD("demoraID") = 3 then canMin = 45
							if rsD("demoraID") = 4 then canMin = 60
							if rsD("demoraID") = 5 then canMin = 90
							if rsD("demoraID") = 6 then canMin = 120
							
							Total = Total + (rsD("cantidad"))
							TotalMin = TotalMin + (canMin*rsD("cantidad"))%>            
							<tr>
								 
								<td ><%=rsD("demora")%></td>
								<td ><%=rsD("cantidad")%></td> 
								<td ><%=canMin*rsD("cantidad")%> / <%=canMin*rsD("cantidad")/60%></td>  
								 
							</tr>
						<%  
						end if
						rsD.movenext
						response.flush()
					wend%>
					<tr>
						 
						<td  >TOTAL</td>
						<td  ><%=Total%></td> 			
						<td  ><%=TotalMin%> / <%=TotalMin/60%></td> 	  
					</tr>
					
				</table>
			</td>
			 
			 
		</tr>				
    </table>
		<%

	end if

end if
conn.close
set conn = nothing%>
 