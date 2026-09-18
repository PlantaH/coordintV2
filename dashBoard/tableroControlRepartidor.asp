  
     <%
	 
	 tipo = request("tipo")
	 if tipo = "A" then 
		 
		filtroExportado = 0
		BuscarRegistros = true
		
		EmpresaID = 7
		Periodo   = ""
	 end if
	 if tipo = "C" then 
		 
		filtroExportado = 1
		BuscarRegistros = false
		
		EmpresaID = session("fil_tableroContro_EmpresaID")
		Periodo   = session("fil_tableroContro_Periodo") 
		
		if EmpresaID<>"" and Periodo<>"" then  BuscarRegistros = true
		
	end if
	 
	
	if BuscarRegistros then  
		set rs = conn.execute("select * from dbo.RPT_Reporte_Estadistica_Repartidores(" & EmpresaID & "," & filtroExportado & ",'" & Periodo & "') order  by  apellido,nombre")
	end if
	 
	session("fil_tableroContro_EmpresaID") = ""
	session("fil_tableroContro_Periodo")   = ""
	
	%> 

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        

        <!-- Main content -->
        <section class="content">
        <% if tipo = "C" then %>   
		 <div class="row">
					

				<div class="col-md-12">
				
					 <div class="box-body no-padding">
						   <div class="box">
						  <form action="tableroControlRepartidoFiltrar.asp">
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
		<%end if%>
		<div class="row">
            

        <div class="col-md-12">
		  <div class="box">
                <div class="box-header">
                  <h3 class="box-title">Control Repartidor</h3>
				 
                </div><!-- /.box-header -->
                <div class="box-body no-padding">
                  <table class="table table-striped">
                    <tr>
                      <th style="width: 10px"></th>
					  <th>Total</th>	                      
					  <th>Entregados</th>
					  <th>% Entrega</th>							  
					  <th>No Entregados</th>
					   <th>% No Entrega</th>	
					 
					 <th>Pendientes</th>
						<th>%Pendientes</th>			
					  <th>% TOTAL</th>	
					  
                      <th>Casos 24 Horas</th>
                      <th>Casos 48 Horas</th>
					  
					  <th>Casos 24+48 Horas</th>
					  
					  <th>Casos 72 Horas</th>
                    </tr>
					<%
					if BuscarRegistros then
						while not rs.eof
							totalFinal = rs("totalEntregados") + rs("totalNoEntregados") %>
							<tr>
							  <td><%=rs("apellido")%>&nbsp;<%=rs("nombre")%></td> 
							  <td><%=rs("total")%></td>
							  <td><%=rs("totalEntregados")%></td>
							  <td><%if rs("total")<>0 and (rs("totalEntregados")<>0) then%> 
								<span class="badge bg-blue"><%=round((rs("totalEntregados"))/rs("total")*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados")%>)
								<%else%>
									<span class="badge bg-blue">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								
							  <td><%=rs("totalNoEntregados")%></td>
							   <td><%if rs("total")<>0 and (rs("totalNoEntregados")<>0) then%> 
								<span class="badge bg-blue"><%=round((rs("totalNoEntregados"))/rs("total")*100,0)%>%</span>&nbsp;(<%=rs("totalNoEntregados")%>)
								<%else%>
									<span class="badge bg-blue">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								 <td><%=rs("totalPendientes")%></td>
								 <td><%if rs("total")<>0 and (rs("totalPendientes")<>0) then%> 
								<span class="badge bg-blue"><%=round((rs("totalPendientes"))/rs("total")*100,0)%>%</span>&nbsp;(<%=rs("totalPendientes")%>)
								<%else%>
									<span class="badge bg-blue">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								
							  <td><%if rs("total")<>0 and (rs("totalEntregados")+ rs("totalNoEntregados"))<>0 then
									color="bg-red"
									if round((rs("totalEntregados") + rs("totalNoEntregados"))/rs("total")*100,0) >= 50 then color="bg-yellow"
									if round((rs("totalEntregados") + rs("totalNoEntregados"))/rs("total")*100,0) >= 80 then color="bg-green"%> 
								<span class="badge <%=color%>"><%=round((rs("totalEntregados")+ rs("totalNoEntregados"))/rs("total")*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados") + rs("totalNoEntregados")%>)
								<%else%>
									<span class="badge bg-red">0%</span>&nbsp;(0)
									<%end if%>
								</td>
							  
								<td><%if totalFinal<>0 and rs("totalEntregados24")<>0 then%>
									<span class="badge bg-blue"><%=round(rs("totalEntregados24")/totalFinal*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados24")%>)
									<%else%>
									<span class="badge bg-blue">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								<td><%if totalFinal<>0 and rs("totalEntregados48")<>0 then%>
									<span class="badge bg-blue"><%=round(rs("totalEntregados48")/totalFinal*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados48")%>)
									<%else%>
									<span class="badge bg-blue">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								<td><%if totalFinal<>0 and (rs("totalEntregados24")<>0+ rs("totalEntregados48"))<>0 then
									color="bg-red"
									if round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0) >= 60 then color="bg-blue"
									if round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0) >= 80 then color="bg-green"%>
									<span class="badge <%=color%>"><%=round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados24") + rs("totalEntregados48")%>)
									<%else%>
									<span class="badge bg-red">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								<td><%if totalFinal<>0 and rs("totalEntregados72")<>0 then%>
									<span class="badge bg-blue"><%=round(rs("totalEntregados72")/totalFinal*100,0)%>%</span>&nbsp;(<%=rs("totalEntregados72")%>)
									<%else%>
									<span class="badge bg-blue">0%</span>&nbsp;(0)
									<%end if%>
								</td>
								 
							</tr>
							<%rs.movenext
						wend
						set rs= nothing
					end if%>
					 
                     
                    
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
  
