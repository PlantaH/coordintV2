<%
response.ContentType = "charset=iso-8859-1"
response.buffer = true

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
	
	Dias =  0
	set rDi = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_DiasHabiles(" & fechaDesde  & "," & fechaHasta & ")    ") 
 	if not rDi.eof then Dias =  rDi("cantidad")
	 
	set rs = conn.execute("select * from dbo.CLI_Reporte_Estadistica_General_ServicioPorDia(" & fechaDesde  & "," & fechaHasta & ",'" & Sector & "','" & centroCostos & "')  order by  nombrePrecio  ") 
  
	set rsC = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_ServicioPorDia_Cancelado(" & fechaDesde  & "," & fechaHasta & ",'" & Sector & "','" & centroCostos & "')   ") 
	if not rsC.eof then cancelados = rsC("cantidad")
	set rsC = nothing
	
	
	set rsD = conn.execute(" select * from dbo.CLI_Reporte_Estadistica_General_ServicioPorDia_Demora(" & fechaDesde  & "," & fechaHasta & ",'" & Sector & "','" & centroCostos & "')   order by  demora  ") 
	
	if sector = "" then sector = "General"
end if


if clienteID<>"" then%>

<!DOCTYPE html>
<html>
  <head>
    <style>
    body {
       
         
        /* to centre page on screen*/
        margin-left: 0;
        margin-right: 0;
    }
    
	.td 	{
		border-left:1px solid black;
		border-top:1px solid black;
	}
	.table{
		border-right:1px solid black;
		border-bottom:1px solid black;
	}
	</style>
  </head>
  <body>
	<h2>Reporte Servicios desde <%=request("fechaDesde")%> hasta  <%=request("fechaHasta")%> - <%=ucase(sector)%></h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						 
						<td class="td" width="20%">Servicio</td>
						<td class="td" width="30%">Cantidad</td> 
						<td class="td" width="30%">Total</td>						
						<td class="td" width="30%">Promedio</td> 	  
					</tr>
					
				 
					
					<%
					 
					Total = 0
					TotalFinal = 0
					while not rs.eof
							
							
							TotalFinal = TotalFinal + (replace(rs("nombrePrecio"),",",".")*rs("cantidad"))
							Total = Total + rs("cantidad")%>            
							<tr>
								 
								<td class="td"><%=rs("nombrePrecio")%></td>
								<td class="td"><%=rs("cantidad")%></td> 
								<td class="td"><%=replace(rs("nombrePrecio"),",",".")*rs("cantidad")%></td> 
								<td class="td"><%=round(rs("cantidad")/Dias,2)%></td>  
								 
							</tr>
						<%  
						 
						rs.movenext
						response.flush()
					wend%>
					
					<tr>		 
						<td class="td">Total</td>
						<td class="td"><%=Total%></td> 
						<td class="td"><%=TotalFinal%></td> 
						<td class="td"><%=round(Total/Dias,2)%></td>
					</tr>
					
					<tr>		 
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
					</tr>
				</table>
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">				
					<tr>		 
						<td class="td">Dias Trabajados</td>
						<td class="td"><%=Dias%></td> 
						<td class="td">&nbsp;</td>
					</tr>
					
					<tr>		 
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
					</tr>
					
					
					<tr>		 
						<td class="td">ANALISIS ANULADOS</td>
						<td class="td">CANTIDAD</td>
						<td class="td">PORCENTAJE</td>
					</tr>
					
					<tr>		 
						<td class="td">TOTAL CASOS DESPACHADOS</td>
						<td class="td"><%=total + Cancelados%></td> 
						<td class="td">100%</td>
					</tr>
					<tr>		 
						<td class="td">CASOS ANULADOS</td>
						<td class="td"><%=Cancelados%></td> 
						<%if (total + Cancelados) > 0 then%>
							<td class="td"><%=round(cancelados*100 /(total + Cancelados),2) %>%</td>
						<%else%>
							<td class="td">0%</td>
						<%end if%>
					</tr>
					<tr>		 
						<td class="td">TOTAL CASOS EFECTUADOS</td>
						<td class="td"><%=total%></td> 
						<%if (total + Cancelados) > 0 then%>
							<td class="td"><%=round(total*100 /(total + Cancelados),2) %>%</td>
						<%else%>
							<td class="td">0%</td>
						<%end if%>	
					</tr>
					
					<tr>		 
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
					</tr>
					<tr>		 
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
						<td class="td">&nbsp;</td>
					</tr>
					
					
					
					
					<tr>
						 
						<td class="td" width="20%">DEMORAS</td>
						<td class="td" width="30%">CANTIDAD</td> 			
						<td class="td" width="30%">TOT.Min. / TOT.Hs.</td> 	  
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
								 
								<td class="td"><%=rsD("demora")%></td>
								<td class="td"><%=rsD("cantidad")%></td> 
								<td class="td"><%=canMin*rsD("cantidad")%> / <%=canMin*rsD("cantidad")/60%></td>  
								 
							</tr>
						<%  
						end if
						rsD.movenext
						response.flush()
					wend%>
					<tr>
						 
						<td class="td" width="20%">TOTAL</td>
						<td class="td" width="30%"><%=Total%></td> 			
						<td class="td" width="30%"><%=TotalMin%> / <%=TotalMin/60%></td> 	  
					</tr>
					
				</table>
			</td>
			 
			 
		</tr>				
    </table>
	<br />
	<center><input type="button" id="imprimir" value="IMPRIMIR" onclick="imprimir()" /></center>
  </body>
</html>

<%end if

conn.close
set conn = nothing%>

<script>
function imprimir(){
	document.getElementById('imprimir').style.display = 'none';
	window.print()
	document.getElementById('imprimir').style.display = 'block';
}
</script>
 