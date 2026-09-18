  
     <%
	 tipo = request("tipo")
	 if tipo = "A" then 
		filtroSQL= " s.cierreID=0 "
		filtroExportado = 0
	 end if
	 if tipo = "C" then 
		filtroSQL= " s.cierreID<>0 "
		filtroExportado = 1
	end if
 
	traerResultados = false
	if session("fil_tableroContro_EmpresaID")<>"" and session("fil_tableroContro_Periodo") <>"" then
		traerResultados = true
		
		Total16_NoExportado = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=0  and s.tipo='016' and s.estadoid not in(10,11) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16_NoExportado = rs("cant")
		
		Total16_Exportado = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=1  and s.tipo='016' and s.estadoid not in(10,11) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16_Exportado = rs("cant")
		
		Total17_NoExportado = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=0  and s.tipo='017' and s.estadoid not in(10,11) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17_NoExportado = rs("cant")
		
		Total17_Exportado = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=1  and s.tipo='017' and s.estadoid not in(10,11) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17_Exportado = rs("cant")
		
		Total16 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='016' and s.estadoid not in(10,11) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16 = rs("cant")
		
		Total17 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='017' and s.estadoid not in(10,11) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17 = rs("cant")
		
		
		NoTotal16 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and s.tipo='016'  and s.estadoid in (5,6) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		NoTotal16 = rs("cant")
		
		NoTotal17 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and s.tipo='017'  and s.estadoid in (5,6) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		NoTotal17 = rs("cant")
		
		Total16_24 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  s.tipo='016'  and s.estadoid not in (1,2,3,5,6,7) and diferencia in(0,1) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16_24 = rs("cant")
		
		Total17_24 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='017'  and s.estadoid not in (1,2,3,5,6,7)  and diferencia in(0,1) and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17_24 = rs("cant")
		
		Total16_48 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='016'  and s.estadoid not in (1,2,3,5,6,7) and diferencia=2 and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16_48 = rs("cant")
		
		Total17_48 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='017'  and s.estadoid not in (1,2,3,5,6,7)  and diferencia=2 and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17_48 = rs("cant")
		
		Total16_72 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='016'  and s.estadoid not in (1,2,3,5,6,7) and diferencia=3 and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16_72 = rs("cant")
		
		Total17_72 = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='017'  and s.estadoid not in (1,2,3,5,6,7)  and diferencia=3 and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17_72 = rs("cant")
		
		Total16_Mas = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "  and s.tipo='016'  and s.estadoid not in (1,2,3,5,6,7) and diferencia>3 and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total16_Mas = rs("cant")
		
		Total17_Mas = 0
		set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & "   and s.tipo='017'  and s.estadoid not in (1,2,3,5,6,7)  and diferencia>3 and s.clienteID=" & session("fil_tableroContro_EmpresaID") & " and s.cierre='" & session("fil_tableroContro_Periodo")  & "'")
		Total17_Mas = rs("cant")
		
		set rs= nothing
	end if
	
	session("fil_tableroContro_EmpresaID") = ""
	session("fil_tableroContro_Periodo")   = ""
	
	'response.write "-----------------------------------------------------> select fechaCarga, round(avg(convert(real,diferencia)) ,2) as promedio from Lista_Envios s where  s.historico = 1 and left(fechaCarga,4) =  year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) group by fechaCarga"
	 %> 

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        

        <!-- Main content -->
        <section class="content">
      
		
		
<div class="row">
            

        <div class="col-md-12">
		
			 <div class="box-body no-padding">
                   <div class="box">
				  <form action="tableroControlFiltrar.asp">
						<select name="EmpresaID">
							<option value="7">TARJETA NARANJA</option>
						</select>
						<%set rp = conn.execute("select distinct Periodo from Cierres order by Periodo desc")%>
						<select name="Periodo">
							<%while not rp.eof%>
								<option value="<%=rp("Periodo")%>"><%=rp("Periodo")%></option>
								<%rp.movenext
							wend%>
						</select>
						<%set rp = nothing%>
						<input type="submit" value="Filtrar" />
				  </form>
				</div>
			</div>		
		</div>		  
