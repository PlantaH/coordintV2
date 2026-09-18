<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	 
	totalCapital = 0
	set rs = conn.execute(" select sum(cantidad) as total from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo='CAPITAL' " ) 
	if not rs.eof then  totalCapital = rs("total")
	
	 	
	
	totalProvincia = 0
	set rs = conn.execute(" select sum(cantidad) as total from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo<>'CAPITAL' " ) 
	if not rs.eof then  totalProvincia = rs("total")
	
	  
end if


if clienteID<>"" then%>

<!DOCTYPE html>
<html>
  <head>
    <style>
    body {
        height: 842px;
         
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
	<h2>Reporte desde <%=request("fechaDesde")%> hasta  <%=request("fechaHasta")%> </h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        
		<tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					
					
					<tr> 
						<td class="td" width="30%">TIPO</td>
						<td class="td" width="35%" align="center">CANTIDAD</td>
						<td class="td" width="35%" align="center">PORCENTAJE</td> 
					</tr>
					
					<tr> 
						<td class="td" width="30%">CAPITAL</td>
						<td class="td" align="center"><%=totalCapital%></td>
						<td class="td" align="center"><%=formatNumber(totalCapital*100/ (totalCapital+totalProvincia),2) %>%</td> 
					</tr>
					
					<tr> 
						<td class="td" width="30%">PROVINCIA</td>
						<td class="td" align="center"><%=totalProvincia%></td>
						<td class="td" align="center"><%=formatNumber(totalProvincia*100/ (totalCapital+totalProvincia),2) %>%</td> 
					</tr>
					
					<tr> 
						<td class="td" width="30%"></td>
						<td class="td" align="center"><%=totalCapital+totalProvincia%></td>
						<td class="td" align="center">100%</td> 
					</tr>
				</table>
			</td>
		</tr>
		<tr>
			<td width="100%">&nbsp;</td>
		</tr>
		<tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					
					
					<tr>
						 
						<td class="td" width="30%">TIPO</td>	
						 
						<td class="td" width="35%" align="center">CODIGOPOSTAL</td>
						<td class="td" align="center">CANTIDAD</td>
						<td class="td" align="center">PORCENTAJE</td> 
						<td class="td" align="center">PORCENTAJE GENERAL</td> 
					</tr>
					
				 
					
					<%
					set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo='CAPITAL' order by tipo,cantidad desc" )
					while not rs.eof%> 
						<tr>
							 
							<td class="td"><%=rs("Tipo")%></td>
							<td class="td"  align="center"><%=rs("codigoPostal")%></td>					
							<td class="td"  align="center"><%=rs("cantidad")%></td>
							<td class="td"  align="center"><%=formatNumber(rs("cantidad")*100/totalCapital,2)%>%</td>
							<td class="td"  align="center"><%=formatNumber(rs("cantidad")*100/(totalCapital+totalProvincia),2)%>%</td> 
						</tr>
						<%rs.movenext
					wend
					set rs = nothing%>
					
					<tr>
						 
						<td class="td">TOTAL</td>
						<td class="td"  align="center"> </td>					
						<td class="td"  align="center"><%=totalCapital%></td>
						<td class="td"  align="center"></td>		
						<td class="td"  align="center"></td> 
					</tr>
					
				</table>
			</td>
			 
			 
		</tr>	

		
		<tr>
			<td width="100%">&nbsp;</td>
		</tr>
		<tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						 
						<td class="td" width="30%">TIPO</td>	
						 
						<td class="td" width="35%" align="center">CODIGOPOSTAL</td>
						<td class="td" align="center">CANTIDAD</td>
						<td class="td" align="center">PORCENTAJE</td> 
						<td class="td" align="center">PORCENTAJE GENERAL</td> 
					</tr>
					
				 
					
					<%
					set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo<>'CAPITAL' order by tipo,cantidad desc" )
					while not rs.eof%> 
						<tr>
							 
							<td class="td"><%=rs("Tipo")%></td>
							<td class="td"  align="center"><%=rs("codigoPostal")%></td>					
							<td class="td"  align="center"><%=rs("cantidad")%></td>
							<td class="td"  align="center"><%=formatNumber(rs("cantidad")*100/totalProvincia,2)%>%</td>
							<td class="td"  align="center"><%=formatNumber(rs("cantidad")*100/(totalCapital+totalProvincia),2)%>%</td>
							 
						</tr>
						<%rs.movenext
					wend
					set rs = nothing%>
					
					<tr>
						 
						<td class="td">TOTAL</td>
						<td class="td"  align="center"> </td>					
						<td class="td"  align="center"><%=totalProvincia%></td>
						<td class="td"  align="center"></td>		
						<td class="td"  align="center"></td> 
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
 