<%	
backURL = Application("Dominio")  & "envioscliente/" & session("TEC_Modo") & "/"
ID = request("ID")
pN = request("pN") 

session("CLI_SSQL_BACK") ="SI"

 

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
		
	NoEntregaMotivo = request("NoEntregaMotivo")
	NoEntregaComentarios = request("NoEntregaComentarios")
	
	EntregaRecepcion  = request("EntregaRecepcion")
	EntregaComentarios = request("EntregaComentarios")
	'***************************************************************************************************
	
	estadoID    = request("estadoID")
	
	Motivo = ""
	if request("Motivo")<>"" then Motivo = request("Motivo")
				
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Cliente_Modi"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh				
	Cmd(1) = ID
	Cmd(2) = estadoID
	Cmd(3) = Motivo
	Cmd(4) = request("Nuevo_EstadoID")
	Cmd(5) = NoEntregaMotivo
	Cmd(6) = NoEntregaComentarios
	Cmd(7) = EntregaRecepcion
	Cmd(8) = EntregaComentarios
	Cmd.execute,,adexecutenorecords
	 
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
	sSql = "select *, isnull(usuarioId,0) as asignadoUsuario from Solicitudes_cliente where ID = " & ID
	set rs=conn.execute(sSql)
		
	ID		= rs("ID")	
	SolicitanteID = rs("SolicitanteID")
	Otro_Solicitante = rs("Otro_Solicitante")
	Direccion_SolicitanteID = rs("Direccion_SolicitanteID")
	Otro_Solicitante_Direcc_Solicitante = rs("Otro_Solicitante_Direcc_Solicitante")
	Nivel_Urgencia = rs("Nivel_Urgencia") 
	Direccion_RetiroID = rs("Direccion_RetiroID")
	Otra_Direccion_Retiro = rs("Otra_Direccion_Retiro") 
	
	Fecha_Retiro  = rs("Fecha_Retiro") 
	Horario_Retiro  = rs("Horario_Retiro") 
	Direccion_Intermedia1  = rs("Direccion_Intermedia1") 
	Direccion_Entrega  = rs("Direccion_Entrega")  
	Horario_Entrega  = rs("Horario_Entrega")  
	Direccion_Retorno  = rs("Direccion_Retorno") 
	Nombre_Receptor  = rs("Nombre_Receptor") 
	Telefono_Receptor  = rs("Telefono_Receptor") 
	Acuse_Recepcion  = rs("Acuse_Recepcion") 
	Debe_retornar_con  = rs("Debe_retornar_con") 
	Aclaraciones  = rs("Aclaraciones")  
	CentroCostos    = rs("CentroCostos") 
	
	usuarioID = rs("asignadoUsuario")
	 
	estadoID = rs("estadoID")
	
	sector = rs("sector")	
	Otra_Direccion_Entrega = rs("Otra_Direccion_Entrega")	
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
       <section class="content-header">
		<h1><img src="https://coordint.hql.com.ar/upload/pga.jpg" width="100px" > Envios   
		  <!--<small>advanced tables</small>--> 
		</h1>	
		<!-- #include file="Botones.asp" -->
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
							<input type="hidden" name="EstadoID" value="<%=rs("estadoID")%>">
							<input type="hidden" id="Nuevo_EstadoID" name="Nuevo_EstadoID" value="">
							
							<input type="hidden" id="NoEntregaMotivo" name="NoEntregaMotivo" value="">
							<input type="hidden" id="NoEntregaComentarios" name="NoEntregaComentarios" value="">
							
							<input type="hidden" id="EntregaRecepcion" name="EntregaRecepcion" value="">
							<input type="hidden" id="EntregaComentarios" name="EntregaComentarios" value="">
							
						 
							
							<div class="form-group">
							
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
									  <label>Solicitante</label>
									  
										<%set pa=conn.execute("select * from Cliente_Solicitantes where id=" & SolicitanteID)
										if not pa.eof then
											SolicitanteID = pa("apellido") & "," & pa("nombre")
										end if
										set pa=nothing%>
										 
										<input type="text" class="form-control" name="SolicitanteID" id="SolicitanteID" value="<%=SolicitanteID%>"  readonly />
									</div>
									<div class="col-xs-12 col-sm-6">
										<label>Otro Solicitante</label>
										<input type="text" class="form-control" name="Otro_Solicitante" id="Otro_Solicitante" value="<%=Otro_Solicitante%>"  readonly />
									</div>
								</div>
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
									  <label>Direccion Solicitante</label>									  
										<%set pa=conn.execute("select * from Cliente_Direcciones where ID=" & Direccion_SolicitanteID)
										if not pa.eof then
											Direccion_SolicitanteID = pa("nombre") & "-" & pa("direccion") & "&nbsp; (Piso:" & pa("piso") & "&nbsp;Depto:" & pa("departamento") & ")"
										end if
										set pa=nothing%>
										<input type="text" class="form-control" name="Direccion_SolicitanteID" id="Direccion_SolicitanteID" value="<%=Direccion_SolicitanteID%>"  readonly />
									</div>
								 										 
									<div class="col-xs-12 col-sm-6">
										<label>Otra Direccion Solicitante</label>
										<input type="text" class="form-control" name="Otro_Solicitante_Direcc_Solicitante" id="Otro_Solicitante_Direcc_Solicitante" value="<%=Otro_Solicitante_Direcc_Solicitante%>"  readonly />
									</div>
									
								</div>
							
								<div class="row">	
									<div class="col-xs-12 col-sm-2">
									  <label>Nivel Urgencia</label>
									  <input type="text" class="form-control" name="Nivel_Urgencia" id="Nivel_Urgencia" value="<%=Nivel_Urgencia%>"  readonly />									   
									</div>
									<div class="col-xs-12 col-sm-5">
									  <label>Direccion Retiro</label>
									  <%set pa=conn.execute("select * from Cliente_Direcciones where ID=" & Direccion_RetiroID)
										if not pa.eof then
											Direccion_RetiroID = pa("nombre") & "-" & pa("direccion")
										end if
										set pa=nothing%>
										<input type="text" class="form-control" name="Direccion_RetiroID" id="Direccion_RetiroID" value="<%=Direccion_RetiroID%>"  readonly />
									</div>
								 										 
									<div class="col-xs-12 col-sm-5">
										<label>Otra Direccion Retiro</label>
										<input type="text" class="form-control" name="Otra_Direccion_Retiro" id="Otra_Direccion_Retiro" maxlength="100"     value="<%=Otra_Direccion_Retiro%>" readonly  />
									</div>
									
								</div>
								
								<div class="row">
									<div class="col-xs-12 col-sm-6">
									  <label>Sector</label>
									  <input type="text" class="form-control" name="Sector" id="Sector" value="<%=Sector%>"  readonly />
									  
									</div>
									
									<div class="col-xs-6 col-sm-4">
										<label>Fecha Retiro</label>
										<input type="text" class="form-control" name="Fecha_Retiro" id="Fecha_Retiro" tabindex="1" value="<%=Fecha_Retiro%>" readonly />										
									</div>
									<div class="col-xs-6 col-sm-2">
										<label>Horario Retiro</label>
										<input type="text" class="form-control" name="Horario_Retiro" id="Horario_Retiro" maxlength="20"     value="<%=Horario_Retiro%>" readonly   />
									</div>
									
								</div>
								
								<div class="row">										 
									<div class="col-xs-12 col-sm-2">
										<label>Direccion Intermedia1</label>
										<input type="text" class="form-control" name="Direccion_Intermedia1" id="Direccion_Intermedia1" maxlength="100"     value="<%=Direccion_Intermedia1%>" readonly />
									</div>
									
								 										 
									<div class="col-xs-12 col-sm-4">
										<label>Direccion Entrega</label>
										<%set pa=conn.execute("select * from Cliente_Direcciones where ID=" & Direccion_Entrega)
										while not pa.eof%>
											<input type="text" class="form-control" name="Direccion_Entrega" id="Direccion_Entrega" maxlength="100" required    value="<%=pa("nombre")%> - <%=pa("direccion")%> (Piso:<%=pa("piso")%> Depto:<%=pa("departamento")%>)" readonly  />
											
										<%pa.movenext
										wend
										set pa=nothing%>
									</div>
									
									<div class="col-xs-12 col-sm-4">
										<label>Otra Direccion Entrega</label>
										<input type="text" class="form-control" name="Otra_Direccion_Entrega" id="Otra_Direccion_Entrega" maxlength="100"     value="<%=Otra_Direccion_Entrega%>" readonly  />
									</div>
									
									<div class="col-xs-12 col-sm-2">
										<label>Horario Entrega</label>
										<input type="text" class="form-control" name="Horario_Entrega" id="Horario_Entrega" maxlength="20"     value="<%=Horario_Entrega%>" readonly  />
									</div>
									
								</div>
								
								<div class="row">										 
									<div class="col-xs-12 col-sm-5">
										<label>Direccion Retorno</label>
										<input type="text" class="form-control" name="Direccion_Retorno" id="Direccion_Retorno" maxlength="100"     value="<%=Direccion_Retorno%>" readonly   />
									</div>
									
								 										 
									<div class="col-xs-12 col-sm-5">
										<label>Nombre Receptor</label>
										<input type="text" class="form-control" name="Nombre_Receptor" id="Nombre_Receptor" maxlength="50"     value="<%=Nombre_Receptor%>" readonly  />
									</div>
									
									<div class="col-xs-12 col-sm-2">
										<label>Telefono Receptor</label>
										<input type="text" class="form-control" name="Telefono_Receptor" id="Telefono_Receptor" maxlength="20"     value="<%=Telefono_Receptor%>"  readonly />
									</div>
									
								</div>
								
								<div class="row">	
									<div class="col-xs-12 col-sm-2">
									  <label>Acuse Recepcion</label>
									  <input type="text" class="form-control" name="Acuse_Recepcion" id="Acuse_Recepcion" value="<%=Acuse_Recepcion%>"  readonly />
									  
									</div>							 
									<div class="col-xs-12 col-sm-4">
										<label>Debe retornar con</label>
										<input type="text" class="form-control" name="Debe_retornar_con" id="Debe_retornar_con" maxlength="100"     value="<%=Debe_retornar_con%>"  readonly />
									</div>
									<div class="col-xs-12 col-sm-4">
										<label>Aclaraciones</label>
										<input type="text" class="form-control" name="Aclaraciones" id="Aclaraciones" maxlength="100"     value="<%=Aclaraciones%>" readonly  />
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>Centro Costos</label>
										<input type="text" class="form-control" name="CentroCostos" id="CentroCostos" maxlength="50"     value="<%=CentroCostos%>" readonly  />
									</div>
									
								</div>
								 
							</div>
							
							
				  
							<div class="box-footer"> 								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
							
							
						  </form>
						  
						  <%if   (estadoID=3) then%>
						  <div class="row">
								<div class="col-md-12">
								
									<div class="box-body body-form">
									  <form role="form"  method="post" id="formABM" > 
										<input type="hidden" name="boton" value="ASIGNAR"> 
										<input type="hidden" name="ID" value="<%=ID%>"> 
										<div class="form-group">
											
											<div class="row">									
												 
												
												<div class="col-xs-12 col-sm-12">
													<button type="button" class="btn btn-danger"  data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i>NO Entregado</button>
													&nbsp;&nbsp;&nbsp;&nbsp;	
													<button type="button" class="btn btn-info"  data-toggle="modal" data-target="#modal-info"><i class="fa fa-check-square-o"></i>Entregado</button>
												</div>
												 
												   
											</div>
										</div>
									   </form>
									</div>
													
								</div>
							</div>
							<%end if%>
						  </div><!-- /.box -->
						</div><!-- /.box-body -->		
					<%end if%>
					
					
					
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			<!--</section>--><!-- /.content -->
		 
		 
      </div><!-- /.content-wrapper -->

	 
