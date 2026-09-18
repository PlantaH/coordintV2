<%	
backURL = Application("Dominio")  & "clientegestion/"
ID = request("ID")
pN = request("pN") 

session("CLI_SSQL_BACK") ="SI"

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
		
	
	if request("es_cancelar") = "SI" then
		conn.execute("update Solicitudes_Cliente set estadoID=6, estadoPostalID=6, historico=1 where ID=" & request("ID"))
		response.redirect backURL 
	end if
	
	'***************************************************************************************************
	if request("ID") = "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Solicitudes_Cliente_Alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		 
		Cmd(1) = 1011		 
		Cmd(2) = request("SolicitanteID")
		Cmd(3) = request("Direccion_SolicitanteID")
		Cmd(4) = request("Otro_Solicitante_Direcc_Solicitante")
		Cmd(5) = request("Nivel_Urgencia")		
		Cmd(6) = request("Direccion_RetiroID")
		Cmd(7) = request("Otra_Direccion_Retiro")
		Cmd(8) = request("Fecha_Retiro")
		Cmd(9) = request("Horario_Retiro") 
		Cmd(10)= request("Direccion_Intermedia1") 
		Cmd(11)= request("Direccion_Entrega")
		Cmd(12)= request("Horario_Entrega")
		Cmd(13)= request("Direccion_Retorno")
		Cmd(14)= request("Nombre_Receptor") 
		Cmd(15)= request("Telefono_Receptor") 
		Cmd(16)= request("Acuse_Recepcion")
		Cmd(17)= request("Debe_retornar_con")
		Cmd(18)= request("Aclaraciones")
		Cmd(19)= request("CentroCostos") 
		Cmd(20)= request("Sector") 		
		Cmd(21)= session("usuarioID") 				
		Cmd(22)= request("Otro_Solicitante") 
		Cmd(23)= request("Otra_Direccion_Entrega")		
		Cmd.execute,,adexecutenorecords	
		 
	else
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Solicitudes_Cliente_Modi"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		 
		Cmd(1) = request("ID")		 
		Cmd(2) = request("SolicitanteID")
		Cmd(3) = request("Direccion_SolicitanteID")
		Cmd(4) = request("Otro_Solicitante_Direcc_Solicitante")
		Cmd(5) = request("Nivel_Urgencia")		
		Cmd(6) = request("Direccion_RetiroID")
		Cmd(7) = request("Otra_Direccion_Retiro")
		Cmd(8) = request("Fecha_Retiro")
		Cmd(9) = request("Horario_Retiro") 
		Cmd(10)= request("Direccion_Intermedia1") 
		Cmd(11)= request("Direccion_Entrega")
		Cmd(12)= request("Horario_Entrega")
		Cmd(13)= request("Direccion_Retorno")
		Cmd(14)= request("Nombre_Receptor") 
		Cmd(15)= request("Telefono_Receptor") 
		Cmd(16)= request("Acuse_Recepcion")
		Cmd(17)= request("Debe_retornar_con")
		Cmd(18)= request("Aclaraciones")
		Cmd(19)= request("CentroCostos") 
		Cmd(20)= request("Sector") 		
		Cmd(21)= request("Otro_Solicitante")  
		Cmd(22)= request("Otra_Direccion_Entrega")
															
		Cmd.execute,,adexecutenorecords		
	end if
		
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

estadoId = 0
if ID<>"" then
	
	sSql = "select *, isnull(usuarioId,0) as asignadoUsuario from Solicitudes_Cliente where ID = " & ID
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
	
	PrecioID= rs("PrecioID")
	demoraID= rs("demoraID")
	
	if  IsNull(PrecioID) then PrecioID = 0
	if  IsNull(demoraID) then demoraID = 0  
	
	sector= rs("sector")
	Otra_Direccion_Entrega = rs("Otra_Direccion_Entrega")
else	
	Latitud = "-34.6098164"
	Longitud = "-58.3947948"
end if

proxi = ""
set rProx = conn.execute("select top 1 'PGA-M-' + right(convert(varchar(10),100000 + id+1),5) as codigoID from Solicitudes_cliente  order by id desc")
if not rProx.eof then 
	proxi = "<strong>" & rProx("codigoID") & "</strong>"
