
<!-- Right side column. Contains the navbar and content of the page -->

<!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
        Estadisticas <small><a href="estadisticas/1/0/">Por Catalogo</a> | <a href="estadisticas/2/0/">Por Medio de Pago</a>
		| <a href="estadisticas/3/0/">Por Forma de Envio</a> | <a href="estadisticas/4/0/">Por Sucursal Retiro</a>
		| <a href="estadisticas/5/0/">Por Ventas Mensuales</a>
		| <a href="estadisticas/6/0/">Por Productos Cargados</a>
		| <a href="estadisticas/7/0/">Por Productos General</a>
		</small>
        
      </h1>
       
    </section>
 
   <!-- Main content -->
    <section class="content">
      
	  <%if mostrarBAR then%> 
	  
	  <div class="row">
        <div class="col-md-12">
          <!-- Line chart -->
          <div class="box box-primary">
            <div class="box-header with-border">
              <i class="fa fa-bar-chart-o"></i>

              <h3 class="box-title">Ventas Diarias en $</h3>

               <div class="box-tools pull-right">
                <button type="button" class="btn btn-default btn-sm" data-widget="collapse"><i class="fa fa-minus"></i>
                </button>
                 
              </div>
            </div>
            <div class="box-body">
              <div id="line-chart" style="height: 300px;"></div>
            </div>
            <!-- /.box-body-->
          </div>
          <!-- /.box -->
		
	  <div class="row">
		<div class="col-md-12">
          <!-- Bar chart -->
          <div class="box box-primary">
            <div class="box-header with-border">
              <i class="fa fa-bar-chart-o"></i>

              <h3 class="box-title">Ventas Mensuales en $</h3>
			  <div class="box-tools pull-right">
                <button type="button" class="btn btn-default btn-sm" data-widget="collapse"><i class="fa fa-minus"></i>
                </button>
                 
              </div>
            </div>
            <div class="box-body">
              <div id="bar-chart" style="height: 300px;"></div>
            </div>
            <!-- /.box-body-->
          </div>
          <!-- /.box -->
		</div>
      <!-- /.row -->
	  <%end if%>
	  
	  <%if mostrarPIE then%> 
	  <div class="row">
        <div class="col-md-8">
          

          <!-- DONUT CHART -->
          <div class="box box-danger">
            <div class="box-header with-border">
              <h3 class="box-title"><%=sTit_Est%></h3>             
            </div>
            <div class="box-body">
              <canvas id="pieChart" style="height:250px"></canvas>
            </div>
            <!-- /.box-body -->
          </div>
          <!-- /.box -->

        </div>
        
		<div class="col-md-4"> 

          <!-- PRODUCT LIST -->
          <div class="box box-primary">
            <div class="box-header with-border">
              <h3 class="box-title">Detalle</h3>
 
            </div>
            <!-- /.box-header -->
            <div class="box-body">
              <ul class="products-list product-list-in-box">
               <%
				p = 0
				 
				set rsGr1 = conn.execute(sSql_Est)
				while not rsGr1.eof
					color = arrayColores(p)
					
					p = p + 1
					cantidad = cantidad + rsGr1("cantidad")
					%>
					<li class="item">                   
					  <div class="product-info">
						<span class="label label-warning pull-right" style="background-color:<%=color%>; width:100px"> <%=rsGr1("porcentaje")%> %</span> 
						<span class="product-description">
						  <%if rsGr1("detalleID")<>0 then%>
						  <a href="estadisticas/1/<%=rsGr1("detalleID")%>/">
						  <%end if%>
						  
						  <%=rsGr1("nombre")%> (<%=rsGr1("cantidad")%>)
						  
						  <%if rsGr1("detalleID")<>0 then%>
						  </a>
						  <%end if%>
						</span>
					  </div>
					</li>
					<%rsGr1.movenext
				wend%>
				
					<li class="item">                   
					  <div class="product-info">
						<span class="label label-warning pull-right" style="background-color:#000000; width:100px"> 100 %</span> 
						<span class="product-description">
						  Total (<%=cantidad%>)
						</span>
					  </div>
					</li>
                
              </ul>
            </div>
			<%set rsGr1 = nothing%>
            
          </div>
          <!-- /.box -->
        </div>
        <!-- /.col -->
		
		 

        </div>
        <!-- /.col (RIGHT) -->
      </div>
      <!-- /.row -->
	  <%end if%>
	   
	  
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->
<!-- /.content-wrapper --> 