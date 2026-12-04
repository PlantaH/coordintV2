<%	
backURL = Application("Dominio")  & "clienteenvios/"

ID = request("ID")
pN = request("pN") 

backEdit = Application("Dominio")  & "clienteenvios-edita/" & ID & "/" & pN & "/"

session("CLI_SSQL_BACK") ="SI"

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ASIGNAR" then
	 
	
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Cliente_Asignacion"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh			
	Cmd(1) = request("UsuarioAsignado")
	Cmd(2) = request("ID")
	Cmd(3) = 2		
	Cmd(4) = request("PrecioID")
	Cmd(5) = request("DemoraID")	
	Cmd.execute,,adexecutenorecords
					
	response.redirect backURL 
end if

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
		
	
	if request("MODO_ESTADO_CANCELA") = "C" then
		conn.execute("update Solicitudes_Cliente set estadoID=6, estadoPostalID=6, historico=1 where ID=" & request("ID"))
	end if
	'response.write "----------------------------------------------------------------------------------------------->" & request("MODO_ESTADO")
	if request("MODO_ESTADO") = "ET" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Cliente_CambioEstado"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = session("UsuarioID")
		Cmd(2) = request("ID")	
		Cmd(3) = 12					
		Cmd.execute,,adexecutenorecords
		
		'response.write "<br>----------------------------------------------------------------------------------------------->>> " & request("ID")	
	
	end if
	'response.end
	if request("MODO_ESTADO") = "R" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Cliente_CambioEstado"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = session("UsuarioID")
		Cmd(2) = request("ID")	
		Cmd(3) = 3					
		Cmd.execute,,adexecutenorecords
	end if
	 
	if request("MODO_ESTADO") = "E" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Cliente_Modi"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = request("ID")
		Cmd(2) = 3
		Cmd(3) = ""
		Cmd(4) = request("MODO_Entregado")
		Cmd(5) = "1"
		Cmd(6) = ""
		Cmd(7) = ""
		Cmd(8) = ""
		Cmd.execute,,adexecutenorecords
	end if
	
	if request("MODO_ESTADO") = "F" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Cliente_CambioEstado"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = session("UsuarioID")
		Cmd(2) = request("ID")	
		Cmd(3) = 9					
		Cmd.execute,,adexecutenorecords
	end if
	
	response.redirect backURL 
	
	 
end if 
		

