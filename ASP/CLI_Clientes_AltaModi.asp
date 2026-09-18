<%	
backURL = Application("Dominio")  & "clientes/"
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
		Cmd.CommandText = "CLI_Clientes_Alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("Email")
		Cmd(2) = request("Clave")
		Cmd(3) = request("Nombre")
		Cmd(4) = request("Apellido")
		Cmd(5) = request("FechaNacimiento")
		Cmd(6) = request("Telefono")
		Cmd(7) = 1
		Cmd(8) = request("Documento")
		Cmd(9) = request("Sexo")
		Cmd(10) = request("ProvinciaID")
		Cmd(11) = request("Direccion")
		Cmd(12) = request("Latitud")
		Cmd(13) = request("Longitud")
		Cmd(14) = Habilitado
		
		Cmd(15) = request("map_ad_cityname")
		Cmd(16) = request("map_ad_countryNameShort")
		Cmd(17) = request("map_ad_countryNameLong")
		Cmd(18) = replace(request("map_ad_lat"),",",".")
		Cmd(19) = replace(request("map_ad_lng"),",",".")
		Cmd(20) = request("map_ad_address")
		
															
		Cmd.execute,,adexecutenorecords	
		response.redirect backURL 
	else
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Clientes_Modi"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("ID")
		Cmd(2) = request("Email")
		Cmd(3) = request("Clave")
		Cmd(4) = request("Nombre")
		Cmd(5) = request("Apellido")
		Cmd(6) = request("FechaNacimiento")
		Cmd(7) = request("Telefono")
		Cmd(8) = 1
		Cmd(9) = request("Documento")
		Cmd(10) = request("Sexo")
		Cmd(11) = request("ProvinciaID")
		Cmd(12) = request("Direccion")
		Cmd(13) = request("Latitud")
		Cmd(14) = request("Longitud")
		Cmd(15) = Habilitado
		
		Cmd(16) = request("map_ad_cityname")
		Cmd(17) = request("map_ad_countryNameShort")
		Cmd(18) = request("map_ad_countryNameLong")
		Cmd(19) = replace(request("map_ad_lat"),",",".")
		Cmd(20) = replace(request("map_ad_lng"),",",".")
		Cmd(21) = request("map_ad_address")
														
		Cmd.execute,,adexecutenorecords	
	end if
		
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
	sSql = "select * from Clientes where ID = " & ID
	set rs=conn.execute(sSql)
		
	ID		= rs("ID")	
	
	Email = rs("Email")
	Clave = rs("Clave")
	Nombre = rs("Nombre")
	Apellido = rs("Apellido")
	FechaNacimiento = rs("FechaNacimiento")
	Telefono = rs("Telefono")
	TipoDocumentoID = rs("TipoDocumentoID")
	Documento = rs("Documento")
	Sexo = rs("Sexo")
	ProvinciaID = rs("ProvinciaID")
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
            Clientes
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
									<div class="col-xs-6 col-sm-6">
										<label>Nombre</label>
										<input type="text" class="form-control" name="Nombre" id="Nombre" maxlength="50" placeholder="ingrese el nombre ..." required data-bv-notempty-message="El campo es requerido" value="<%=Nombre%>" />
									</div>
									
									<div class="col-xs-6 col-sm-6">
										<label>Apellido</label>
										<input type="text" class="form-control" name="Apellido" id="Apellido" maxlength="50" placeholder="ingrese el apellido ..." required data-bv-notempty-message="El campo es requerido" value="<%=Apellido%>" />
									</div>
								</div>
								
								<div class="row">	
									
									<div class="col-xs-6 col-sm-6">
										<label>CUIT/CUIL</label>
										<input type="text" class="form-control" name="Documento" id="Documento" maxlength="50" value="<%=Documento%>" />
									</div>
									 
									 
									<div class="col-xs-6 col-sm-6">
										<label>Tel&eacute;fono</label>
										<input type="text" class="form-control" name="Telefono" id="Telefono" maxlength="50" placeholder="ingrese la telefono ..."   value="<%=Telefono%>" />
									</div>
									
								</div>
								
								
								<div class="row">									
									<div class="col-xs-6 col-sm-6">
										<label>Email</label>
										<input type="text" class="form-control" name="Email" id="Email" maxlength="50" placeholder="ingrese el Email ..." required data-bv-notempty-message="El campo es requerido" value="<%=Email%>" />
									</div>
									
									<div class="col-xs-6 col-sm-6">
										<label>Clave</label>
										<input type="text" class="form-control" name="Clave" id="Clave" maxlength="50" placeholder="ingrese el Clave ..." required data-bv-notempty-message="El campo es requerido" value="<%=Clave%>" />
									</div>
								</div>
								
								<div class="row">	
									<div class="col-xs-3 col-sm-3">
									  <label>Provincia</label>
									  <select name="ProvinciaID" id="a" class="form-control" required data-bv-notempty-message="El campo es requerido">
										<option value="">Seleccione una provincia</option>
										<%set pa=conn.execute("select * from Provincias order by Orden ")
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(ProvinciaID) then response.write "selected"%>><%=pa("Provincia")%></option>
										<%pa.movenext
										wend%>
										</select>
									</div>	
									
									<div class="col-xs-6 col-sm-9">
										<label>Direcci&oacute;n</label>
										<input type="text" class="form-control" name="Direccion" id="Direccion" maxlength="100" placeholder="ingrese la direccion ..."  data-bv-notempty-message="El campo es requerido" value="<%=Direccion%>"   />
									</div>
									
								</div>
								 
								 
							</div>
							
							 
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