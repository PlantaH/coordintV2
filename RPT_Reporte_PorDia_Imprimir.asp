<%
response.ContentType = "charset=iso-8859-1"
Function ArmarFecha(Fecha)
	ArmarFecha = right(Fecha,2) & "/" & mid(Fecha,5,2) & "/" & left(Fecha,4)
End Function

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta = replace(request("fechaHasta"),"-","")
 
	 
	 
	set rs = conn.execute(" select * from dbo.RPT_Reporte_PorDia(" & clienteID & "," & fechaDesde & "," & fechaHasta & ") order by fechacargaint")
	 
	 
		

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
	<h2>Reporte diario Naranja desde el <%=ArmarFecha(fechaDesde)%> hasta el <%=ArmarFecha(fechaHasta)%></h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						<td class="td">DIA</td>						 
						<td class="td">016</td>
						<td class="td">017</td>						 
						<td class="td">TOTAL</td>
						<td class="td">ENTREGADOS</td>
						<td class="td">DEVUELTOS</td>
						<td class="td">PENDIENTES</td>
						<td class="td">TOTAL</td>
						<td class="td">%ENTREGA</td>
						<td class="td">%DEVOLUCION</td>
						<td class="td">F.ZONA</td>
						<td class="td">MISSING</td>
						<td class="td">REAL</td>
						<td class="td">%ENTREGADO</td>
						<td class="td">%NO ENTREGADO</td>
					</tr>
					<%
					 
					total016 = 0
					
						while not rs.eof
						total016 = total016 + rs("total016")
						total017 = total017 + rs("total017")
						total = total + rs("total")
						totalEntregados = totalEntregados + rs("totalEntregados")
						totalNoEntregados = totalNoEntregados + rs("totalNoEntregados")
						totalPendiente = totalPendiente + rs("totalPendiente")
						total2 = total2 + rs("totalEntregados") + rs("totalNoEntregados")
						totalNoEntregadosFuera	= totalNoEntregadosFuera + rs("totalNoEntregadosFuera")
						totalReal=totalReal + rs("total")-rs("totalNoEntregadosFuera")
						%>            
						<tr>
							<td class="td"><%=ArmarFecha(rs("fechacargaint"))%></td>						
							<td class="td"><%=rs("total016")%></td>
							<td class="td"><%=rs("total017")%></td>
							<td class="td"><%=rs("total")%></td>
							<td class="td"><%=rs("totalEntregados")%></td>
							<td class="td"><%=rs("totalNoEntregados")%></td>
							<td class="td"><%=rs("totalPendiente")%></td>
							<td class="td"><%=rs("totalEntregados") + rs("totalNoEntregados")%></td>
							<td class="td"><%=round(rs("totalEntregados")/rs("total")*100,0)%>%</td>
							<td class="td"><%=round(rs("totalNoEntregados")/rs("total")*100,0)%>%</td>
							<td class="td"><%=rs("totalNoEntregadosFuera")%></td>
							<td class="td">0</td>
							<td class="td"><%=rs("total")-rs("totalNoEntregadosFuera")%></td>
							
							<td class="td"><%=round(rs("totalEntregados")/(rs("total")-rs("totalNoEntregadosFuera"))*100,0)%>%</td>
							<td class="td"><%=round((rs("totalNoEntregados")-rs("totalNoEntregadosFuera"))/(rs("total")-rs("totalNoEntregadosFuera"))*100,0)%>%</td>
							
							
								 
							 
						</tr>
						<%rs.movenext
					wend%>
					
					
					 
					<tr> 					
						<td class="td">TOTAL</td>						
						<td class="td"><%=total016%></td>
						<td class="td"><%=total017%></td>
						<td class="td"><%=total%></td>
						<td class="td"><%=totalEntregados%></td>
						<td class="td"><%=totalNoEntregados%></td>
						<td class="td"><%=totalPendiente%></td>
						<td class="td"><%=total2%></td>
						<td class="td"><%=round(totalEntregados/total*100,0)%>%</td>
						<td class="td"><%=round(totalNoEntregados/total*100,0)%>%</td>
						<td class="td"><%=totalNoEntregadosFuera%></td>
						<td class="td">0</td>
						<td class="td"><%=totalReal%></td>
						<td class="td"><%=round(totalEntregados/(total-totalNoEntregadosFuera)*100,0)%>%</td>
							<td class="td"><%=round((totalNoEntregados-totalNoEntregadosFuera)/(total-totalNoEntregadosFuera)*100,0)%>%</td>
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
 
    