if ID<>"" then
	
	sSql = "select *, isnull(usuarioId,0) as asignadoUsuario ,'PGA-M-' + right(convert(varchar(10),100000 + id),5) as codigoID from Solicitudes_cliente where ID = " & ID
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
	sector    = rs("sector") 
	
	usuarioID = rs("asignadoUsuario")
	 
	estadoID = rs("estadoID")
	historico = rs("historico") 
	
	PrecioID= rs("PrecioID")
	demoraID= rs("demoraID")
	codigoID = rs("codigoID")
	
	if  IsNull(PrecioID) then PrecioID = 0
	if  IsNull(demoraID) then demoraID = 0
	
	Otra_Direccion_Entrega = rs("Otra_Direccion_Entrega")	
 	
	
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
       <section class="content-header">
		<h1><img src="https://coordint.hql.com.ar/upload/pga.jpg" width="100px" > Gestion Envios - <%=codigoID%> 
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
							<input type="hidden" name="pN" value="<%=pN%>">
							 
						 
							
							<div class="form-group">
							
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
									  <label>Solicitante</label>
									  <select name="SolicitanteID" id="SolicitanteID" class="form-control" readonly>
										<%set pa=conn.execute("select * from Cliente_Solicitantes where id=" & SolicitanteID)
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(SolicitanteID) then response.write "selected"%>><%=pa("apellido")%>,<%=pa("nombre")%></option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
									<div class="col-xs-12 col-sm-6">
										<label>Otro Solicitante</label>
										<input type="text" class="form-control" name="Otro_Solicitante" id="Otro_Solicitante" value="<%=Otro_Solicitante%>"  readonly />
									</div>
								</div>
								<div class="row">
									<div class="col-xs-12 col-sm-6">
									  <label>Direccion Solicitante</label>
									  <select name="Direccion_SolicitanteID" id="Direccion_SolicitanteID" class="form-control" readonly>
										<%set pa=conn.execute("select * from Cliente_Direcciones where ID=" & Direccion_SolicitanteID)
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(Direccion_SolicitanteID) then response.write "selected"%>><%=pa("nombre")%> - <%=pa("direccion")%> (Piso:<%=pa("piso")%> Depto:<%=pa("departamento")%>)</option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
								 										 
									<div class="col-xs-12 col-sm-6">
										<label>Otra Direccion Solicitante</label>
										<input type="text" class="form-control" name="Otro_Solicitante_Direcc_Solicitante" id="Otro_Solicitante_Direcc_Solicitante" value="<%=Otro_Solicitante_Direcc_Solicitante%>"  readonly />
									</div>
									
								</div>
							
								<div class="row">	
									<div class="col-xs-12 col-sm-2">
									  <label>Nivel Urgencia</label>
									  <select name="Nivel_Urgencia" id="Nivel_Urgencia" class="form-control" readonly>
										<option value="<%=Nivel_Urgencia%>"><%=Nivel_Urgencia%></option>
										 
										</select>
									</div>
									<div class="col-xs-12 col-sm-4">
									  <label>Direccion Retiro</label>
									  <select name="Direccion_RetiroID" id="Direccion_RetiroID" class="form-control" readonly>
										<%set pa=conn.execute("select * from Cliente_Direcciones where ID=" & Direccion_RetiroID)
										while not pa.eof
											if pa("ID")=cint(Direccion_RetiroID) then estaDireccionRetiro = pa("nombre") & " - " & pa("direccion") & "(Piso:" & pa("piso") & " Depto:" & pa("departamento") & ")"%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(Direccion_RetiroID) then response.write "selected"%>><%=pa("nombre")%> - <%=pa("direccion")%> (Piso:<%=pa("piso")%> Depto:<%=pa("departamento")%>)</option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
								 										 
									<div class="col-xs-12 col-sm-6">
										<label>Otra Direccion Retiro</label>
										<%if Otra_Direccion_Retiro<>"" then estaDireccionRetiro =Otra_Direccion_Retiro %>
										<input type="text" class="form-control" name="Otra_Direccion_Retiro" id="Otra_Direccion_Retiro" maxlength="100"     value="<%=Otra_Direccion_Retiro%>" readonly  />
									</div>
									
								</div>
								
								<div class="row">										 
									<div class="col-xs-12 col-sm-6">
									  <label>Cuenta Contable</label>
									  <input type="text" class="form-control" name="Sector" id="Sector" maxlength="50"     value="<%=sector%>"  readonly />
									 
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
										<input type="text" class="form-control" name="Otra_Direccion_Entrega" id="Otra_Direccion_Entrega" maxlength="100"  readonly    value="<%=Otra_Direccion_Entrega%>"   />
									</div>
									
									<div class="col-xs-6 col-sm-2">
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
									
									<div class="col-xs-6 col-sm-2">
										<label>Telefono Receptor</label>
										<input type="text" class="form-control" name="Telefono_Receptor" id="Telefono_Receptor" maxlength="20"     value="<%=Telefono_Receptor%>"  readonly />
									</div>
									
								</div>
								
								<div class="row">	
									<div class="col-xs-12 col-sm-2">
									  <label>Acuse Recepcion</label>
									  <select name="Acuse_Recepcion" id="Acuse_Recepcion" class="form-control" readonly>
										<option value="<%=Acuse_Recepcion%>"><%=Acuse_Recepcion%></option>
										</select>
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
								<%if session("Cliente_Master") then%>
								<button type="submit" class="btn btn-danger"  onclick="return CancelarServicio()">Cancelar Servicio</button>
								<input type="hidden" name="MODO_ESTADO_CANCELA" id="MODO_ESTADO_CANCELA" value="">
								<%end if%>
								 
								 
								<%if session("Cliente_Master") and  estadoID="2"    then
									set pa=conn.execute("select  us.telefono  from usuarios us where us.usuarioID=" & usuarioID & " and  us.telefono<>'' ")
									if not pa.eof then 
										tele = pa("telefono")
										mwa = "*Tenes un envio para retirar en " & estaDireccionRetiro & " El " & Fecha_Retiro & " a las " & Horario_Retiro &  " Entra para indicar que estas en camino https://nhz.com.ar/si/ *" %>		
										<i class="fa fa-whatsapp" style="color:green"></i>
										<a class="text-decoration-none" href="https://wa.me/<%=tele%>?text=<%=mwa%>" style="color:green" target="_blank">Enviar Whatsapp</a>
									<%end if
								end if%>
								
								
								<%if estadoID="2" then%>
								<button type="submit" class="btn btn-info"  onclick="return CambiarEstado('')">En Tramite</button>
								<input type="hidden" name="MODO_ESTADO" value="ET">
								<%end if%>
								
								<%if estadoID="12" then%>
								<button type="submit" class="btn btn-info"  onclick="return CambiarEstado('')">Retirado</button>
								<input type="hidden" name="MODO_ESTADO" value="R">
								<%end if%>
								
								<%if estadoID="3" then%>
								<button type="submit" class="btn btn-success"  onclick="return CambiarEstado('4')">Entregado</button>
								<button type="submit" class="btn btn-danger"  onclick="return CambiarEstado('5')">No Entregado</button>
								<input type="hidden" name="MODO_ESTADO" value="E">
								<input type="hidden" name="MODO_Entregado" id="MODO_Entregado" value="">
								<%end if%>
								
								<%if (estadoID="4" or  estadoID="5"  or  estadoID="6") and historico=0 then%>
								<button type="submit" class="btn btn-info"  onclick="return CambiarEstado('')">Finalizado</button>
								<input type="hidden" name="MODO_ESTADO" value="F">
								<%end if%>
								
								<%if session("Cliente_Master")   then%>								
									<button type="button" class="btn btn-info" onclick="window.location = '<%=backEdit%>'">EDITAR</button>
								<%end if%>
								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
							
							
						  </form>
						  
						  <%if session("Cliente_Master")   then%>
						  <div class="row">
								<div class="col-md-12">
								
									<div class="box-body body-form">
									  <form role="form"  method="post" id="formABM" > 
										<input type="hidden" name="boton" value="ASIGNAR"> 
										<input type="hidden" name="ID" value="<%=ID%>"> 
										<div class="form-group">
											
											<div class="row">									
												 
												
												<div class="col-xs-12 col-sm-4">
													<label>Usuario</label>
													<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required data-bv-notempty-message="El campo es requerido">
														<option value="">Seleccione Mensajero</option>
														<%														 
														set pa=conn.execute("select us.usuarioID,us.apellido,us.nombre  from usuarios us where us.estado=1 and us.master=0  and us.operaCliente=1 order  by us.apellido,us.nombre ")
														while not pa.eof%>
															<option  style="font-size:18px" value="<%=pa("usuarioID")%>" <%if cint(usuarioID)=cint(pa("usuarioID")) then%> selected <%end if%>><%=pa("apellido")%>&nbsp;<%=pa("Nombre")%></option>
														<%pa.movenext
														wend%>
													</select>
												</div>
												
												<div class="col-xs-12 col-sm-4">
													<label>Precio</label>
													<select name="PrecioID" id="PrecioID" class="form-control"  >
														<option value="0"></option>
														<%														 
														set pa=conn.execute("select * from Cliente_precios ")
														while not pa.eof%>
															<option  style="font-size:18px" value="<%=pa("ID")%>" <%if cstr(PrecioID)=cstr(pa("ID")) then%> selected <%end if%>><%=pa("NombrePrecio")%></option>
														<%pa.movenext
														wend%>
													</select>
												</div>			
												 
												<div class="col-xs-12 col-sm-4">
													<label>Demora</label>
													<select name="DemoraID" id="DemoraID" class="form-control"  >
														<option value="0"></option>
														<%														 
														set pa=conn.execute("select * from Cliente_demoras")
														while not pa.eof%>
															<option  style="font-size:18px" value="<%=pa("ID")%>" <%if cstr(DemoraID)=cstr(pa("ID")) then%> selected <%end if%>><%=pa("demora")%></option>
														<%pa.movenext
														wend%>
													</select>
												</div>	
												
												<div class="box-footer">
													 <button type="submit" class="btn btn-primary">Asignar</button>
													 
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

	 