<div class="modal modal-info fade" id="modal-info">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal" aria-label="Close">
				<span aria-hidden="true">&times;</span></button>
				<h4 class="modal-title">ENTREGADO</h4>
				</div>
				<div class="modal-body">
				 
					Recibio:
					<select name="motivoSI" id="motivoSI" style="background-color:blue">
						 
							<option value="RECEPTOR DEFINIDO">RECEPTOR DEFINIDO</option> 
							<option value="">Seleccione</option>
							<option value="TITULAR">TITULAR</option>
							<option value="SECRETARIA">SECRETARIA</option>
							<option value="COMPANERO TRABAJO">COMPANERO TRABAJO</option>
							<option value="PERSONAL DOMESTICO">PERSONAL DOMESTICO</option>
							<option value="PARIENTE">PARIENTE</option>
							<option value="GUARDIA DE SEGURIDAD">GUARDIA DE SEGURIDAD</option>
							<option value="PORTERO">PORTERO</option>
							<option value="OTRO">OTRO</option>
							<option value="RECEPTOR DEFINIDO">RECEPTOR DEFINIDO</option> 
						 
					</select>
					<br><br>
					Comentarios:
					<input type="text" id="comentariosSI" name="comentariosSI" maxlength="100" style="background-color:blue"/>
				
				
				
				</div>
				<div class="modal-footer">
				<button type="button" class="btn btn-outline pull-left" data-dismiss="modal">Cerrar</button>
				<button type="button" class="btn btn-outline" onclick="return Finalizar(4)">Grabar</button>
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal modal-danger fade" id="modal-danger">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">&times;</span></button>
					<h4 class="modal-title">NO ENTREGADO</h4>
					</div>
					<div class="modal-body">
						<%
						set rM = conn.execute("select * from Pedido_Estados_NoEntrega ")
						if not session("Cliente_Master") then set rM = conn.execute("select * from Pedido_Estados_NoEntrega where ID<>2") 
						%>
						Motivo:
						<select name="motivoNO" id="motivoNO" style="background-color:red">
							<option value="">Seleccione</option>
							<%while not rM.eof%>
								<option value="<%=rM("ID")%>"><%=rM("Motivo")%></option>
								<%rM.movenext
							wend%>
							 
						</select>
						<%set rM = nothing%>
						<br><br>
						Comentarios:
						<input type="text" id="comentariosNO" name="comentariosNO" maxlength="100" style="background-color:red"/>
						
					</div>
					<div class="modal-footer">
					<button type="button" class="btn btn-outline pull-left" data-dismiss="modal">Cerrar</button>
					<button type="button" class="btn btn-outline" onclick="return Finalizar(5)">Grabar</button>
					
					
					
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal modal-warning fade" id="modal-admision">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">&times;</span></button>
					<h4 class="modal-title">ENVIAR A ADMINSION?</h4>
					</div>
					 
					<div class="modal-footer">
					<button type="button" class="btn btn-outline pull-left" data-dismiss="modal">Cerrar</button>
					<button type="button" class="btn btn-outline" onclick="return Finalizar(1)">Grabar</button>
					
					
					
				</div>
			</div>
		</div>
	</div>