<%	
backURL = Application("Dominio")  & "usuarios/"
ID = request("ID")
pN = request("pN") 
 

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
		
	'***************************************************************************************************
	ID		  = request("ID")
	nombre    = request("nombre")
	apellido  = request("apellido")
	clave     = request("clave")
	password  = request("password")
	email     = request("email")
	telefono  = request("telefono")
	empresa   = request("empresa")
	if request("habilitado")="on" then
		Habilitado = 1
	else
		Habilitado = 0
	end if
	
	if request("master")="on" then
		master = 1
	else
		master = 0
	end if	
	
	 
	AsignadorExterno = 0
	Santander = 0
	Recupero = 0
	operaCliente = 0
	operaEventuales = 0

	
	if request("ID") = "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "USR_Usuarios_Alta"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = nombre
		Cmd(2) = apellido
		Cmd(3) = clave
		Cmd(4) = password
		Cmd(5) = email
		Cmd(6) = telefono
		Cmd(7) = empresa
		Cmd(8) = Habilitado
		Cmd(9) = master
		
		Cmd(10) = request("Direccion")
		Cmd(11) = request("Latitud")
		Cmd(12) = request("Longitud")
		Cmd(13) = request("map_ad_cityname")
		Cmd(14) = request("map_ad_countryNameShort")
		Cmd(15) = request("map_ad_countryNameLong")
		Cmd(16) = replace(request("map_ad_lat"),",",".")
		Cmd(17) = replace(request("map_ad_lng"),",",".")
		Cmd(18) = request("map_ad_address")
		
		Cmd(19) = AsignadorExterno
		Cmd(20) = request("AsignadorExternoID")
		Cmd(21) = Santander
		Cmd(22) = Recupero
		Cmd(23) = operaCliente
		Cmd(24) = operaEventuales
														
		Cmd.execute,,adexecutenorecords	
		
		response.redirect backURL 
	else
				
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "USR_Usuarios_Modi"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		Cmd(2) = nombre
		Cmd(3) = apellido
		Cmd(4) = clave
		Cmd(5) = password
		Cmd(6) = email
		Cmd(7) = telefono
		Cmd(8) = empresa
		Cmd(9) = Habilitado
		Cmd(10) = master
		
		Cmd(11) = request("Direccion")
		Cmd(12) = request("Latitud")
		Cmd(13) = request("Longitud")
		Cmd(14) = request("map_ad_cityname")
		Cmd(15) = request("map_ad_countryNameShort")
		Cmd(16) = request("map_ad_countryNameLong")
		Cmd(17) = replace(request("map_ad_lat"),",",".")
		Cmd(18) = replace(request("map_ad_lng"),",",".")
		Cmd(19) = request("map_ad_address")
		
		Cmd(20) = AsignadorExterno
		Cmd(21) = request("AsignadorExternoID")
		Cmd(22) = Santander
		Cmd(23) = Recupero
		Cmd(24) = operaCliente
		Cmd(25) = operaEventuales
		
		Cmd.execute,,adexecutenorecords

		'--- Verificación en dos pasos: resetear autenticador ---
		if request.form("reset2fa")="on" and isNumeric(ID) then
			conn.execute "update usuarios set TotpSecret = NULL, TotpEnabled = 0, TotpLastStep = NULL where UsuarioID = " & CLng(ID) & _
				"; if COL_LENGTH('dbo.usuarios','TotpActivado') is not null exec('update usuarios set TotpActivado = NULL where UsuarioID = " & CLng(ID) & "')", , 128
		end if
	end if
		
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
		
	Set rs = conn.execute("exec  USR_Usuarios_Cons  -1," & ID & ",null")

	ID		  = rs("UsuarioID")	
	nombre    = rs("nombre")
	apellido  = rs("apellido")
	clave     = rs("clave")
	password  = rs("password")
	email     = rs("email")
	telefono  = rs("telefono")
	empresa   = rs("empresa")
	if rs("estado") then
		Habilitado = " checked "
	else
		Habilitado = ""
	end if	
	
	if rs("master") then
		master = " checked "
	else
		master = ""
	end if	
	if rs("Santander") then
		Santander = " checked "
	else
		Santander = ""
	end if
	
	Direccion = rs("Direccion")
	Latitud = rs("Latitud")
	Longitud = rs("Longitud")
	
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
	if rs("AsignadorExterno") then
		AsignadorExterno = " checked "
	else
		AsignadorExterno = ""
	end if	
	
	AsignadorExternoID = rs("AsignadorExternoID")

	if rs("Recupero") then
		Recupero = " checked "
	else
		Recupero = ""
	end if
	
	if rs("operaCliente") then
		operaCliente = " checked "
	else
		operaCliente = ""
	end if
	
	if rs("operaEventuales") then
		operaEventuales = " checked "
	else
		operaEventuales = ""
	end if
	
	
	'--- Verificación en dos pasos: estado ---
	tfaDisponible = false : tfaActivo = false : tfaDesde = ""
	on error resume next
	set rsT = conn.execute("select * from usuarios where UsuarioID = " & CLng(ID))
	if err.number = 0 and not rsT.eof then
		for each f in rsT.Fields
			if LCase(f.Name) = "totpenabled" then tfaDisponible = true
		next
		if tfaDisponible then
			if not IsNull(rsT("TotpEnabled")) then
				if CBool(rsT("TotpEnabled")) and Len(Trim("" & rsT("TotpSecret"))) > 0 then tfaActivo = true
			end if
			if tfaActivo then
				for each f in rsT.Fields
					if LCase(f.Name) = "totpactivado" then
						if not IsNull(f.Value) then tfaDesde = Right("0" & Day(f.Value), 2) & "/" & Right("0" & Month(f.Value), 2) & "/" & Year(f.Value)
					end if
				next
			end if
		end if
	end if
	set rsT = nothing
	err.clear
	on error goto 0
	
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
            Usuarios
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
									<div class="col-xs-12 col-sm-6">
									<label>Nombre</label>
										<input type="text" class="form-control" name="Nombre" id="Nombre" maxlength="50" placeholder="ingrese el nombre ..." required data-bv-notempty-message="El campo es requerido" value="<%=Nombre%>" />
									</div>
								 								
									<div class="col-xs-12 col-sm-6">
										<label>Apellido</label>
										<input type="text" class="form-control" name="Apellido" id="Apellido" required data-bv-notempty-message="El Orden es requerido"  placeholder="Ingrese el Apellido" value="<%=Apellido%>"/>
									</div>
								</div>
								
								
								<div class="row">									
									<div class="col-xs-12 col-sm-6">
									<label>Usuario</label>
										<input type="text" class="form-control" name="clave" id="clave" maxlength="50" placeholder="ingrese la clave ..." required data-bv-notempty-message="El campo es requerido" value="<%=clave%>" />
									</div>
								 								
									<div class="col-xs-12 col-sm-6">
										<label>Clave</label>
										<input type="text" class="form-control" name="password" id="password" required data-bv-notempty-message="El password es requerido"  placeholder="Ingrese el password" value="<%=password%>"/>
									</div>
								</div>
								
								<div class="row">									
									<div class="col-xs-12 col-sm-6">
									<label>Email</label>
										<input type="text" class="form-control" name="email" id="email" maxlength="50" placeholder="ingrese el email ..." required data-bv-notempty-message="El campo es requerido" value="<%=email%>" />
									</div>
								 								
									<div class="col-xs-12 col-sm-6">
										<label>Telefono</label>
										<input type="text" class="form-control" name="telefono" id="telefono"  placeholder="Ingrese el telefono" value="<%=telefono%>"/>
									</div>
								</div>
								
								<div class="row">									
									<div class="col-xs-3 col-sm-3">
									<label>Empresa</label>
										<input type="text" class="form-control" name="empresa" id="empresa" maxlength="50" placeholder="ingrese la empresa ..." value="COORDINT" readonly />
									</div>
									
									<div class="col-xs-3 col-sm-3">
									  <label>Asignador Externo</label>
									  <select name="AsignadorExternoID" id="AsignadorExternoID" class="form-control" >
										<option value="0"></option>
										<%set pa=conn.execute("select UsuarioID,apellido,nombre from usuarios where AsignadorExterno=1 order by apellido,nombre")
										while not pa.eof%>
											<option value="<%=pa("UsuarioID")%>" <%if pa("UsuarioID")=cint(AsignadorExternoID) then response.write "selected"%>><%=pa("apellido")%>,<%=pa("nombre")%></option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
									
									<div class="col-xs-6 col-sm-6">
										<label>Direcci&oacute;n</label>
										<input type="text" class="form-control" name="Direccion" id="Direccion" maxlength="100" placeholder="ingrese la direccion ..."  data-bv-notempty-message="El campo es requerido" value="<%=Direccion%>"   />
									</div>
								</div>
							</div>
							
							<!--<div class="row">	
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
							</div>-->
							
							<div class="form-group">
							  <label>Master</label>
							  <input type="checkbox" class="flat-blue <%=Master%>" id="Master" name="Master" <%=Master%>>
							  
							  
							  <label>Habilitado</label>
							  <input type="checkbox" class="flat-blue <%=Habilitado%>" id="Habilitado" name="Habilitado" <%=Habilitado%>>
							</div>
							
							<%if ID<>"" and tfaDisponible then%>
							<style>
								.tfa { border-top: 1px solid #eef1f5; padding: 14px 0 6px; margin-top: 4px; }
								.tfa__titulo { display: block; font-weight: 600; color: #6b7280; margin-bottom: 8px; }
								.tfa__fila { display: flex; flex-wrap: wrap; align-items: center; gap: 14px; }
								.tfa__estado { display: inline-flex; align-items: center; gap: 7px; padding: 4px 12px; border-radius: 999px; font-weight: 600; font-size: 13px; }
								.tfa__estado:before { content: ""; width: 7px; height: 7px; border-radius: 50%; background: currentColor; }
								.tfa__estado.is-on { background: #e7f6ee; color: #15803d; }
								.tfa__estado.is-off { background: #f1f3f6; color: #6b7280; }
								.tfa__reset { display: inline-flex; align-items: center; gap: 8px; margin: 0; font-weight: normal; color: #374151; cursor: pointer; }
							</style>
							<div class="tfa">
								<span class="tfa__titulo">Verificaci&oacute;n en dos pasos</span>
								<div class="tfa__fila">
									<%if tfaActivo then%>
										<span class="tfa__estado is-on"><%if tfaDesde<>"" then%>Activa desde el <%=tfaDesde%><%else%>Activa<%end if%></span>
										<label class="tfa__reset">
											<input type="checkbox" class="flat-blue" name="reset2fa" id="reset2fa">
											Resetear autenticador (el usuario escanear&aacute; un c&oacute;digo QR nuevo en el pr&oacute;ximo ingreso)
										</label>
									<%else%>
										<span class="tfa__estado is-off">Sin configurar</span>
										<span class="text-muted">En el pr&oacute;ximo ingreso se le pedir&aacute; vincular su autenticador.</span>
									<%end if%>
								</div>
							</div>
							<%end if%>
							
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
				</div>
			</div>
		</div>
	</div>
	<!-- -->
