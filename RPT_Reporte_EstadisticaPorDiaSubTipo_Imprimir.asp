<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = "7"
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	
	Tipo = request("Tipo")
	subTipoEnvio = request("subTipoEnvio")
	
	
	if Tipo <>"" then
		set pa=conn.execute("select distinct  l.tipo + 	case when l.tipoEnvio <> '' then ' INFOLESS ' + l.tipoEnvio	else ''	end as tipo  	from Lista_Envios l 	where l.clienteID=7 where tipo='" & Tipo & "'  order by tipo")
	else
		set pa=conn.execute("select distinct  l.tipo + 	case when l.tipoEnvio <> '' then ' INFOLESS ' + l.tipoEnvio	else ''	end as tipo  	from Lista_Envios l 	where l.clienteID=7    order by tipo")
	end if
	
	 
	
		
	 
 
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
	<h2>Reporte Estadistica desde <%=request("fechaDesde")%> hasta  <%=request("fechaHasta")%> por SubTipo</h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						 
						<td class="td" width="20%">TIPO</td>	
						<td class="td" width="20%">SUBTIPO</td> 
						<td class="td" align="center">TOTAL</td>
						<td class="td"  align="center" colspan="2">ENTREGADOS</td> 
						
						<td class="td"  align="center" colspan="2">NO ENTREGADOS</td> 
					    						
						<td class="td" align="center" >TOTAL</td>
						 
						<td class="td" align="center"  colspan="2">%24</td>
					 
						<td class="td" align="center"  colspan="2">%48</td>
					 
						<td class="td" align="center" >%24+48</td>
						<td class="td" align="center"   colspan="3">%72</td> 
					</tr>
					
				 
					
					<%
					while not pa.eof
						sSql = " select * from dbo.RPT_Reporte_Estadistica_General_PorDia_subTipo(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo='" & pa("tipo") & "' "
						if Tipo <>"" and subTipoEnvio<>"" then sSql = sSql & "and SubTipoEnvio='" & subTipoEnvio & "'"
						sSql = sSql & " order by tipo ,subTipoEnvio "	
						set rs = conn.execute(sSql) 
		
						TotalGral = 0
						TotalGral_1 = 0
						TotalGral_2 = 0
						TotalGral_3 = 0
						TotalGral_4 = 0
						TotalGral_5 = 0
						TotalGral_6 = 0
						entro = false
						while not rs.eof
							entro = true
							totalFinal = rs("totalEntregados")
							TotalGral = TotalGral + rs("total")%>            
							<tr>
								 
								<td class="td"><%=rs("tipo")%></td>
								<td class="td"><%=rs("SubTipoEnvio")%></td>
														
								<td class="td"  align="center"><%=rs("total")%></td>
							 
								
								<td class="td"  align="center"><%if rs("total")<>0 and (rs("totalEntregados")<>0) then%> 
									<span style="color:blue"><%=rs("totalEntregados")%></span> 
									<%
									TotalGral_1 = TotalGral_1 + rs("totalEntregados")
									else%>
									<span style="color:blue">0</span>
									<%end if%>
								</td>
								<td class="td"  align="center"><%if rs("total")<>0 and (rs("totalEntregados")<>0) then%> 
									<span style="color:blue"><%=round((rs("totalEntregados"))/rs("total")*100,0)%>%</span> 
									<%else%>
									<span style="color:blue">0%</span> 
									<%end if%>
								</td>
								 
							   <td class="td"  align="center"><%if rs("total")<>0 and (rs("totalNoEntregados")<>0) then%> 
								<span style="color:blue"><%=rs("totalNoEntregados")%></span> 
								<%TotalGral_2 = TotalGral_2 + rs("totalNoEntregados")
								else%>
									<span style="color:blue">0</span> 
									<%end if%>
								</td>
								<td class="td" align="center"><%if rs("total")<>0 and (rs("totalNoEntregados")<>0) then%> 
								<span style="color:blue"><%=round((rs("totalNoEntregados"))/rs("total")*100,0)%>% 
								<%else%>
									<span style="color:blue">0%</span> 
									<%end if%>
								</td>
								 
								<%totalGral_3 = TotalGral_3 + rs("totalEntregados")%>
								 <td class="td"  align="center">
								<span style="color:black"><%=rs("totalEntregados")%></span>
								  
								</td>
							  
								<!--24-->
								<td class="td"  align="center"><%if totalFinal<>0 and rs("totalEntregados24")<>0 then%>
									<span style="color:blue"><%=rs("totalEntregados24")%></span>
									<%totalGral_4 = TotalGral_4 + rs("totalEntregados24")
									else%>
									<span style="color:blue">0</span>
									<%end if%>
								</td>
								<td class="td"  align="center"><%if totalFinal<>0 and rs("totalEntregados24")<>0 then%>
									<span style="color:blue"><%=round(rs("totalEntregados24")/totalFinal*100,0)%>%</span> 
									<%else%>
									<span style="color:blue">0%</span> 
									<%end if%>
								</td>
								<!--24-->
								
								<!--48-->
								<td class="td" align="center"><%if totalFinal<>0 and rs("totalEntregados48")<>0 then%>
									<span style="color:blue"><%=rs("totalEntregados48")%></span>
									<%totalGral_5 = TotalGral_5 + rs("totalEntregados48")
									else%>
									<span style="color:blue">0</span> 
									<%end if%>
								</td>
								<td class="td" align="center"><%if totalFinal<>0 and rs("totalEntregados48")<>0 then%>
									<span style="color:blue"><%=round(rs("totalEntregados48")/totalFinal*100,0)%>%</span> 
									<%else%>
									<span style="color:blue">0%</span> 
									<%end if%>
								</td>
								<!--48-->
								
								<td class="td" align="center"><%if totalFinal<>0 and (rs("totalEntregados24")<>0+ rs("totalEntregados48"))<>0 then
									color="red"
									if round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0) >= 60 then color="blue"
									if round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0) >= 80 then color="green"%>
									<span style="color:<%=color%>"><%=round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados24") + rs("totalEntregados48")%>)
									<%else%>
									<span style="color:red">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								
								<!--72-->
								<td class="td" align="center"><%if totalFinal<>0 and rs("totalEntregados72")<>0 then%>
									<span style="color:blue"><%=rs("totalEntregados72")%></span>
									<%TotalGral_6 = TotalGral_6 + rs("totalEntregados72")
									else%>
									<span style="color:blue">0</span>
									<%end if%>
								</td>
								<td class="td"  align="center"><%if totalFinal<>0 and rs("totalEntregados72")<>0 then%>
									<span style="color:blue"><%=round(rs("totalEntregados72")/totalFinal*100,0)%>%</span>
									<%else%>
									<span style="color:blue">0%</span>
									<%end if%>
								</td>
								
								<!--72-->	
							</tr>
							<%rs.movenext
						wend%>
						
						
						<%if entro then%>
						<tr>
							 
							<td class="td" width="20%"><strong>TOTAL</strong></td>	
							<td class="td" width="20%"></td>						
							<td class="td" align="center"><strong><%=TotalGral%></strong></td>
							<td class="td" align="center"><strong><span style="color:blue"><%=TotalGral_1%></span></strong></td> 
							<td class="td" align="center"><strong><span style="color:blue"><%if TotalGral<>0 then 
																						response.write round((TotalGral_1)/TotalGral*100,0)
																					else 
																						response.write "0"
																					end if%>%</span></strong></td> 
							<td class="td" align="center"><strong><span style="color:blue"><%=TotalGral_2%></span></strong></td> 
							<td class="td" align="center"><strong><span style="color:blue"><%if TotalGral<>0 then
																						response.write round((TotalGral_2)/TotalGral*100,0)
																					else
																						response.write "0"
																					end if%>%</strong></span></td> 						
							<td class="td" align="center"><strong><%=TotalGral_3%></td>						 
							<td class="td" align="center"><strong><span style="color:blue"><%=totalGral_4%></span></strong></td>					 
							<td class="td" align="center"><strong><span style="color:blue"><%if TotalGral_3<>0 then%>
																					<%=round((totalGral_4)/TotalGral_3*100,0)%>%
																					<%else%>0<%end if%></span></strong></td> 						 
							<td class="td" align="center"><strong><span style="color:blue"><%=TotalGral_5%></span></strong></td>
							<td class="td" align="center"><strong><span style="color:blue"><%if TotalGral_3<>0 then%>
																						<%=round((TotalGral_5)/TotalGral_3*100,0)%>%
																					<%else%>0<%end if%></span></strong></td> 
							<td class="td" align="center"><strong><span style="color:green"><%if TotalGral_3<>0 then%>
																						<%=round((totalGral_4 + TotalGral_5)/TotalGral_3*100,0)%>%</span>(<%=totalGral_4 + TotalGral_5%>)
																					<%else%>0<%end if%></strong>
																					</td>  
							<td class="td" align="center"><strong><span style="color:blue"><%=TotalGral_6%></span></strong></td> 
							<td class="td" align="center"><strong><span style="color:blue"><%if TotalGral_3<>0 then%>
																						<%=round((TotalGral_6)/TotalGral_3*100,0)%>%
																					<%else%>0<%end if%></span></strong></td>  
						</tr>
						<%end if
						pa.movenext
					wend%>
					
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
 