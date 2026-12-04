<%


PER_Alta = false

url_exportar = "EXP_Exportar_CodigoPostal.asp"
url_exportar_Titulo = "Exportar Por Codigo Postal"

url_exportar_2 = "VEN_Ventas_General_Reporte.asp"
url_exportar_2_Titulo = "Exportar Resultado"
Permisos(130) 


%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/tnaranja.png" width="100px" >  Listado General 
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- include file="Botones.asp" -->
  </section>
  
  <!-- Main content -->
  <section class="content table-custome1">
	
		<div class="row">
			<div class="col-xs-12">
				<div class="box"> 
					<div class="form-group">	
					<form role="form"  method="post" id="formABM"> 
						<input type="hidden" name="boton" value="ACEPTAR">
						<div class="row">
							<div class="col-xs-12 col-sm-12"> 
								 &nbsp;
							</div>
						</div>
						<div class="row">	
							
							<div class="col-xs-12 col-sm-2" >
								<label>Nro de Guia</label> 
								<input type="text" class="form-control" name="fil_NroGuia_G" id="fil_NroGuia_G" maxlength="20" placeholder="ingrese nro de guia ..." value="<%=session("VEN_FIL_NroGuia_G")%>" />
							</div>
												 
							<div class="col-xs-12 col-sm-1" >
								<label>Codigo</label> 
								<input type="text" class="form-control" name="fil_Codigo_G" id="fil_Codigo_G" maxlength="20" placeholder="ingrese Codigo ..." value="<%=session("VEN_FIL_Codigo_G")%>" />
							</div>
							
							<div class="col-xs-12 col-sm-1" >
								<label>Pack</label> 
								<input type="text" class="form-control" name="fil_Pack_G" id="fil_Pack_G" maxlength="20" placeholder="ingrese pack ..." value="<%=session("VEN_FIL_Pack_G")%>" />
							</div>
							
							
							<div class="col-xs-12 col-sm-1" >
								<label>Estado</label> 
								<input type="text" class="form-control" name="fil_Estado_G" id="fil_Estado_G" maxlength="20" placeholder="ingrese estado ..." value="<%=session("VEN_FIL_Estado_G")%>" />
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Destinatario</label>
								<input type="text" class="form-control" name="fil_Destinatario_G" id="fil_Destinatario_G" maxlength="50" placeholder="ingrese destinatario ..." value="<%=session("VEN_FIL_Destinatario_G") %>"  />
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Direccion</label>
								<input type="text" class="form-control" name="fil_Direccion_G" id="fil_Direccion_G" maxlength="50" placeholder="ingrese direccion ..." value="<%=session("VEN_FIL_Direccion_G") %>"  />
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Fecha Carga</label>
								<input type="text" class="form-control" name="fil_FechaCarga_G" id="fil_FechaCarga_G" maxlength="50" placeholder="ingrese aaaa/mm/dd" value="<%=session("VEN_FIL_FechaCarga_G") %>"  />
							</div>
							
							<div class="col-xs-12 col-sm-1">
								 
								<button style="margin-top:22px" type="submit" class="btn btn-primary">Filtrar</button>
								
								  
							</div>
						</div>
					</div>
					</form>
				</div>
			</div>
		</div>
	
		 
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
				  <th>Dif</th>
				  <th>Cierre</th>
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