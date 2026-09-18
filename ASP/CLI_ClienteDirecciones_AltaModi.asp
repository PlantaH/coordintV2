<%	
backURL = Application("Dominio")  & "clientedirecciones/"
ID = request("ID")
pN = request("pN") 

session("CLI_SSQL_BACK") ="SI"

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
		
	Habilitado = 0		
	if request("Habilitado") = "on" then Habilitado = 1
	
	'***************************************************************************************************
	if request("ID") = "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Cliente_Direcciones_Alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		 
		Cmd(1) = request("Nombre")
		 
		Cmd(2) = request("Direccion")
		Cmd(3) = request("Latitud")
		Cmd(4) = request("Longitud")
		Cmd(5) = Habilitado
		
		Cmd(6) = request("map_ad_cityname")
		Cmd(7) = request("map_ad_countryNameShort")
		Cmd(8) = request("map_ad_countryNameLong")
		Cmd(9) = replace(request("map_ad_lat"),",",".")
		Cmd(10) = replace(request("map_ad_lng"),",",".")
		Cmd(11) = request("map_ad_address")
		
		Cmd(12) = request("piso")
		Cmd(13) = request("departamento")
		
															
		Cmd.execute,,adexecutenorecords	
		response.redirect backURL 
	else
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Cliente_Direcciones_Modi"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("ID")
		Cmd(2) = request("Nombre")
		 
		Cmd(3) = request("Direccion")
		Cmd(4) = request("Latitud")
		Cmd(5) = request("Longitud")
		Cmd(6) = Habilitado
		
		Cmd(7) = request("map_ad_cityname")
		Cmd(8) = request("map_ad_countryNameShort")
		Cmd(9) = request("map_ad_countryNameLong")
		Cmd(10) = replace(request("map_ad_lat"),",",".")
		Cmd(11) = replace(request("map_ad_lng"),",",".")
		Cmd(12) = request("map_ad_address")
		
		Cmd(13) = request("piso")
		Cmd(14) = request("departamento")
														
		Cmd.execute,,adexecutenorecords	
	end if
		
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
	sSql = "select * from Cliente_Direcciones where ID = " & ID
	set rs=conn.execute(sSql)
		
	ID		= rs("ID")	
	
	 
	Nombre = rs("Nombre")
	 
	Direccion = rs("Direccion")
	Latitud = rs("Latitud")
	Longitud = rs("Longitud")
	 
	
	Habilitado = ""
	if rs("Habilitado") then Habilitado= " checked "


	map_ad_cityname = rs("map_ad_cityname")
	map_ad_countryNameShort = rs("map_ad_countryNameShort")
	map_ad_countryNameLong = rs("map_ad_countryNameLong")
	map_ad_lat = rs("map_ad_lat")
	map_ad_lng = rs("map_ad_lng")
	map_ad_address = rs("map_ad_address")
	 
	 
	 ''para test (BORRAR)
	Latitud = map_ad_lat
	Longitud = map_ad_lng
	mapAddress = map_ad_address
	''	
	
	piso = rs("piso")
	Departamento = rs("Departamento")
