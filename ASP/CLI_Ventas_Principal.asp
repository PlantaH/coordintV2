<%


PER_Alta = false


session("TEC_EstadoID_Lista")  = ""
session("TEC_EstadoTrackID_Lista") = ""
Permisos(1072)
tit = " - Activos"
 
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/pga.jpg" width="100px" > Envios <%=tit%> 
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- #include file="Botones.asp" -->
  </section>
  
  <!-- Main content -->
  <section class="content table-custome1"> 
	 
	<div class="row">
	  <div class="col-xs-12">
		<div class="box">
		  <div class="box-body">
			<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  > 
			  <thead>
				<tr>
				  <th>ID</th>
				  <th>GUIA</th>
				  <th>Solicitante</th>
				  <th>DireccionRetiro</th>				  
				  <th>Otra_Direccion_Retiro</th>
				  <th>Fecha_Retiro</th>
				  <th>Horario_Retiro</th>
				  <th>Direccion_Intermedia1</th>
				  <th>Direccion_Entrega</th>
				  <th>Otra_Direccion_Entrega</th>
				  <th></th>
			      <th></th> 				  
				</tr>
			  </thead> 
	  
			</table>
		  </div>
		  <!-- /.box-body --> 
		</div>
		<!-- /.box --> 
		
	  </div>
	  <!-- /.col --> 
	</div>
	<!-- /.row --> 
  </section>
  <!-- /.content -->
   
</div>
<!-- /.content-wrapper --> 