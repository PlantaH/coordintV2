<%	
backURL = Application("Dominio")  & "enviosgeneral/"
ID = request("ID")
pN = request("pN") 

if session("VEN_Modo") = "100" then backURL = Application("Dominio")  & "enviosnaranja/100/"
if session("VEN_Modo") = "200" then backURL = Application("Dominio")  & "enviosnaranja/200/"

session("VentaID_Work") = ID



if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
	ID		  = request("ID")

	if request("Nuevo_EstadoID") = "-1" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_EnvioClasificacion"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		 
		Cmd.execute,,adexecutenorecords
		
		set rE = conn.execute("select codSeg_Empresar ,STUFF(CONVERT(VARCHAR(50),getdate(), 127) ,20,4,'') as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
		if not rE.eof then
			'apiRes = Servicio_PrimeraVisita(rE("codSeg_Empresar"),rE("FechaAPI"))
			apiRes = apiRes & "-PRI"
		end if
		set rE = nothing
		
		response.redirect backURL & "?" & apiRes
		response.end
	end if
	 
	
	if request("Nuevo_EstadoID") = "1" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_EnvioAdmision"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		 
		Cmd.execute,,adexecutenorecords
	else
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
		Cmd.CommandText = "Solicitudes_Modi"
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
		 
			
		'***************************************************************************************************
		if request("Nuevo_EstadoID") = 3 then 'en transito
			set rE = conn.execute("select codSeg_Empresar ,STUFF(CONVERT(VARCHAR(50),FechaRetiro, 127) ,20,4,'') as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
			if not rE.eof then
				'apiRes = Servicio_Retiro(rE("codSeg_Empresar"),rE("FechaAPI"))
				apiRes = apiRes & "-RE"
			end if
			set rE = nothing
		end if
		if request("Nuevo_EstadoID") = 4 then 'entregado
			set rE = conn.execute("select codSeg_Empresar,isnull(EntregaRecepcion,'') + ' ' + isnull(EntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
			if not rE.eof then
				'apiRes = Servicio_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"))
				apiRes = apiRes & "-OK"
			end if
			set rE = nothing
		end if
		if request("Nuevo_EstadoID") = 5 then 'no entregado
			set rE = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI,NoEntregaMotivo from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
			if not rE.eof then
			
			
				'Set Cmd = Server.CreateObject("ADODB.Command")
				'Cmd.Activeconnection = conn
				'Cmd.CommandText = "Solicitudes_Observadas_Alta"
				'Cmd.CommandType = 4										
				'Cmd.parameters.refresh				
				'Cmd(1) = ID
				'Cmd(2) = session("usuarioID") 
				'Cmd(3) = Motivo				 
				'Cmd(4) = NoEntregaMotivo
				'Cmd(5) = NoEntregaComentarios
				'Cmd(6) = EntregaRecepcion
				'Cmd(7) = EntregaComentarios
				'Cmd.execute,,adexecutenorecords
		
				'apiRes = Servicio_NO_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"),rE("NoEntregaMotivo")) 
				apiRes = apiRes & "-NO"
			end if
			set rE = nothing
		end if
		'***************************************************************************************************
		
	end if
	  
	
	response.redirect backURL & "?" & apiRes
end if 
		

if ID<>"" then
	
		
	Set rs = conn.execute("select convert(varchar,FechaPrimeraVisita,100) as primeraVisita, pe.Motivo as MOTIVONOENTREGA, s.*, isnull(e.estado,'') as estado,left(campo24,3) as tipoEntrega,s.campo1 as TipoServicio,s.campo21 as Sucursal,'' as tel_area_code,'' as tel_area_number, '' as dir_piso , campo12 as dir_barrio from Solicitudes s left join estados e on e.id=s.estadoID left join Pedido_Estados_NoEntrega pe on pe.id=s.NoEntregaMotivo where s.ID=" & ID )

	ID		  = rs("ID")	
	
	NroGuia = ""
	if rs("clienteID") = 7 then NroGuia = rs("Guia_Numero")  & rs("Guia_Codigo") 
	 
	tipoAPI = false
	if rs("codSeg_Empresar")<>"" then tipoAPI = true
	
	PrimeraVisita = ""
	if rs("primeraVisita")<>"" then PrimeraVisita = rs("primeraVisita")
end if
%>
 
      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Guia - <%=NroGuia%>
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
							 
						 
							<!----------------------------------------------------->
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
									
									<section class="invoice">
									   
									  <div class="row invoice-info">
										 
										<div class="col-sm-2 invoice-col">
										   <address>
												<b>GUIA <!--#<%=rs("codSeg_Empresar")%></b>--><br>
												<b><font color="blue" size="6px"><%=NroGuia%></font></b><br>
												<!--<b><font color="red" size="3px"><%=rs("codSeg")%></font></b><br>-->
												<%if rs("noEntregaMotivo")<>"" then%>
													No Entregado:<%=rs("MOTIVONOENTREGA")%> <br><%=rs("NoEntregaComentarios")%>
												<%end if%>
												<%if rs("EntregaRecepcion")<>"" then%>
													Recibio:<%=rs("EntregaRecepcion")%> <br><%=rs("EntregaComentarios")%>
												<%end if%>
												 
											</address>
										</div>
										 
										
										
										<!-- /.col -->
										<div class="col-sm-6 invoice-col">
											<%
											if trim(rs("tel_area_code"))="" then												 
												tele = replace(rs("d_telefono")," ","")											 
												if left(tele,1) = "0" then tele = mid(tele,2,len(tele))											 
												if left(tele,1) = "0" then tele = mid(tele,2,len(tele))	
 											
											end if	
											
											if trim(rs("tel_area_code"))<>"" then											 
												tele = replace(rs("tel_area_code")," ","")											 
												if left(tele,1) = "0" then tele = mid(tele,2,len(tele))	
												
												if left(rs("tel_area_number"),2) = "00" then 
													tele =tele &  mid(replace(rs("tel_area_number")," ","")	,3,len(rs("tel_area_number")))											 
												else
													tele = tele & 	rs("tel_area_number")								 
												end if 									 
											end if
											
											 
											if left(tele,2)<>"54" then tele = "549" & tele
											%>
										   <address>
											Destinatario: <strong><%=rs("d_nombre")%></strong><br>	
											Direccion: <%=rs("d_map_ad_address")%><br>
											Depto: <%=rs("dir_piso")%><br>										
											Telefono: <%=tele%><br>
											Barrio:<%=rs("dir_barrio")%><br>
											<b><%=rs("d_aclaraciones")%></b><br><br>
											
											<%
											
											
											if session("Cliente_Master") then
												mwa = "Buenas tardes " & rs("d_nombre") &  ", me comunico del servicio de correo de Tarjeta Naranja. Tenemos una entrega en " & rs("d_map_ad_address") & ". Nuestro repartidor nos informó que no pudo realizar la entrega, podría confirmarnos si es correcto el domicilio por favor."
											else
												mwa = "Buenas tardes " & rs("d_nombre") &  ", me comunico del servicio de correo de Tarjeta Naranja. Tenemos una entrega en " & rs("d_map_ad_address") & ". Le recordamos que el envío no tiene costo a su cargo."
											end if

											%>
											<i class="fa fa-whatsapp" style="color:green"></i>
											<a class="text-decoration-none" href="https://wa.me/<%=tele%>?text=<%=mwa%>" style="color:green">Enviar Whatsapp</a>
											 
										  </address>
										</div>
										
										<div class="col-sm-4 invoice-col">									 
										  <address>
											Remitente: <strong><%=rs("r_nombre")%></strong><br>	
											Estado: <%=rs("estado")%><br>
											<!--Sucursal: <font color="blue"><%=rs("Sucursal")%></font><br>-->
											<%
											TipoServicio = ""
											if rs("TipoServicio") = "016" then TipoServicio = "CON CONTRATRO"
											if rs("TipoServicio") = "017" then TipoServicio = "SIN CONTRATRO"
											if TipoServicio<>"" then%>
												Tipo Servicio: <font color="green"><%=TipoServicio%></strong></font><br>
											<%end if
											if rs("FechaEntrega")<>"" then%>
											Fecha: <font color="blue"><%=FormatDateTime(rs("FechaEntrega"),1)%></font><br>
											Hora: <font color="blue"><%=FormatDateTime(rs("FechaEntrega"),4)%></font><br>
											<%end if
											if rs("FechaHistorico")<>"" then%>
											Historico: <font color="blue"><%=FormatDateTime(rs("FechaHistorico"),1)%></font><br>
											Hora: <font color="blue"><%=FormatDateTime(rs("FechaHistorico"),4)%></font><br>
											<%end if%>
											<!--Dir: <%=rs("r_map_ad_address")%><br>
											Dep: <%=rs("r_piso")%><br>										
											Tel: <%=rs("r_telefono")%><br>
											Email: <%=rs("r_email")%><br>
											<b><%=rs("r_info")%></b>-->
										  </address>
										</div>
									  </div>
									  <!-- /.row -->
									  <%if rs("estadoID")=2 or rs("estadoID")=3 then%>
									  <div class="row invoice-info">									 
										<div class="col-sm-12 invoice-col">
											<address>
											<%if rs("estadoID")=2 then%>
												<label>Comentarios Retiro</label>
												<input type="text" class="form-control" name="motivo" maxlength="500" required value="-">
											<%end if%>
											<%if rs("estadoID")=3 then%>
												<label>Comentarios Entrega</label>
												<input type="text" class="form-control" name="motivo" maxlength="500" required placeholder="Complete con el DNI de quien recibe el envio">
											<%end if%>
											</address>
										</div>
									  </div>
									  <%end if%>
									</section>
								</div>
								<div class="row">
									<!-- accepted payments column -->
									<div class="col-xs-12">
										<p class="lead">Comentarios de retiro:</p>
										<p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
											<%=rs("inforetiro")%>
										</p>
									</div>
								</div>
								<div class="row">
									<!-- accepted payments column -->
									<div class="col-xs-12">
										<p class="lead">Comentarios de entrega:</p>
										<p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
											<%=rs("infoentrega")%>
										</p>
									</div>
								</div>
								<!----------------------------------------------------->
								<%if rs("estadoID")<>4 and rs("estadoID")<>5 and rs("estadoID")<>6 and rs("estadoID")<>7  then%>
								<div class="box-footer">
									
										
									
									<%if rs("estadoID")=2 then%>										  
										
										 
										<button type="submit" class="btn btn-info" onclick='$("#Nuevo_EstadoID").val("3")'>Retirado</button>
										&nbsp;&nbsp;&nbsp;&nbsp;
										<button type="submit" class="btn btn-danger"  onclick='$("#Nuevo_EstadoID").val("7")'>NO Retirado</button>
										
									 
									<%else%>
									 	<!--
										<%if tipoAPI then
											if PrimeraVisita = "" then%>
												<button type="submit" class="btn btn-success" onclick='$("#Nuevo_EstadoID").val("-1")'>PRIMERA VISITA</button>
											<%else%>
												Primera Visita:<%=PrimeraVisita%>
											<%end if%>
										&nbsp;&nbsp;&nbsp;&nbsp;
										<%end if%>
										-->
										<button type="button" class="btn btn-success"  data-toggle="modal" data-target="#modal-info"><i class="fa fa-check-square-o"></i> ENTREGADO</button>
										&nbsp;&nbsp;&nbsp;&nbsp;	
										<button type="button" class="btn btn-danger"  data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i> NO ENTREGADO</button>
										
										
									
									<%end if%>
								</div>
								
								<%end if%>
								
								<%if session("Cliente_Master") then%>
									<div class="box-footer">
										SOLO ADMINISTRADOR : 
										<!--
										<button type="button" class="btn btn-info" onclick="window.open('VEN_VER_JSON.asp?id=<%=ID%>')"><i class="fa fa-file-code-o"></i> JSON</button>
										&nbsp;&nbsp;&nbsp;&nbsp;
										-->
										
										<button type="button" class="btn btn-warning"  data-toggle="modal" data-target="#modal-admision"><i class="fa fa-shopping-cart"></i> Admision</button>
										&nbsp;&nbsp;&nbsp;&nbsp;	
										<button type="button" class="btn btn-success"  data-toggle="modal" data-target="#modal-info"><i class="fa fa-check-square-o"></i> Entregado</button>	
										&nbsp;&nbsp;&nbsp;&nbsp;									 	
										<button type="button" class="btn btn-danger"  data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i> NO Entregado</button>
										&nbsp;&nbsp;&nbsp;&nbsp;	
										<!--
										<button type="button" class="btn btn-succes" onclick="window.open ('<%=Application("Dominio")%>verguia/<%=rs("codSeg")%>/')" ><i class="fa fa-print"></i> Imprimir</button>	
										-->
								</div> 
								<%end if%>
							</div><!-- /.box-body -->		
						</div>
						</form>
						 
					<%end if%>
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			  
			  
			    
			</section>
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
					<select name="motivoSI" id="motivoSI"  >
						<%if rs("tipoEntrega")="016" then%>
							<!--<option value="">Seleccione</option>-->
							<!--<option value="TITULAR">TITULAR</option>-->
							<option value="RECEPTOR DEFINIDO">RECEPTOR DEFINIDO</option> 
						<%else%>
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
						<%end if%>
					</select>
					<br><br>
					Comentarios:
					<input type="text" id="comentariosSI" name="comentariosSI" maxlength="100" />
				
				
				
				</div>
				<div class="modal-footer">
				<button type="button" class="btn btn-success pull-left" data-dismiss="modal">Cerrar</button>
				<button type="button" class="btn btn-success" onclick="return Finalizar(4)">Grabar</button>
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
						set rM = conn.execute("select * from Pedido_Estados_NoEntrega  where id not in(11)")
						if not session("Cliente_Master") then set rM = conn.execute("select * from Pedido_Estados_NoEntrega  where id not in(2,11)") 
						%>
						Motivo:
						<select name="motivoNO" id="motivoNO" >
							<option value="">Seleccione</option>
							<%while not rM.eof%>
								<option value="<%=rM("ID")%>"><%=rM("Motivo")%></option>
								<%rM.movenext
							wend%>
							<!--<option value="FALTAN DATOS">FALTAN DATOS</option>
							<option value="ZONA NO ATENDIDA">ZONA NO ATENDIDA</option>
							<option value="NO EXISTE NUMERO">NO EXISTE NUMERO</option>
							<option value="NO EXISTE CALLE">NO EXISTE CALLE</option>
							<option value="SE MUDO">SE MUDO</option>
							<option value="TIT DESCONOCIDO">TIT DESCONOCIDO</option>
							<option value="SE NEGO A RECIBIR">SE NEGO A RECIBIR</option>
							<option value="DOS VISITAS">DOS VISITAS</option>
							<option value="VACACIONES">VACACIONES</option>
							<option value="FALLECIO TITULAR">FALLECIO TITULAR</option>
							<option value="ZONA PELIGROSA">ZONA PELIGROSA</option>
							<option value="PEDIDOS POR NX">PEDIDOS POR NX</option>-->
						</select>
						<%set rM = nothing%>
						<br><br>
						Comentarios:
						<input type="text" id="comentariosNO" name="comentariosNO" maxlength="100" />
						
					</div>
					<div class="modal-footer">
					<button type="button" class="btn btn-danger pull-left" data-dismiss="modal">Cerrar</button>
					<button type="button" class="btn btn-danger" onclick="return Finalizar(5)">Grabar</button>
					
					
					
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
					<button type="button" class="btn btn-danger pull-left" data-dismiss="modal">Cerrar</button>
					<button type="button" class="btn btn-success" onclick="return Finalizar(1)">Grabar</button>
					
					
					
				</div>
			</div>
		</div>
	</div>