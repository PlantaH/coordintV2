<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	fechaDesde = request("fechaDesde")
 
	total016_No_Atendida = 0
	total017_No_Atendida = 0
	totalPLA01_No_Atendida = 0
	totalRENO_No_Atendida = 0
	set rs = conn.execute("select count(id) as cant from solicitudes s left join usuarios u on s.usuarioid=u.UsuarioID where s.clienteID=" & clienteID & " and  convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "  and EstadoID=5   and s.campo1='016' and campo22<>'R-Renovación' and s.UsuarioID is null")
	if not rs.eof then total016_No_Atendida = rs("cant")
	set rs = conn.execute("select count(id) as cant from solicitudes s left join usuarios u on s.usuarioid=u.UsuarioID where s.clienteID=" & clienteID & " and  convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "  and EstadoID=5   and s.campo1='016' and campo22='R-Renovación' and s.UsuarioID is null")
	if not rs.eof then totalRENO_No_Atendida = rs("cant")
	set rs = conn.execute("select count(id) as cant from solicitudes s left join usuarios u on s.usuarioid=u.UsuarioID where s.clienteID=" & clienteID & " and  convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "  and EstadoID=5  and s.campo1='017' and s.UsuarioID is null")
	if not rs.eof then total017_No_Atendida = rs("cant")
	set rs = conn.execute("select count(id) as cant from solicitudes s left join usuarios u on s.usuarioid=u.UsuarioID where s.clienteID=" & clienteID & " and  convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "  and EstadoID=5  and s.campo1='PLA01' and s.UsuarioID is null")
	if not rs.eof then totalPLA01_No_Atendida = rs("cant")
	
	total016 = 0
	total017 = 0
	totalPLA01 = 0
 	set rs = conn.execute("select count(*) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='016' and estadoID not in(10,11)")
	if not rs.eof then total016 = rs("cant")	
	set rs = conn.execute("select count(*) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='017' and estadoID not in(10,11)")
	if not rs.eof then total017 = rs("cant")
	set rs = conn.execute("select count(*) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='PLA01' and estadoID not in(10,11)")
	if not rs.eof then totalPLA01 = rs("cant")
	
	
	
	ZonaNoAtendida = 0
	'set rs = conn.execute("select count(id) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) = " & replace(fechaDesde,"-","") & " and s.NoEntregaMotivo='2' and estadoID not in(10,11)")
	set rs = conn.execute("select total016+total017+totalPLA01+totalREno as cant from RPT_Reporte_Diario where clienteID=" & clienteID & " and fecha=" & replace(fechaDesde,"-","") & "  and entrega='ZONA NO ATENDIDA'  ")
	if not rs.eof then ZonaNoAtendida = rs("cant")
	
	Entregadas = 0
	set rs = conn.execute("select count(id) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & " and isnull(s.FechaEntrega,'') <> '' and EstadoID=4")
	if not rs.eof then Entregadas = rs("cant")
	
	NoEntregadas = 0
	set rs = conn.execute("select count(id) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & " and isnull(s.FechaEntrega,'') <> '' and EstadoID=5")
	if not rs.eof then NoEntregadas = rs("cant") - ZonaNoAtendida
	
	EnTransito = 0
	'set rs = conn.execute("select count(id) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","")  & " and isnull(s.FechaEntrega,'')= '' and estadoID not in(10,11)")
	set rs = conn.execute("select count(id) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","")  & "   and estadoID =3")
	if not rs.eof then EnTransito = rs("cant")
	
	EnClasificacion = 0
	set rs = conn.execute("select count(id) as cant from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","")  & "   and estadoID =2")
	if not rs.eof then EnClasificacion = rs("cant")
	 
	 
	set rs = conn.execute("select * from RPT_Reporte_Diario where clienteID=" & clienteID & " and fecha=" & replace(fechaDesde,"-","") & "  order by entrega")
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
	<h2>Reporte diario extendido <%=fechaDesde%></h2>
	<table   width="90%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="50%" valign="top">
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
						<td width="10%" class="td" >
							RENO
						</td>
						<%end if%>
						<td width="10%"  class="td">
							Total Piezas
						</td>
					</tr>
					<%
					stotal016 = 0
					stotal017 = 0
					stotalPLA01 = 0
					stotalREno = 0
					while not rs.eof%>            
					<tr>
						<td class="td">
							<%=rs("fecha")%>/<%=rs("usuarioID")%>
						</td>
						<td class="td">
							<%=rs("entrega")%>
						</td>

						<%if clienteID="7" then
							stotal016 = stotal016 + rs("total016")
							stotal017 = stotal017 + rs("total017")
							stotalPLA01 = stotalPLA01 + rs("totalPLA01")
							stotalREno = stotalREno + rs("totalREno")%>
							<td class="td">
								<%=rs("total016")%>
							</td>
							<td class="td">
								<%=rs("total017")%>
							</td>
							<td class="td">
								<%=rs("totalPLA01")%>
							</td>
							<td class="td">
								<%=rs("totalREno")%>
							</td>
						<%end if%>
						
						<td class="td">
							<%=rs("cantidad")%>
						</td>
					</tr>
					<%rs.movenext
					wend%>
					
					
					<tr>
						<td class="td">
							 
						</td>
						<td class="td">
							ZONA NO ATENDIDA/FALTAN DATOS
						</td>

						<%if clienteID="7" then
							stotal016 = stotal016 + total016_No_Atendida
							stotal017 = stotal017 + total017_No_Atendida
							stotalPLA01 = stotalPLA01 + totalPLA01_No_Atendida
							stotalREno = stotalREno + totalRENO_No_Atendida%>
							<td class="td">
								<%=total016_No_Atendida%>
							</td>
							<td class="td">
								<%=total017_No_Atendida%>
							</td>
							<td class="td">
								<%=totalPLA01_No_Atendida%>
							</td>
							<td class="td">
								 <%=totalRENO_No_Atendida%>
							</td>
						<%end if%>
						
						<td class="td">
							<%=total016_No_Atendida + total017_No_Atendida + totalPLA01_No_Atendida + totalRENO_No_Atendida%>
						</td>
					</tr>
					<tr>
						<td width="20%" class="td">
							
						</td>
						<td width="<%=tdRepartidor%>%"  class="td">
							
						</td>
						<%if clienteID="7" then%>
						<td width="10%"  class="td">
							<%=stotal016%>
						</td>
						<td width="10%" class="td" >
							<%=stotal017%>
						</td>
						<td width="10%" class="td" >
							<%=stotalPLA01%>
						</td>
						<td width="10%" class="td" >
							<%=stotalREno%>
						</td>
						<%end if%>
						<td width="10%"  class="td">
							<%=stotal016 + stotal017 + stotalPLA01 + stotalREno%>
						</td>
					</tr>
				</table>
			</td>
			<td>&nbsp;</td>
			<td style="text-align:center" valign="top">
				<table   width="100%" cellspacing="0" cellpadding="0" border="1">
					<tr height="40px">
						<td colspan="2" style="text-align:right">NODO</td>
					</tr>
					<%
					subTotalNodo = 0
					totalREno = 0
					set rsDe = conn.execute("select  count(campo22) as cantidad   from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='016' and campo22='R-Renovación' and estadoID not in(10,11) and left(guia_numero,1)<>'A' group by campo14")
					if not rsDe.eof then totalREno = rsDe("cantidad")
					set rsDe = nothing
					subTotalNodo = subTotalNodo + totalREno%>
					<tr height="40px">
						<td style="text-align:right">Total RENOVACION:</td>
						<td><%=totalREno%></td>
					</tr>
					
					<%
					totalPLA = 0
					 
					 
					totalPack = 0
					set rsDe = conn.execute("select  count(campo14) as cantidad,campo14+' '+campo22 as campo14  from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='017' and estadoID not in(10,11) and left(guia_numero,1)<>'A' group by campo14 , campo22")
					while not rsDe.eof%>
						<tr height="40px">
							<td  style="text-align:right"><small><i><%if rsDe("campo14")="" then
									response.write "C&oacute;digo 017"
								else
									totalPack = totalPack + rsDe("cantidad")
									response.write "017 - " & rsDe("campo14")
								end if%>:</i></small></td>
							<td><small><i><%=rsDe("cantidad")%></i></small></td>
						</tr>
						<%rsDe.movenext
					wend
					set rsDe = nothing
					subTotalNodo = subTotalNodo + totalPack
					%>
		
					<tr height="40px">
						<td  style="text-align:right"><strong>Subtotal NODO:</strong></td>
						<td><strong><%=subTotalNodo%></strong></td>
					</tr> 
				</table>	
			</td>
			<!------------------------------------------------------------------------->
			<td>&nbsp;</td>
			<td style="text-align:center" valign="top">
				<table   width="100%" cellspacing="0" cellpadding="0" border="1">
					<tr height="40px">
						<td colspan="2" style="text-align:right">ISA</td>
					</tr>
					
					<%
					subTotalIsa = 0
					totalREno = 0
					 
					totalPLA = 0
					 
					subTotalIsa = subTotalIsa + totalPLA
					 
					 totalPack = 0
					set rsDe = conn.execute("select  count(campo14) as cantidad,campo14+' '+campo22 as campo14  from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='017' and estadoID not in(10,11)  and left(guia_numero,1)='A' group by campo14 , campo22")
					while not rsDe.eof%>
						<tr height="40px">
							<td  style="text-align:right"><small><i><%if rsDe("campo14")="" then
									response.write "C&oacute;digo 017"
								else
									totalPack = totalPack + rsDe("cantidad")
									response.write "017 - " & rsDe("campo14")
								end if%>:</i></small></td>
							<td><small><i><%=rsDe("cantidad")%></i></small></td>
						</tr>
						<%rsDe.movenext
					wend
					subTotalIsa = subTotalIsa + totalPack
					set rsDe = nothing
					%>
		
					<tr height="40px">
						<td  style="text-align:right"><strong>Subtotal ISA:</strong></td>
						<td><strong><%=subTotalIsa%></strong></td>
					</tr>  
				</table>	
			</td>
			<!------------------------------------------------------------------------->
			<td>&nbsp;</td>
			<td style="text-align:center">
				<table   width="100%" cellspacing="0" cellpadding="0" border="1">
					<tr height="40px">
						<td colspan="2" style="text-align:right">GENERAL</td>
					</tr>
					
					<%
					totalREno = 0
					set rsDe = conn.execute("select  count(campo22) as cantidad   from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='016' and campo22='R-Renovación' and estadoID not in(10,11) group by campo14")
					if not rsDe.eof then totalREno = rsDe("cantidad")
					set rsDe = nothing%>
					<tr height="40px">
						<td style="text-align:right">Total RENOVACION:</td>
						<td><%=totalREno%></td>
					</tr>
					
					<%
					totalPLA = 0
					set rsDe = conn.execute("select  count(campo14) as cantidad,campo14  from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='PLA01' and estadoID not in(10,11) group by campo14")
					while not rsDe.eof%>
						<tr height="40px">
							<td  style="text-align:right"><small><i><%if rsDe("campo14")="" then
									response.write "PLA01"
								else
									totalPLA = totalPLA + rsDe("cantidad")
									response.write rsDe("campo14")
								end if%>:</i></small></td>
							<td><small><i><%=rsDe("cantidad")%></i></small></td>
						</tr>
						<%rsDe.movenext
					wend
					set rsDe = nothing%>
					<tr height="40px">
						<td  style="text-align:right">Total PLA01:</td>
						<td><%=totalPLA%></td>
					</tr>
					 
					<%totalPack = 0
					set rsDe = conn.execute("select  count(campo14) as cantidad,campo14+' '+campo22 as campo14  from solicitudes s where s.clienteID=" & clienteID & " and convert(varchar, s.FechaControl,112) =" & replace(fechaDesde,"-","") & "   and campo1='017' and estadoID not in(10,11) group by campo14 , campo22")
					while not rsDe.eof%>
						<tr height="40px">
							<td  style="text-align:right"><small><i><%if rsDe("campo14")="" then
									response.write "C&oacute;digo 017"
								else
									totalPack = totalPack + rsDe("cantidad")
									response.write "017 - " & rsDe("campo14")
								end if%>:</i></small></td>
							<td><small><i><%=rsDe("cantidad")%></i></small></td>
						</tr>
						<%rsDe.movenext
					wend
					set rsDe = nothing
					%>
		
					<tr height="40px">
						<td  style="text-align:right">Total Pack:</td>
						<td><%=totalPack%></td>
					</tr>
					<tr height="40px">
						<td  style="text-align:right"><strong>Total General:</strong></td>
						<td><strong><%=total016 + total017 + totalPLA01%></strong></td>
					</tr>
					<tr height="40px">
						<td  style="text-align:right">Entregadas:</td>
						<td><%=Entregadas%></td>
					</tr>
					<tr height="40px">
						<td style="text-align:right">Devueltas:</td>
						<td><%=NoEntregadas + ZonaNoAtendida%></td>
					</tr>
					<tr height="40px">
						<td style="text-align:right">F de zona:</td>
						<td><%=ZonaNoAtendida%></td>
					</tr>
					
					<tr height="40px">
						<td style="text-align:right">En Clasificacion:</td>
						<td><%=EnClasificacion%></td>
					</tr>
					<tr height="40px">
						<td style="text-align:right">Transito:</td>
						<td><%=EnTransito%></td>
					</tr>
					
					<tr height="40px">
						<td style="text-align:right">Missing:</td>
						<td></td>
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
 
    