else
	proxi = "<strong>PGA-M-00001</strong>"
end if
set rProx = nothing
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Carga NewPga - <%=proxi%>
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
							<input type="hidden" name="es_cancelar" id="es_cancelar" value=""> 
						 
							
							<div class="form-group">
							
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
									  <label>Solicitante</label>
									  <select name="SolicitanteID" id="SolicitanteID" class="form-control" required>
										<option value="">Seleccione</option>
										<%set pa=conn.execute("select * from CLiente_Solicitantes where habilitado=1 order  by apellido,nombre")
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(SolicitanteID) then response.write "selected"%>><%=pa("apellido")%>,<%=pa("nombre")%></option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
									<div class="col-xs-12 col-sm-6">
										<label>Otro Solicitante</label>
										<input type="text" class="form-control" name="Otro_Solicitante" id="Otro_Solicitante" maxlength="100" placeholder="ingrese el solicitante ..."   value="<%=Otro_Solicitante%>"   />
									</div>
								</div>
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
									  <label>Direccion Solicitante</label>
									  <select name="Direccion_SolicitanteID" id="Direccion_SolicitanteID" class="form-control" required>
										<option value="">Seleccione</option>
										<%set pa=conn.execute("select * from cliente_Direcciones where habilitado=1 order  by nombre")
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(Direccion_SolicitanteID) then response.write "selected"%>><%=pa("nombre")%> - <%=pa("direccion")%> (Piso:<%=pa("piso")%> Depto:<%=pa("departamento")%>)</option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
								 										 
									<div class="col-xs-12 col-sm-6">
										<label>Otra Direccion Solicitante</label>
										<input type="text" class="form-control" name="Otro_Solicitante_Direcc_Solicitante" id="Otro_Solicitante_Direcc_Solicitante" maxlength="100" placeholder="ingrese la direccion ..."   value="<%=Otro_Solicitante_Direcc_Solicitante%>"   />
									</div>
									
								</div>
							
								<div class="row">	
									<div class="col-xs-12 col-sm-2">
									  <label>Nivel Urgencia</label>
									  <select name="Nivel_Urgencia" id="Nivel_Urgencia" class="form-control" required>
										<option value="<%=Nivel_Urgencia%>"><%=Nivel_Urgencia%></option>
										<option value="NORMAL">NORMAL</option>
										<option value="URGENTE">URGENTE</option>
										<option value="IMPORTANTE">IMPORTANTE</option>										
										<option value="DIFERIDO">DIFERIDO</option>
										</select>
									</div>
									<div class="col-xs-12 col-sm-4">
									  <label>Direccion Retiro</label>
									  <select name="Direccion_RetiroID" id="Direccion_RetiroID" class="form-control" required>
										<option value="">Seleccione</option>
										<%set pa=conn.execute("select * from cliente_Direcciones where habilitado=1 order  by nombre")
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(Direccion_RetiroID) then response.write "selected"%>><%=pa("nombre")%> - <%=pa("direccion")%> (Piso:<%=pa("piso")%> Depto:<%=pa("departamento")%>)</option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select>
									</div>
								 										 
									<div class="col-xs-12 col-sm-6">
										<label>Otra Direccion Retiro</label>
										<input type="text" class="form-control" name="Otra_Direccion_Retiro" id="Otra_Direccion_Retiro" maxlength="100"     value="<%=Otra_Direccion_Retiro%>"   />
									</div>
									
								</div>
								
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
									  <label>Cuenta Contable</label>
									  <input type="text" class="form-control" name="Sector" id="Sector" maxlength="50"     value="<%=sector%>"   />
									   
									</div>
									
									<div class="col-xs-6 col-sm-4">
										<label>Fecha Retiro</label>
										<input type="date" class="form-control" name="Fecha_Retiro" id="Fecha_Retiro" tabindex="1" value="<%=Fecha_Retiro%>" required />										
									</div>
									<div class="col-xs-6 col-sm-2">
										<label>Horario Retiro</label>
										<input type="text" class="form-control" name="Horario_Retiro" id="Horario_Retiro" maxlength="20"     value="<%=Horario_Retiro%>"   />
									</div>
									
								</div>
								
								<div class="row">										 
									<div class="col-xs-12 col-sm-2">
										<label>Direccion Intermedia1</label>
										<input type="text" class="form-control" name="Direccion_Intermedia1" id="Direccion_Intermedia1" maxlength="100"     value="<%=Direccion_Intermedia1%>"   />
									</div>
									
								 										 
									<div class="col-xs-12 col-sm-4">
										<label>Direccion Entrega</label>
										<select name="Direccion_Entrega" id="Direccion_Entrega" class="form-control" required>
										<option value="">Seleccione</option>
										<%set pa=conn.execute("select * from Cliente_Direcciones where habilitado=1 order  by nombre")
										while not pa.eof%>
											<option value="<%=pa("ID")%>" <%if pa("ID")=cint(Direccion_Entrega) then response.write "selected"%>><%=pa("nombre")%> - <%=pa("direccion")%> (Piso:<%=pa("piso")%> Depto:<%=pa("departamento")%>)</option>
										<%pa.movenext
										wend
										set pa=nothing%>
										</select> 
									</div>
									
									<div class="col-xs-12 col-sm-4">
										<label>Otra Direccion Entrega</label>
										<input type="text" class="form-control" name="Otra_Direccion_Entrega" id="Otra_Direccion_Entrega" maxlength="100"     value="<%=Otra_Direccion_Entrega%>"   />
									</div>
									
									<div class="col-xs-6 col-sm-2">
										<label>Horario Entrega</label>
										<input type="text" class="form-control" name="Horario_Entrega" id="Horario_Entrega" maxlength="20"     value="<%=Horario_Entrega%>"   />
									</div>
									
								</div>
								
								<div class="row">										 
									<div class="col-xs-12 col-sm-5">
										<label>Direccion Retorno</label>
										<input type="text" class="form-control" name="Direccion_Retorno" id="Direccion_Retorno" maxlength="100"     value="<%=Direccion_Retorno%>"   />
									</div>
									
								 										 
									<div class="col-xs-12 col-sm-5">
										<label>Nombre Receptor</label>
										<input type="text" class="form-control" name="Nombre_Receptor" id="Nombre_Receptor" maxlength="50"     value="<%=Nombre_Receptor%>"   />
									</div>
									
									<div class="col-xs-6 col-sm-2">
										<label>Telefono Receptor</label>
										<input type="text" class="form-control" name="Telefono_Receptor" id="Telefono_Receptor" maxlength="20"     value="<%=Telefono_Receptor%>"   />
									</div>
									
								</div>
								
								<div class="row">	
									<div class="col-xs-12 col-sm-2">
									  <label>Acuse Recepcion</label>
									  <select name="Acuse_Recepcion" id="Acuse_Recepcion" class="form-control" required>
										<option value="<%=Acuse_Recepcion%>"><%=Acuse_Recepcion%></option>
										<option value="NO">NO</option>
										<option value="SI">SI</option>
										</select>
									</div>							 
									<div class="col-xs-12 col-sm-4">
										<label>Debe retornar con</label>
										<input type="text" class="form-control" name="Debe_retornar_con" id="Debe_retornar_con" maxlength="100"     value="<%=Debe_retornar_con%>"   />
									</div>
									<div class="col-xs-12 col-sm-4">
										<label>Aclaraciones</label>
										<input type="text" class="form-control" name="Aclaraciones" id="Aclaraciones" maxlength="8000"     value="<%=Aclaraciones%>"   />
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>Centro Costos</label>
										<input type="text" class="form-control" name="CentroCostos" id="CentroCostos" maxlength="50"     value="<%=CentroCostos%>"   />
									</div>
									
								</div>
								 
							</div>
							<div class="box-footer">
								<%if estadoID=1 then%>
									<button type="submit" class="btn btn-danger" onclick="return CancelarEnvio()">Cancelar Envio</button>
								<%end if%>
								
								<%if estadoID=0 or estadoID=1 then%>
									<button type="submit" class="btn btn-primary">Guardar</button>
								<%end if%>
								
								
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