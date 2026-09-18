  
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
	 'vDatos = ""
	 'set rs= conn.execute("select fechaCarga, round(avg(convert(real,diferencia)) ,2) as promedio from Lista_Envios s where s.cierreID<>0 and  s.exportado=1 and left(fechaCarga,4) =  year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) group by fechaCarga")
	 'while not rs.eof
	'	vDatos = vDatos & "['" & right(rs("fechaCarga"),5) & " ("  & rs("promedio") &  ")', " & rs("promedio") & "]" 
	'	rs.movenext
	'	if not rs.eof then vDatos = vDatos & "," 
	'wend
	
	Total16_NoExportado = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=0 and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016' ")
	Total16_NoExportado = rs("cant")
	
	Total16_Exportado = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=1 and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016' ")
	Total16_Exportado = rs("cant")
	
	Total17_NoExportado = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=0 and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017' ")
	Total17_NoExportado = rs("cant")
	
	Total17_Exportado = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=1 and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017' ")
	Total17_Exportado = rs("cant")
	
	Total16 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016' ")
	Total16 = rs("cant")
	
	Total17 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and   left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017' ")
	Total17 = rs("cant")
	
	
	NoTotal16 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016'  and s.estadoid in (5,6)")
	NoTotal16 = rs("cant")
	
	NoTotal17 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017'  and s.estadoid in (5,6) ")
	NoTotal17 = rs("cant")
	
	Total16_24 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016'  and s.estadoid not in (5,6) and diferencia=0")
	Total16_24 = rs("cant")
	
	Total17_24 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017'  and s.estadoid not in (5,6)  and diferencia=0")
	Total17_24 = rs("cant")
	
	Total16_48 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016'  and s.estadoid not in (5,6) and diferencia=1")
	Total16_48 = rs("cant")
	
	Total17_48 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017'  and s.estadoid not in (5,6)  and diferencia=1")
	Total17_48 = rs("cant")
	
	Total16_72 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016'  and s.estadoid not in (5,6) and diferencia=2")
	Total16_72 = rs("cant")
	
	Total17_72 = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017'  and s.estadoid not in (5,6)  and diferencia=2")
	Total17_72 = rs("cant")
	
	Total16_Mas = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='016'  and s.estadoid not in (5,6) and diferencia>2")
	Total16_Mas = rs("cant")
	
	Total17_Mas = 0
	set rs = conn.execute("select count(*) as cant from Lista_Envios s where " & filtroSQL & " and s.exportado=" & filtroExportado & " and  left(fechaCarga,4) = year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) and s.tipo='017'  and s.estadoid not in (5,6)  and diferencia>2")
	Total17_Mas = rs("cant")
	
	set rs= nothing
	 
	'response.write "-----------------------------------------------------> select fechaCarga, round(avg(convert(real,diferencia)) ,2) as promedio from Lista_Envios s where  s.historico = 1 and left(fechaCarga,4) =  year(getdate()) and substring(fechaCarga,6,2) = month(getdate()) group by fechaCarga"
	 %> 

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        

        <!-- Main content -->
        <section class="content">
           
          <!--<div class="row">
            

            <div class="col-md-12">
            
              <div class="box box-primary">
                <div class="box-header">
                  <i class="fa fa-bar-chart-o"></i>
                  <h3 class="box-title">Control diario - Promedios de entrega </h3>
                </div>
                <div class="box-body">
                  <div id="bar-chart" style="height: 300px;"></div>
                </div> 
              </div> 

               
            </div> 
			
			
          </div> -->
		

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
		
        </section><!-- /.content -->

      </div><!-- /.content-wrapper -->
       
 
 
    <script src="plugins/jQuery/jQuery-2.1.3.min.js" type="text/javascript"></script> 
    <!-- FLOT CHARTS -->
    <script src="plugins/flot/jquery.flot.min.js" type="text/javascript"></script>
    <!-- FLOT RESIZE PLUGIN - allows the chart to redraw when the window is resized -->
    <script src="plugins/flot/jquery.flot.resize.min.js" type="text/javascript"></script>
    <!-- FLOT PIE PLUGIN - also used to draw donut charts -->
    <script src="plugins/flot/jquery.flot.pie.min.js" type="text/javascript"></script>
    <!-- FLOT CATEGORIES PLUGIN - Used to draw bar charts -->
    <script src="plugins/flot/jquery.flot.categories.min.js" type="text/javascript"></script>

    <!-- Page script -->
    <script type="text/javascript">

      $(function () {

         
  

        /*
         * BAR CHART
         * ---------
         */
/*
        var bar_data = {
          data: [<%=vDatos%>],
          color: "#3c8dbc"
        };
        $.plot("#bar-chart", [bar_data], {
          grid: {
            borderWidth: 1,
            borderColor: "#f3f3f3",
            tickColor: "#f3f3f3"
          },
          series: {
            bars: {
              show: true,
              barWidth: 0.5,
              align: "center"
            }
          },
          xaxis: {
            mode: "categories",
            tickLength: 0
          }
        });
*/
        /* END BAR CHART */

         

      });
 
    </script>
  
