<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Datos del Hotel
		<!--<small>advanced tables</small>-->
	  </h1>
	 <!-- #include file="SaldoH.asp" -->
	</section>

	<!-- Main content -->
	<%
	MsjDatos = ""
	
	set rs = conn.execute("select * from hoteles where HotelID = " & session("HotelID"))
	
	while not rs.eof
		Nombre	 = rs("Nombre")
		Direccion	= rs("Direccion")
		Ciudad	= rs("Ciudad")
		Banco	= rs("Banco")
		Sucursal	= rs("Sucursal")
		RazonSocial	= rs("RazonSocial")
		CUIT	= rs("CUIT")
		TipoCuenta	= rs("TipoCuenta")
		NumCuenta	= rs("NumCuenta")
		CBU	= rs("CBU")
		QAlias	= rs("Alias")		
		PaisID = rs("PaisID")
		
		Usuario = rs("Usuario")
		Pass = rs("Pass")
		ConfirmaPass  = rs("pass")
		
		
	rs.movenext
	wend
	
	if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="Datos"  then	
		
		set es = conn.execute("select * from hoteles where hotelid<>" & session("HotelID") & " and usuario='" & request("Usuario") & "' and pass='" & request("Password") & "'")
		
		if es.eof then		
			Set Cmd = Server.CreateObject("ADODB.Command")
			Cmd.Activeconnection = conn
			Cmd.CommandText = "Front_Hoteles_Modi"
			Cmd.CommandType = 4
									
			Cmd.parameters.refresh				
			
			Cmd(1) = session("HotelID")		
			Cmd(2) = toxhtml(request("Nombre"))
			Cmd(3) = toxhtml(request("Direccion"))
			Cmd(4) = request("Ciudad")
			Cmd(5) = request("Banco")
			Cmd(6) = request("Sucursal")
			Cmd(7) = request("RazonSocial")
			Cmd(8) = request("CUIT")
			Cmd(9) = request("TipoCuenta")
			Cmd(10) = request("NumCuenta")
			Cmd(11) = request("CBU")
			Cmd(12) = request("Alias")						
			Cmd(13) = request("PaisID")
			Cmd(14) = request("Usuario")
			Cmd(15) = request("Password")			
												
			Cmd.execute,,adexecutenorecords
			
			ID = request("ID")
			
			session("Cliente_Nombre") = request("Nombre")
			session("Cliente_Email") = request("Usuario")
			session("Cliente_RazonSocial") = request("RazonSocial")
			session("Cliente_PaisID") = request("PaisID")
			
			MsjDatos = "Los datos fueron actualizados con éxito!"
			
		else
			response.write "Error. Ya existe el usuario"
			response.End()
		end if
		
		
		
	end if%>
	
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-12">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjDatos<>"" then%>
				<div class="box-header">
				  <h3 class="box-title"><%=MsjDatos%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='./'">continuar</button>
					</div>				  
				</div><!-- /.box-header -->
			<%else%>
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formDatos">
					<input type="hidden" name="QueCarga" value="Datos">
					<div class="form-group form-register">
						<label for="">Nombre de la empresa:</label>
						<span class="fa fa-user"></span>
						<input type="text" class="form-control" name="nombre" id="nombre" value="<%=toxhtml(Nombre)%>" placeholder="tu nombre" required data-bv-notempty-message="El nombre es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="">Dirección:</label>
						<span class="fa fa-user"></span>
						<input type="text" class="form-control" name="Direccion" id="Direccion" value="<%=toxhtml(Direccion)%>" placeholder="la direccion" required data-bv-notempty-message="La direccion es requerida"/>
					</div>
					<div class="form-group form-register">
						<label for="">Pa&iacute;s:</label>
						<span class="fa fa-map-marker"></span>
						<select name="PaisID" id="PaisID" class="form-control" >
							<%set pa = conn.execute("select * from paises order by pais")
							while not pa.eof%>
								<option value="<%=pa("PaisID")%>" <%if pa("PaisID")=PaisID then response.write "selected"%>><%=pa("Pais")%></option>
							<%pa.movenext
							wend%>
						</select>
					</div>
					<div class="form-group form-register">
						<label for="Ciudad">Ciudad:</label>
						<span class="fa fa-user"></span>
						<input type="text" class="form-control" name="Ciudad" id="Ciudad" placeholder="la ciudad" value="<%=Ciudad%>" required data-bv-notempty-message="La ciudad es requerida"/>
					</div>
					<div class="form-group form-register">
						<label for="Banco">Banco:</label>
						<span class="fa fa-mobile"></span>
						<input type="text" class="form-control" name="Banco" id="Banco" placeholder="el Banco" value="<%=Banco%>" required data-bv-notempty-message="El Banco es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="Sucursal">Sucursal:</label>
						<span class="fa fa-comments"></span>
						<input type="text" class="form-control" name="Sucursal" id="Sucursal" placeholder="la sucursal" value="<%=Sucursal%>" required data-bv-notempty-message="La sucursal es requerida"/>
					</div>
					<div class="form-group form-register">
						<label for="RazonSocial">Razón social:</label>
						<span class="fa fa-group"></span>
						<input type="text" class="form-control" name="RazonSocial" id="RazonSocial" value="<%=toxhtml(RazonSocial)%>" placeholder="la razón social" required data-bv-notempty-message="La razón social es requerida"/>
					</div>
					<div class="form-group form-register">
						<label for="CUIT">CUIT / CNPJ / RUT / RUC / NIT:</label>
						<span class="fa fa-group"></span>
						<input type="text" class="form-control" name="cuit" id="cuit" value="<%=toxhtml(cuit)%>" placeholder="El CUIT / CNPJ / RUT / RUC / NIT" required data-bv-notempty-message="El CUIT / CNPJ / RUT / RUC / NIT es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="TipoCuenta">Tipo de cuenta:</label>
						<span class="fa fa-comments"></span>
						<input type="text" class="form-control" name="TipoCuenta" id="TipoCuenta" placeholder="el tipo de cuenta" value="<%=toxhtml(TipoCuenta)%>" required data-bv-notempty-message="El tipo de cuenta es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="NumCuenta">Número de cuenta:</label>
						<span class="fa fa-comments"></span>
						<input type="text" class="form-control" name="NumCuenta" id="NumCuenta" placeholder="el número de cuenta" value="<%=toxhtml(NumCuenta)%>" required data-bv-notempty-message="El número de cuenta es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="CBU">CBU:</label>
						<span class="fa fa-comments"></span>
						<input type="text" class="form-control" name="CBU" id="CBU" placeholder="el CBU" value="<%=toxhtml(CBU)%>" required data-bv-notempty-message="El CBU es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="Alias">Alias:</label>
						<span class="fa fa-comments"></span>
						<input type="text" class="form-control" name="Alias" id="Alias" placeholder="el Alias" value="<%=toxhtml(Alias)%>"  data-bv-notempty-message="El Alias es requerido"/>
					</div>
					<div class="form-group form-register">
						<label for="">Usuario:</label>
						<span class="fa fa-envelope"></span>
						<input type="usuario" class="form-control" name="usuario" id="usuario" value="<%=usuario%>" placeholder="e-mail@ejemplo.com.ar" required data-bv-emailaddress-message="El formato de e-mail no es válido"/>
					</div>
					<div class="form-group form-register show-password">
						<label for="">Contraseña:</label>
						<span class="fa fa-unlock-alt"></span>
						<input type="password" class="form-control" name="password" id="password" value="<%=pass%>" placeholder="define tu contraseña"
						required data-bv-notempty-message="La contraseña es requerida y no puede estar vac&iacute;a"
						data-bv-identical="true" data-bv-identical-field="password2" data-bv-identical-message="La contraseña no coincide con la confirmación"
						data-bv-different="true" data-bv-different-field="nombre" data-bv-different-message="La contraseña no puede ser igual al nombre"/>
						<span class="show-password-btn fa fa-eye" title="Mostrar contraseña" data-title-on="Mostrar contraseña" data-title-off="Ocultar contraseña"></span>
					</div>
					
					<div class="form-group form-register show-password">
						<label for="">Confirmar contraseña:</label>
						<span class="fa fa-unlock-alt"></span>
						<input type="password" class="form-control" name="password2" id="password2" value="<%=pass%>" placeholder="repite tu contraseña"
						required data-bv-notempty-message="La confirmación de la contraseña es requerida y no puede estar vac&iacute;a"
						data-bv-identical="true" data-bv-identical-field="password" data-bv-identical-message="La contraseña que confirmó no coincide"
						data-bv-different="true" data-bv-different-field="nombre" data-bv-different-message="La contraseña no puede ser igual al nombre"/>
						<span class="show-password-btn fa fa-eye" title="Mostrar contraseña" data-title-on="Mostrar contraseña" data-title-off="Ocultar contraseña"></span>
					</div>
					

					<div class="register-footer">
						<div class="row">
							<div class="wrap-footer-group">
								<div class="footer-group">
									<div class="form-group col-xs-12 register-footer-text">
										<input type="checkbox" name="terminos" required data-bv-message="Por favor debe aceptar los términos y condiciones">
										Acepto los <a href="#" class="openBtn2" >Términos y condiciones</a>
									</div>
									<!-- Modal -->
									<div class="modal fade" id="myModal2" role="dialog">
										<div class="modal-dialog">
											<!-- Modal content-->
											<div class="modal-content">
												<div class="modal-header">
													<button type="button" class="close" data-dismiss="modal">×</button>
													<h4 class="modal-title">Términos y condiciones</h4>
												</div>
												<div class="modal-body body-modal-2">

												</div>
												<div class="modal-footer">
													<button type="button" class="btn btn-default" data-dismiss="modal">Cerrar</button>
												</div>
											</div>
										</div>
									</div>							
									<div class="col-xs-12 col-md-4">
										<button type="submit" class="btn btn-primary btn-block">Guardar</button>
									</div>
								</div>
							</div>
						</div>
					</div>
				  </form>
				</div><!-- /.box-body -->		
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->        
	  </div>   <!-- /.row -->
	</section><!-- /.content -->
</div><!-- /.content-wrapper -->