</div>

<%if traerResultados then%>
<div class="row">
            

        <div class="col-md-12">
		  <div class="box">
			 
                <div class="box-header">
                  <h3 class="box-title">Control Exportado</h3>
				 
				  
                </div><!-- /.box-header -->
                <div class="box-body no-padding">
                  <table class="table table-striped">
                    <tr>
                      <th style="width: 10px"></th>
                       
					  <th>Exportado</th>	
					  <th>No Exportado</th>	
                      <th  style="width:50%">Progreso</th>
                      <th style="width: 40px">Pendiente</th>
                    </tr>
                    <tr>  
                      <td>016</td>
					  <td><%=Total16_Exportado%></td>
					  <td><%=Total16_NoExportado%></td>
					  
					  <%Total = Total16_Exportado + Total16_NoExportado 
					  
					  if total = 0 then	
							Falta = 0
					  else
							Falta = round( Total16_NoExportado * 100 / Total ,2)
					  end if
					  %>
                      <td>
                        <div class="progress progress-xs">
                          <div class="progress-bar progress-bar-danger" style="width: <%=Falta%>%"></div>
                        </div>
                      </td>
                      <td><span class="badge bg-red"><%=Falta%>%</span></td>
                    </tr>
                    <tr>  
                      <td>017</td>
					  <td><%=Total17_Exportado%></td>
					  <td><%=Total17_NoExportado%></td>
					  
					  <%Total = Total17_Exportado + Total17_NoExportado 
					  if total = 0 then	
							Falta = 0
					  else
							 Falta = round( Total17_NoExportado * 100 / Total ,2)
					  end if
					 
					  %>
                      <td>
                        <div class="progress progress-xs">
                          <div class="progress-bar progress-bar-danger" style="width: <%=Falta%>%"></div>
                        </div>
                      </td>
                      <td><span class="badge bg-red"><%=Falta%>%</span></td>
                    </tr>
                    
                  </table>
                </div><!-- /.box-body -->
              </div><!-- /.box -->
			 </div>
		</div>
		
		<div class="row">
            

        <div class="col-md-12">
		  <div class="box">
                <div class="box-header">
                  <h3 class="box-title">Control casos exportados</h3>
                </div><!-- /.box-header -->
                <div class="box-body no-padding">
                  <table class="table table-striped">
                    <tr>
                      <th style="width: 10px"></th>                      
					  <th>Casos recibidos</th>	
					  <th>Casos devueltos</th>	
                      <th>Casos 24 Horas</th>
                      <th>Casos 48 Horas</th>
					  <th>Casos 72 Horas</th>
					  <th>Casos + Tiempo</th>
                    </tr>
                    <tr>
                      <td>016</td> 
                      <td><%=Total16%></td>
					  <td><%=NoTotal16%></td>
                       <td><%=Total16_24%></td> 
					    <td><%=Total16_48%></td> 
					  <td><%=Total16_72%></td> 
					   <td><%=Total16_Mas%></td> 
                    </tr>
                    <tr>
                       <td>017</td>
                      <td><%=Total17%></td>
					  <td><%=NoTotal17%></td>
                       <td><%=Total17_24%></td> 
					   <td><%=Total17_48%></td> 
					   <td><%=Total17_72%></td> 
					   <td><%=Total17_Mas%></td>   
                    </tr>
                    <tr>
                      
                      <td>Total</td>
					  <td><%=Total16 + Total17%></td>
					   <td><%=NoTotal16 + NoTotal17%></td>
                       <td><%=Total16_24 + Total17_24%></td> 
					 <td><%=Total16_48 + Total17_48%></td>  
					  <td><%=Total16_72 + Total17_72%></td> 
					  <td><%=Total16_Mas + Total17_Mas%></td> 
                    </tr>
                    
                  </table>
                </div><!-- /.box-body -->
              </div><!-- /.box -->
			 </div>
		</div>
		
		<div class="row">
            

        <div class="col-md-12">
		  <div class="box">
                <div class="box-header">
                  <h3 class="box-title">Control casos exportados</h3>
                </div><!-- /.box-header -->
                <div class="box-body no-padding">
                  <table class="table table-striped">
                    <tr>
                      <th style="width: 10px"></th>                      
					  <th>Casos entregados</th>	
					   
                      <th>Casos 24 Horas</th>
                      <th>Casos 48 Horas</th>
					  <th>Casos 72 Horas</th>
					  <th>Casos + Tiempo</th>
                    </tr>
                    <tr>
                      <td>016</td> 
                      <td><%=Total16 - NoTotal16%></td>
						<%if Total16 - NoTotal16 > 0 then%>
						   <td><span class="badge bg-blue"> <%=round(Total16_24 * 100 / (Total16 - NoTotal16),2) %>%</span></td> 
							<td><span class="badge bg-blue"> <%=round(Total16_48 * 100 / (Total16 - NoTotal16),2) %>%</span> </td> 
						  <td><span class="badge bg-blue"> <%=round(Total16_72 * 100 / (Total16 - NoTotal16),2) %>%</span> </td> 
						   <td><span class="badge bg-blue"> <%=round(Total16_Mas * 100 / (Total16 - NoTotal16),2) %>%</span>  </td> 
					   <%else%>
							 <td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>						 
					   <%end if%>
                    </tr>
                    <tr>
                       <td>017</td>
                      <td><%=Total17 - NoTotal17%></td>
					   <%if Total17 - NoTotal17 > 0 then%>
						   <td><span class="badge bg-blue"> <%=round(Total17_24 * 100 / (Total17 - NoTotal17),2) %>%</span></td> 
							<td><span class="badge bg-blue"> <%=round(Total17_48 * 100 / (Total17 - NoTotal17),2) %>%</span> </td> 
						  <td><span class="badge bg-blue"> <%=round(Total17_72 * 100 / (Total17 - NoTotal17),2) %>%</span> </td> 
						   <td><span class="badge bg-blue"> <%=round(Total17_Mas * 100 / (Total17 - NoTotal17),2) %>%</span>  </td>  
						<%else%>
							 <td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>						 
					   <%end if%>	
                    </tr>
                    <tr>
                     
					<tr>
                       <td>Total</td>
                       <td><%=(Total16 + Total17) - (NoTotal16 + NoTotal17)%></td>
					   
					   <%if ((Total16 + Total17) - (NoTotal16 + NoTotal17)) >0 then%>
                       <td><span class="badge bg-green"> <%=round((Total16_24 + Total17_24) * 100 / ((Total16 + Total17) - (NoTotal16 + NoTotal17)),2) %>%</span></td> 
					    <td><span class="badge bg-green"> <%=round((Total16_48 + Total17_48) * 100 / ((Total16 + Total17) - (NoTotal16 + NoTotal17)),2) %>%</span> </td> 
					  <td><span class="badge bg-green"> <%=round((Total16_72 + Total17_72) * 100 / ((Total16 + Total17) - (NoTotal16 + NoTotal17)),2) %>%</span> </td> 
					   <td><span class="badge bg-green"> <%=round((Total16_Mas + Total17_Mas) * 100 / ((Total16 + Total17) - (NoTotal16 + NoTotal17)),2) %>%</span>  </td>   
					   <%else%>
							 <td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>
							<td><span class="badge bg-blue">0%</span></td>						 
					   <%end if%>	
                    </tr>
                     
                    
                  </table>
                </div><!-- /.box-body -->
              </div><!-- /.box -->
			 </div>
		</div>
 <%end if%> 		
        </section><!-- /.content -->

      </div><!-- /.content-wrapper -->
     
  