<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	fechaDesde = request("fechaDesde")
 
	  
	
	set rs = conn.execute("select * from RPT_Reporte_Deben where clienteID=" & clienteID & " and fecha=" & replace(fechaDesde,"-","") & "   order by entrega")
	tdRepartidor = "70"
	if clienteID = 7 then tdRepartidor = "40"  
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
	<h2>Reporte servicios asignados el <%=fechaDesde%> en transito</h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						<td width="20%" class="td">
							Hoja de Ruta
						</td>
						<td width="<%=tdRepartidor%>%"  class="td">
							Repartidor
						</td>
						<%if clienteID="7" then%>
						<td width="10%"  class="td">
							016
						</td>
						<td width="10%" class="td" >
							017
						</td>
						<td width="10%" class="td" >
							PLA01
						</td>
						<%end if%>
						<td width="10%"  class="td">
							Total Piezas
						</td>
					</tr>
					<%
					total016 = 0
					total017 = 0
					totalPLA01 = 0 
					while not rs.eof%>            
					<tr>
						<td class="td">
							<%=rs("fecha")%>/<%=rs("usuarioID")%>
						</td>
						<td class="td">
							<%=rs("entrega")%>
						</td>

						<%if clienteID="7" then
							total016 = total016 + rs("total016")
							total017 = total017 + rs("total017")
							totalPLA01 = totalPLA01 + rs("totalPLA01")%>
							<td class="td">
								<%=rs("total016")%>
							</td>
							<td class="td">
								<%=rs("total017")%>
							</td>
							<td class="td">
								<%=rs("totalPLA01")%>
							</td>
						<%end if%>
						
						<td class="td">
							<%=rs("cantidad")%>
						</td>
					</tr>
					<%rs.movenext
					wend%>
					<tr>
						<td width="20%" class="td">
							
						</td>
						<td width="<%=tdRepartidor%>%"  class="td">
							
						</td>
						<%if clienteID="7" then%>
						<td width="10%"  class="td">
							<%=total016%>
						</td>
						<td width="10%" class="td" >
							<%=total017%>
						</td>
						<td width="10%" class="td" >
							<%=totalPLA01%>
						</td>
						<%end if%>
						<td width="10%"  class="td">
							<%=total016 + total017 + totalPLA01%>
						</td>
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
 
    