<%


PER_Alta = false


 
if session("REC_Modo") = 1 then
	session("REC_EstadoID_Lista")  = ""
	session("REC_EstadoTrackID_Lista") = ""
	Permisos(2072)
	tit = " - Activos"
end if

if session("REC_Modo") = 2 then 
	session("REC_EstadoID_Lista")  = ""
	session("REC_EstadoTrackID_Lista") = ""
	Permisos(2073)
	tit = " - Coordinados"
end if

if session("REC_Modo") = 4 then 
	session("REC_EstadoID_Lista")  = ""
	session("REC_EstadoTrackID_Lista") = ""
	Permisos(2075)
	tit = " - Contactados"
end if

'if session("REC_Modo") = 3 then 
'	session("REC_EstadoID_Lista")  = ""
'	session("REC_EstadoTrackID_Lista") = ""
'	Permisos(71)
'	tit = " - Exportados"
'end if
'if session("REC_Modo") = 4 then 
'	session("REC_EstadoID_Lista")  = ""
'	session("REC_EstadoTrackID_Lista") = ""
'	Permisos(73)
'	tit = " - Cerrados"
'end if

'if session("REC_Modo") = 22 then 
'	session("REC_EstadoID_Lista")  = ""
'	session("REC_EstadoTrackID_Lista") = ""
'	Permisos(72)
'	tit = " - Finalizados - NO ENTREGADOS"
'
'	url_exportar = "EXP_Exportar_Lista.asp"
'	url_exportar_Titulo = "Exportar Servicios"
'end if
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/conectta.png" width="100px" > Envios <%=tit%> 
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
								<label>Orden</label> 
								<input type="text" class="form-control" name="fil_NroGuia" id="fil_NroGuia" maxlength="20" placeholder="ingrese nro de guia ..." value="<%=session("REC_FIL_NroGuia")%>" />
							</div>
							
							 
							
							<div class="col-xs-12 col-sm-1">
								<label>Cliente</label>
								<input type="text" class="form-control" name="fil_Destinatario" id="fil_Destinatario" maxlength="50" placeholder="ingrese destinatario ..." value="<%=session("REC_FIL_Destinatario") %>"  />
							</div>
							<div class="col-xs-12 col-sm-1">
								<label>Estado</label>
								<input type="text" class="form-control" name="fil_Estado" id="fil_Estado" maxlength="50" placeholder="ingrese estado ..." value="<%=session("REC_FIL_Estado") %>"  />
							</div>
							<!--
							<div class="col-xs-12 col-sm-2">
								<label>Carga</label>
								<input type="date" class="form-control" name="fil_FechaCarga" id="fil_FechaCarga" tabindex="1" value="<%=session("REC_FIL_FechaCarga_Val")%>"  />
							</div>
							<div class="col-xs-12 col-sm-2">
								<label>Retirado</label>
								<input type="date" class="form-control" name="fil_FechaFinalizado" id="fil_FechaFinalizado" tabindex="1" value="<%=session("REC_FIL_FechaFinalizado_Val")%>"  />
							</div>
						    -->
							<div class="col-xs-12 col-sm-2">
								 
								<button style="margin-top:22px" type="submit" class="btn btn-primary">Filtrar</button>
								
								<%if session("VE_FIL_Exportar") then%><button style="margin-top:22px" type="button" class="btn btn-warning" onclick="window.open('REC_Exportar_Reporte.asp')">Exportar</button><%end if%>
								 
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
				  <th>OT</th>
				  <th>Cantidadd</th>
				  <th>Direccion</th>
				  <th>Localidad</th>	
				  <th>Cliente</th>
				  <th>Telefono</th>
				  <th>Recuperador</th>
				  <th>Estado</th>
				  <th>Bolsa</th>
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