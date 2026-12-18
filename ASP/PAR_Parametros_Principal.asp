<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Par&aacute;metros
		<!--<small>advanced tables</small>-->
	  </h1>
	 
	</section>

	<!-- Main content -->
	<%
	MsjDatos = ""
	
	
		
	if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="Datos"  then	
		
		'conn.execute("update Parametros set valor='" & request("CABA_C") & "' where campo = 'CABA_C'")
		'conn.execute("update Parametros set valor='" & request("CABA_M") & "' where campo = 'CABA_M'")
		'conn.execute("update Parametros set valor='" & request("CABA_G") & "' where campo = 'CABA_G'")
		
		'conn.execute("update Parametros set valor='" & request("GBA_C") & "' where campo = 'GBA_C'")
		'conn.execute("update Parametros set valor='" & request("GBA_M") & "' where campo = 'GBA_M'")
		'conn.execute("update Parametros set valor='" & request("GBA_G") & "' where campo = 'GBA_G'")
		
		'conn.execute("update Parametros set valor='" & request("SUR_C") & "' where campo = 'SUR_C'")
		'conn.execute("update Parametros set valor='" & request("SUR_M") & "' where campo = 'SUR_M'")
		'conn.execute("update Parametros set valor='" & request("SUR_G") & "' where campo = 'SUR_G'")
		
		'conn.execute("update Parametros set valor='" & request("NORTE_C") & "' where campo = 'NORTE_C'")
		'conn.execute("update Parametros set valor='" & request("NORTE_M") & "' where campo = 'NORTE_M'")
		'conn.execute("update Parametros set valor='" & request("NORTE_G") & "' where campo = 'NORTE_G'")
		
		'conn.execute("update Parametros set valor='" & request("OESTE_C") & "' where campo = 'OESTE_C'")
		'conn.execute("update Parametros set valor='" & request("OESTE_M") & "' where campo = 'OESTE_M'")
		'conn.execute("update Parametros set valor='" & request("OESTE_G") & "' where campo = 'OESTE_G'")
		
		'conn.execute("update Parametros set valor='" & request("AVISONUEVO") & "' where campo = 'AVISONUEVO'")
		
		'conn.execute("update Parametros set valor='" & request("LAPLATA_C") & "' where campo = 'LAPLATA_C'")
		'conn.execute("update Parametros set valor='" & request("LAPLATA_M") & "' where campo = 'LAPLATA_M'")
		'conn.execute("update Parametros set valor='" & request("LAPLATA_G") & "' where campo = 'LAPLATA_G'")
		
		'conn.execute("update Parametros set valor='" & request("GRANLAPLATA_C") & "' where campo = 'GRANLAPLATA_C'")
		'conn.execute("update Parametros set valor='" & request("GRANLAPLATA_M") & "' where campo = 'GRANLAPLATA_M'")
		'conn.execute("update Parametros set valor='" & request("GRANLAPLATA_G") & "' where campo = 'GRANLAPLATA_G'")
		
		'Horario de corte de asignacion (HH:MM). Solo se guarda si el formato es valido.
		HORA_CORTE_POST = trim(request("HORA_CORTE_ASIGNACION"))
		if len(HORA_CORTE_POST) = 4 and mid(HORA_CORTE_POST,2,1) = ":" then HORA_CORTE_POST = "0" & HORA_CORTE_POST
		if len(HORA_CORTE_POST) = 5 and mid(HORA_CORTE_POST,3,1) = ":" and isnumeric(left(HORA_CORTE_POST,2)) and isnumeric(right(HORA_CORTE_POST,2)) then
			if cint(left(HORA_CORTE_POST,2)) <= 23 and cint(right(HORA_CORTE_POST,2)) <= 59 then
				conn.execute("if exists (select 1 from Parametros where campo = 'HORA_CORTE_ASIGNACION') update Parametros set valor='" & HORA_CORTE_POST & "' where campo = 'HORA_CORTE_ASIGNACION' else insert into Parametros (campo, valor) values ('HORA_CORTE_ASIGNACION', '" & HORA_CORTE_POST & "')")
			end if
		end if
		
	end if
	
	Set rs = conn.execute("select * from parametros where campo = 'CABA_C'")
	CABA_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'CABA_M'")
	CABA_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'CABA_G'")
	CABA_G		  = rs("valor")	
	
	Set rs = conn.execute("select * from parametros where campo = 'GBA_C'")
	GBA_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'GBA_M'")
	GBA_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'GBA_G'")
	GBA_G		  = rs("valor")	
	
	Set rs = conn.execute("select * from parametros where campo = 'NORTE_C'")
	NORTE_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'NORTE_M'")
	NORTE_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'NORTE_G'")
	NORTE_G		  = rs("valor")	
	
	Set rs = conn.execute("select * from parametros where campo = 'SUR_C'")
	SUR_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'SUR_M'")
	SUR_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'SUR_G'")
	SUR_G		  = rs("valor")	
	
	Set rs = conn.execute("select * from parametros where campo = 'OESTE_C'")
	OESTE_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'OESTE_M'")
	OESTE_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'OESTE_G'")
	OESTE_G		  = rs("valor")

	Set rs = conn.execute("select * from parametros where campo = 'AVISONUEVO'")
	AVISONUEVO		  = rs("valor")	
	
	
	Set rs = conn.execute("select * from parametros where campo = 'LAPLATA_C'")
	LAPLATA_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'LAPLATA_M'")
	LAPLATA_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'LAPLATA_G'")
	LAPLATA_G		  = rs("valor")
	
	Set rs = conn.execute("select * from parametros where campo = 'GRANLAPLATA_C'")
	GRANLAPLATA_C		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'GRANLAPLATA_M'")
	GRANLAPLATA_M		  = rs("valor")
	Set rs = conn.execute("select * from parametros where campo = 'GRANLAPLATA_G'")
	GRANLAPLATA_G		  = rs("valor")
	
	HORA_CORTE_ASIGNACION = "15:00"
	Set rs = conn.execute("select * from parametros where campo = 'HORA_CORTE_ASIGNACION'")
	if not rs.EOF then
		if trim(rs("valor") & "") <> "" then HORA_CORTE_ASIGNACION = trim(rs("valor"))
	end if
	if instr(HORA_CORTE_ASIGNACION, ":") = 0 then HORA_CORTE_ASIGNACION = HORA_CORTE_ASIGNACION & ":00"
	if len(HORA_CORTE_ASIGNACION) = 4 then HORA_CORTE_ASIGNACION = "0" & HORA_CORTE_ASIGNACION
	
	 
	%>
	
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-12">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjDatos<>"" then%>
				<div class="box-header">
				  <h3 class="box-title"><%=MsjDatos%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='./principal'">continuar</button>
					</div>				  
				</div><!-- /.box-header -->
			<%else%>
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formDatos">
					<input type="hidden" name="QueCarga" value="Datos">
					<!-- Ocultos: solo se edita el horario de corte
					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">CABA Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="CABA_C" id="CABA_C" value="<%=CABA_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">CABA Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="CABA_M" id="CABA_M" value="<%=CABA_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">CABA Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="CABA_G" id="CABA_G" value="<%=CABA_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>

					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">GBA Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="GBA_C" id="GBA_C" value="<%=GBA_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">GBA Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="GBA_M" id="GBA_M" value="<%=GBA_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">GBA Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="GBA_G" id="GBA_G" value="<%=GBA_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>
					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">LAPLATA Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="LAPLATA_C" id="LAPLATA_C" value="<%=LAPLATA_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">LAPLATA Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="LAPLATA_M" id="LAPLATA_M" value="<%=LAPLATA_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">LAPLATA Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="LAPLATA_G" id="LAPLATA_G" value="<%=LAPLATA_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>
					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">GRANLAPLATA Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="GRANLAPLATA_C" id="GRANLAPLATA_C" value="<%=GRANLAPLATA_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">GRANLAPLATA Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="GRANLAPLATA_M" id="GRANLAPLATA_M" value="<%=GRANLAPLATA_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">GRANLAPLATA Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="GRANLAPLATA_G" id="GRANLAPLATA_G" value="<%=GRANLAPLATA_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>
					-->
					<!--
					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">SUR Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="SUR_C" id="SUR_C" value="<%=SUR_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">SUR Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="SUR_M" id="SUR_M" value="<%=SUR_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">SUR Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="SUR_G" id="SUR_G" value="<%=SUR_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>	
					
					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">NORTE Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="NORTE_C" id="NORTE_C" value="<%=NORTE_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">NORTE Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="NORTE_M" id="NORTE_M" value="<%=NORTE_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">NORTE Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="NORTE_G" id="NORTE_G" value="<%=NORTE_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>	
					
					<div class="row">									
						<div class="col-xs-12 col-sm-4">
							<label for="">OESTE Chico:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="OESTE_C" id="OESTE_C" value="<%=OESTE_C%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">OESTE Mediano:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="OESTE_M" id="OESTE_M" value="<%=OESTE_M%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						<div class="col-xs-12 col-sm-4">
							<label for="">OESTE Grande:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="OESTE_G" id="OESTE_G" value="<%=OESTE_G%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>						 
					</div>	
					-->
					
					<div class="row">									
						<!--
						<div class="col-xs-12 col-sm-4">
							<label for="">Aviso nueva solicitud:</label>
							<span class="fa fa-truck"></span>
							<input type="text" class="form-control" name="AVISONUEVO" id="AVISONUEVO" value="<%=AVISONUEVO%>" placeholder="Ingrese el valor" required data-bv-notempty-message="Campo requerido"/>
						</div>
						-->					 
						<div class="col-xs-12 col-sm-4">
							<label for="HORA_CORTE_ASIGNACION">Horario de corte asignaci&oacute;n:</label>
							<span class="fa fa-clock-o"></span>
							<input type="time" class="form-control" name="HORA_CORTE_ASIGNACION" id="HORA_CORTE_ASIGNACION" value="<%=HORA_CORTE_ASIGNACION%>" placeholder="HH:MM" required data-bv-notempty-message="Campo requerido"/>
							<small class="text-muted">Asignaciones despu&eacute;s de esta hora pasan al pr&oacute;ximo d&iacute;a h&aacute;bil.</small>
						</div>
					</div>	
					
					
					
									
					<div class="register-footer">
						<div class="row">
							<div class="wrap-footer-group">
								<div class="footer-group">
									<div class="form-group col-xs-12 register-footer-text">
										 
									</div>
									<!-- Modal -->
									<div class="modal fade" id="myModal2" role="dialog">
										<div class="modal-dialog">
											<!-- Modal content-->
											<div class="modal-content">
												<div class="modal-header">
													 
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