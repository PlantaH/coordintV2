<%
conn.execute("update  Solicitudes_Cliente set NuevoRegistro=1 where NuevoRegistro=0")
 
 
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/pga.jpg" width="100px" > Gestion Envios <%=tit%> 
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- #include file="Botones.asp" -->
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
							
							<div class="col-xs-12 col-sm-1" >
								<label>Identificador:</label> 
								<input type="text" class="form-control" name="fil_NroGuia" id="fil_NroGuia" maxlength="20" placeholder="ingrese nro de guia ..." value="<%=session("VEN_FIL_NroGuia")%>" />
							</div>
							
							 
							<div class="col-xs-12 col-sm-1">
								<label>Solicitante</label>
								<input type="text" class="form-control" name="fil_Destinatario" id="fil_Destinatario" maxlength="50" placeholder="ingrese destinatario ..." value="<%=session("VEN_FIL_Destinatario") %>"  />
							</div>
							<div class="col-xs-12 col-sm-1">
								<label>Estado</label>
								<input type="text" class="form-control" name="fil_Estado" id="fil_Estado" maxlength="50" placeholder="ingrese estado ..." value="<%=session("VEN_FIL_Estado") %>"  />
							</div>
							<div class="col-xs-12 col-sm-2">
								<label>Retiro Desde</label>
								<input type="date" class="form-control" name="fil_FechaDesde" id="fil_FechaDesde" tabindex="1" value="<%=session("VEN_FIL_FechaDesde_Val")%>"  />
							</div>
							<div class="col-xs-12 col-sm-2">
								<label>Retiro Hasta</label>
								<input type="date" class="form-control" name="fil_FechaHasta" id="fil_FechaHasta" tabindex="1" value="<%=session("VEN_FIL_FechaHasta_Val")%>"  />
							</div>
							 
							<div class="col-xs-12 col-sm-2">
								 
								<button style="margin-top:22px" type="submit" class="btn btn-primary">Filtrar</button>
								
								<%if session("VE_FIL_Exportar") then%><button style="margin-top:22px" type="button" class="btn btn-warning" onclick="window.open('SAN_Exportar_Reporte.asp')">Exportar</button><%end if%>
								 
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
			<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer; font-size:12px; font-weight:bold"  > 
			  <thead>
				<tr>
				  <th>ID</th>
				  <th>Identificador</th>
				    <th>Fecha_Retiro</th>
				  <th>Horario_Retiro</th> 
				  
				  <th>Estado</th>
				  <th>Asignado</th>				  
				  <th>Solicitante</th>
				  <th>DireccionSolicitante</th>				  
				  
				  <th>Otro_Solicitante_Direcc_Solicitante</th>
				  <th>Nivel_Urgencia</th>
				  
				 
				  <th>Direccion_Retiro</th>
				  
				   <th>Otra_Direccion_Retiro</th>
				   
				
			      <th>Direccion_Intermedia1</th> 
				  
				 <th>Direccion_Entrega</th> 

				<th>Horario_Entrega</th>
				<th>Direccion_Retorno</th>
				<th>Acuse_Recepcion</th>
				<th>Debe_retornar_con</th>	
				<th>Cuenta</th>	
				<th>Precio</th>	
				<th>Demora</th>					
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