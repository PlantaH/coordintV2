<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	Tipo = request("Tipo")
 
	
	if tipo = "R" then set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_Cierre(" & clienteID & "," & Cierre  & ") order by  apellido,nombre") 
	if tipo = "G" then set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_Cierre(" & clienteID & "," & Cierre  & ")  ") 	
	  
	if tipo = "S" then set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_SubTipo_Cierre(" & clienteID & "," & Cierre  & ")  order by tipo,subTipoenvio ") 
	
		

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
	<h2>Reporte diario <%=fechaDesde%></h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						<%if tipo = "R" then%>
						<td class="td" width="20%">REPARTIDOR</td>	
						<%end if%>
						<%if tipo = "G" or tipo = "S" then%>
						<td class="td" width="20%">TIPO</td>	
						<%end if%>
						<%if tipo = "S" then%>
						<td class="td" width="20%">SUBTIPO</td>	
						<%end if%>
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
					tTotal = 0
					tTotalEntregados = 0
					tTotalNoEntregados = 0
					tTotalEntregados24 = 0
					tTotalEntregados48 = 0
					tTotalEntregados72 = 0
					while not rs.eof
						totalFinal = rs("totalEntregados")
						tTotal = tTotal + rs("total")
						tTotalEntregados = tTotalEntregados + rs("totalEntregados")
						tTotalNoEntregados = tTotalNoEntregados + rs("totalNoEntregados")
						
						tTotalEntregados24 = tTotalEntregados24 + rs("totalEntregados24")
						tTotalEntregados48 = tTotalEntregados48 + rs("totalEntregados48")
						tTotalEntregados72 = tTotalEntregados72 + rs("totalEntregados72")
						%>            
						<tr>
							<%if tipo = "R" then%>
								<td class="td"><%=rs("apellido")%>&nbsp;<%=rs("nombre")%></td>
							<%end if%>
							<%if tipo = "G" or tipo = "S" then%>
								<td class="td"><%=rs("tipo")%></td>
							<%end if%>	
							<%if tipo = "S" then%>
							<td class="td"><%=rs("subtipoEnvio")%></td>
							<%end if%>							
							<td class="td"  align="center"><%=rs("total")%></td>
						 
							
							<td class="td"  align="center"><%if rs("total")<>0 and (rs("totalEntregados")<>0) then%> 
								<span style="color:blue"><%=rs("totalEntregados")%></span> 
								<%else%>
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
							<%else%>
								<span style="color:blue">0</span> 
								<%end if%>
							</td>
							<td class="td" align="center"><%if rs("total")<>0 and (rs("totalNoEntregados")<>0) then%> 
							<span style="color:blue"><%=round((rs("totalNoEntregados"))/rs("total")*100,0)%>% 
							<%else%>
								<span style="color:blue">0%</span> 
								<%end if%>
							</td>
							 
							<!--
						  <td class="td"><%if rs("total")<>0 and (rs("totalEntregados")+ rs("totalNoEntregados"))<>0 then
								color="red"
								if round((rs("totalEntregados") + rs("totalNoEntregados"))/rs("total")*100,0) >= 50 then color="yellow"
								if round((rs("totalEntregados") + rs("totalNoEntregados"))/rs("total")*100,0) >= 80 then color="green"%> 
							<span style="color:<%=color%>"><%=round((rs("totalEntregados")+ rs("totalNoEntregados"))/rs("total")*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados") + rs("totalNoEntregados")%>)
							<%else%>
								<span style="color:red">0%</span>&nbsp;(0)
								<%end if%>
							</td>-->
							
							 <td class="td"  align="center">
							<span style="color:black"><%=rs("totalEntregados")%></span>
							  
							</td>
						  
							<!--24-->
							<td class="td"  align="center"><%if totalFinal<>0 and rs("totalEntregados24")<>0 then%>
								<span style="color:blue"><%=rs("totalEntregados24")%></span>
								<%else%>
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
								<%else%>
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
								<%else%>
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
					
					<tr>
						<%if tipo = "R" then%>
						<td class="td" width="20%"></td>	
						<%end if%>
						<%if tipo = "G" or tipo = "S" then%>
						<td class="td" width="20%"></td>	
						<%end if%>
						<%if tipo = "S" then%>
						<td class="td" width="20%"></td>	
						<%end if%>
						<td class="td" align="center"><%=tTotal%></td>
						
						<td class="td"  align="center"><%=tTotalEntregados%></td> 
						<td class="td"  align="center"><%=round(tTotalEntregados/tTotal*100,0)%>%</td> 
						
						<td class="td"  align="center"><%=tTotalNoEntregados%></td> 
					    <td class="td"  align="center"><%=round(tTotalNoEntregados/tTotal*100,0)%>%</td> 
						
						<td class="td" align="center" ><%=tTotalEntregados%></td>
						 
						<td class="td" align="center"><%=tTotalEntregados24%></td>
						<td class="td"  align="center"><%=round(tTotalEntregados24/tTotalEntregados*100,0)%>%</td>
						
						<td class="td" align="center"><%=tTotalEntregados48%></td>
						<td class="td"  align="center"><%=round(tTotalEntregados48/tTotalEntregados*100,0)%>%</td>
						
						<td class="td" align="center" ><%=round((tTotalEntregados24 + tTotalEntregados48)/tTotalEntregados*100,0)%>%</span>&nbsp;(<%=tTotalEntregados24 + tTotalEntregados48%>)</td>
						
						<td class="td" align="center"><%=tTotalEntregados72%></td>
						<td class="td"  align="center"><%=round(tTotalEntregados72/tTotalEntregados*100,0)%>%</td>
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
 