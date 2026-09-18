<%



PER_Alta = false
Permisos(71)
 
 
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1> Importar Guias
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- #include file="Botones.asp" -->
  </section>
  
  <!-- Main content -->
  <section class="content table-custome1">
	<div class="row">
	  <%if session("IMP_ClienteID") = 7 then%>
	  <div class="col-xs-4"><center><button onclick="window.open('UPL_Uploads_Altamodi.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')" style="btn-success">Importar</button></center><br></div>
	  <!--
	  <div class="col-xs-4"><center><button onclick="window.open('UPL_Uploads_Admision.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')" style="btn-success">Enviar Guias con problemas a admision</button></center><br></div>
	  <div class="col-xs-4"><center><button onclick="window.open('UPL_Uploads_Problemas.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')" style="btn-success">Enviar a Guias con problemas</button></center><br></div>
      -->	 
	 <%end if%>
	  
	   
	  
	  <div class="col-xs-12">
		<div class="box">
		  <div class="box-body">
			<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  > 
			  <thead>
				<tr>
				  <th>Lote</th>
				  <th>Cliente</th>
				  <th>Archivo</th>				  
				  <th>Procesado</th>
				  <th>Registros</th>
				  <th>Fecha</th>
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