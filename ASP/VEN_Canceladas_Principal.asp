<%


PER_Alta = false



session("VEN_EstadoID_Lista")  = ""
session("VEN_EstadoTrackID_Lista") = ""
Permisos(69)
tit = " - Canceladas NX"

url_exportar = ""
url_exportar_Titulo = ""

%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/tnaranja.png" width="100px" > Envios <%=tit%>  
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
				  <th>Lote / Sucursal</th>
				  <th>Fecha Carga</th>				  
				  <th>Direccion</th>
				  <th>Destinatario</th>
				  <th>Asignado</th>
				  <th>Estado</th>
				  <th>Finalizado</th>
				 
				  <th>Cierre</th>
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