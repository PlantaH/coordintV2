<%


Permisos(501)

if PER_Alta then url_nuevo = "clientesolicitantes-nuevo/"
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1> Solicitantes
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
			<table id="tablaDatos"  class="table table-striped table-bordered table-filter-top" style="width:100%; cursor:pointer"  >
			  <thead>
				<tr>
				  <th>ID</th>
				  <th>Nombre</th>
				  <th>Email</th>
				  <th>Telefono</th>
				  <th>Habilitado</th>
				  <th></th>  				  
				</tr>
			  </thead> 

			  <tfoot>
				<tr>
				  <th>ID</th>
				  <th>Nombre</th>
				  <th>Email</th>
				  <th>Telefono</th>
				  <th>Habilitado</th>			  
				</tr>
			  </tfoot> 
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