else	
	Latitud = "-34.6098164"
	Longitud = "-58.3947948"
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Direcciones NewPga
            <!--<small>advanced tables</small>-->
          </h1>
          <!-- include file="botones.asp" -->
        </section>

        <!-- Main content -->
		
		
			<section class="content">
			  <div class="row">
				<div class="col-xs-12 col-lg-12">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<%if MsjValidado<>"" then%>
						<div class="box-header">
						  <h3 class="box-title"><%=MsjValidado%></h3>			  
						</div><!-- /.box-header -->
					<%else%>
					 
						<div class="box-body body-form">
						  <form role="form"  method="post" id="formABM"> 
							<input type="hidden" name="boton" value="ACEPTAR">
							<input type="hidden" name="ID" value="<%=ID%>">
							<input type="hidden" name="pN" value="<%=pN%>">
							
							<input type="hidden" name="Latitud" value="<%=Latitud%>">
							<input type="hidden" name="Longitud" value="<%=Longitud%>">
							
							<input type="hidden" name="Sexo" value="<%=Sexo%>">
							<input type="hidden" name="TipoDocumentoID" value="1">
							<input type="hidden" name="FechaNacimiento" value="<%=FechaNacimiento%>">
							
							<!--init map info -->
							<input type="hidden" name="map_ad_cityname" id="map_ad_cityname" value="<%=map_ad_cityname%>">
							<input type="hidden" name="map_ad_countryNameShort" id="map_ad_countryNameShort" value="<%=map_ad_countryNameShort%>">
							<input type="hidden" name="map_ad_countryNameLong" id="map_ad_countryNameLong" value="<%=map_ad_countryNameLong%>">
							<input type="hidden" name="map_ad_lat" id="map_ad_lat" value="<%=Latitud%>">
							<input type="hidden" name="map_ad_lng" id="map_ad_lng" value="<%=Longitud%>">
							<input type="hidden" name="map_ad_address" id="map_ad_address" value="<%=mapAddress%>">
							<!--end map info -->
							
							<div class="form-group">	
								
								
								
								<div class="row">									
									<div class="col-xs-12 col-sm-12">
										<label>Nombre</label>
										<input type="text" class="form-control" name="Nombre" id="Nombre" maxlength="50" placeholder="ingrese el nombre ..." required data-bv-notempty-message="El campo es requerido" value="<%=Nombre%>" />
									</div>
									
									 
								</div>
								 
								 
								
								<div class="row">	
									 
									<div class="col-xs-12 col-sm-8">
										<label>Direcci&oacute;n</label>
										<input type="text" class="form-control" name="Direccion" id="Direccion" maxlength="100" placeholder="ingrese la direccion ..."  data-bv-notempty-message="El campo es requerido" value="<%=Direccion%>"  />
									</div>
									
									<div class="col-xs-12 col-sm-2">
										<label>Piso</label>
										<input type="text" class="form-control" name="Piso" id="Piso" maxlength="50" placeholder="ingrese el Piso ..."   value="<%=Piso%>" />
									</div>
									
									<div class="col-xs-12 col-sm-2">
										<label>Departamento</label>
										<input type="text" class="form-control" name="Departamento" id="Departamento" maxlength="50" placeholder="ingrese el Departamento ..."   value="<%=Departamento%>" />
									</div>
									
								</div>
								 
								 
							</div>
							<!--
							<div class="row">	
								<div class="col-xs-12 col-sm-12">

									<label>Ubicaci&oacute;n <i class="fa fa-map-marker" aria-hidden="true"></i></label>
									<div class="map--ad-imglink">
										<a href="#" data-toggle="modal" data-target="#gmapsModal" id="map_ad_imglink">
											<%if Latitud<>"0" and Longitud<>"0" then%>
												<img src="https://maps.googleapis.com/maps/api/staticmap?markers=<%=Latitud%>,<%=Longitud%>&size=200x120&;zoom=14&key=<%=Application("GmapKey")%>" data-key="<%=Application("GmapKey")%>" alt="" />
											<%else%>
												<span>Ubicación no localizada</span>
												<img src="base/no_gmap.gif" width="150" height="113" alt="" />
											<%end if%>
										</a>
										<div class="map--ad-imglink-latlong">
											<span>Latitud: <strong id="map_ad_latlink"><%=Latitud%></strong></span>
											<span>Longitud: <strong id="map_ad_lnglink"><%=Longitud%></strong></span>
										</div>
									</div>

								</div>
							</div>
							-->
							<div class="form-group">
							  <label>Habilitado</label>
							  <input type="checkbox" id="Habilitado" name="Habilitado" class="flat-blue <%=Habilitado%>" <%=Habilitado%>>
							</div>
							
							<div class="box-footer">
								<button type="submit" class="btn btn-primary">Guardar</button>
								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
						  </form>
						</div><!-- /.box-body -->		
					<%end if%>
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			<!--</section>--><!-- /.content -->
		 
		 
      </div><!-- /.content-wrapper -->

	<!-- Modal Mapa -->
	<div class="modal fade" id="gmapsModal" tabindex="-1" role="dialog" aria-labelledby="gmapsModalLabel" aria-hidden="true">

		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
					<h4 class="modal-title" id="myModalLabel">Ubicar en el mapa</h4>
				</div>

				<!--
				<form id="map_ad_form">

					<input type="hidden" name="map_ad_cityname" id="map_ad_cityname">
					<input type="hidden" name="map_ad_countryNameShort" id="map_ad_countryNameShort">
					<input type="hidden" name="map_ad_countryNameLong" id="map_ad_countryNameLong">
					<input type="hidden" name="map_ad_lat" id="map_ad_lat" value="<%=Latitud%>">
					<input type="hidden" name="map_ad_lng" id="map_ad_lng" value="<%=Longitud%>">
					<input type="hidden" name="map_ad_address" id="map_ad_address" value="<%=mapAddress%>">

				</form>
				-->

				<div class="modal-body" id="mapAdLocation">

					<div class="map--ad-search-bar">
							<div class="input-group col-md-12">
									<input type="text" id="map_ad_search_bar" class="form-control input-lg" placeholder="Buscar" value="<%=mapAddress%>" />
									<span class="input-group-btn">
											<button class="btn btn-info btn-lg" type="button">
													<i class="glyphicon glyphicon-search"></i>
											</button>
									</span>
							</div>
					</div>

					<div class="map--ad-search-mapwindow" id="mapPunInt"></div>

				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Cerrar</button>
					<!--<button type="button" class="btn btn-primary" id="map_ad_save">Guardar</button>-->
				</div>
			</div>
		</div>
	</div>
	<!-- -->