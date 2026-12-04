<%	
backURL = Application("Dominio")  & "enviosteco/" & session("TEC_Modo") & "/"
ID = request("ID")
pN = request("pN") 
 
session("Teco_VentaID_Work") = ID



if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
	ID		  = request("ID")

	if request("Nuevo_EstadoID") = "-1" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Teco_EnvioClasificacion"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		 
		Cmd.execute,,adexecutenorecords
		
		 
		
		response.redirect backURL & "?" & apiRes
		response.end
	end if
	 
	
	if request("Nuevo_EstadoID") = "1" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Teco_EnvioAdmision"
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
		Cmd.CommandText = "Solicitudes_Teco_Modi"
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
		
	end if
	  
	
	response.redirect backURL & "?" & apiRes
end if 
		

if ID<>"" then
	
		
	Set rs = conn.execute("select convert(varchar,FechaPrimeraVisita,100) as primeraVisita, pe.Motivo as MOTIVONOENTREGA, s.*, isnull(e.estado,'') as estado,left(replace(convert(varchar(max),linea),'ï»¿',''),3) as tipoEntrega,s.Actividad as TipoServicio,'' as Sucursal  from Solicitudes_teco s left join estados e on e.id=s.estadoID left join Pedido_Estados_NoEntrega_Teco pe on pe.id=s.NoEntregaMotivo where s.ID=" & ID )

	ID		  = rs("ID")	
	
	NroGuia = rs("clave_primaria")
	 
	tipoAPI = true
	 
	
	PrimeraVisita = ""
	if rs("primeraVisita")<>"" then PrimeraVisita = rs("primeraVisita")
end if
%>
 
      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            <img src="https://coordint.hql.com.ar/upload/telecom.png" width="100px" > Envio - Detalle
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
										 
										<div class="col-sm-4 invoice-col">
										   <address>
												<b>GUIA #<%=NroGuia%></b><br>
												<b><font color="red" size="6px"><%=rs("codSeg")%></font></b><br>
												<%if rs("noEntregaMotivo")<>"" then%>
													No Entregado:<%=rs("MOTIVONOENTREGA")%> <br><%=rs("NoEntregaComentarios")%>
												<%end if%>
												<%if rs("EntregaRecepcion")<>"" then%>
													Recibio:<%=rs("EntregaRecepcion")%> <br><%=rs("EntregaComentarios")%>
												<%end if%>
												 
											</address>
										</div>
										 
										
										<div class="col-sm-4 invoice-col">									 
										  <address>
											Remitente: <strong>TECO</strong><br>	
											Estado: <font color="blue"><%=rs("estado")%></font><br>
											Tipo Servicio: <font color="green"><%=rs("actividad")%></strong></font><br>
											<% 
											if rs("FechaEntrega")<>"" then%>
											Fecha: <font color="blue"><%=FormatDateTime(rs("FechaEntrega"),1)%></font><br>
											Hora: <font color="blue"><%=FormatDateTime(rs("FechaEntrega"),4)%></font><br>
											<%end if
											if rs("FechaHistorico")<>"" then%>
											Historico: <font color="blue"><%=FormatDateTime(rs("FechaHistorico"),1)%></font><br>
											Hora: <font color="blue"><%=FormatDateTime(rs("FechaHistorico"),4)%></font><br>
											<%end if%>
											 
										  </address>
										</div>
										<!-- /.col -->
										<div class="col-sm-4 invoice-col">
										   <address>
											Destinatario: <strong><%=rs("cliente")%></strong><br>	
											Dir: <%=rs("direccion")%><br>
											Loc: <%=rs("localidad")%><br>																				
											Tel: <%=rs("telefono1")%><br>
											<b><%=rs("comentarios")%></b><br><br>
											
											<%
											tele = replace(rs("telefono1")," ","")
											if left(tele,1) = "0" then tele = mid(tele,2,len(tele))
											tele = "549" & tele
											
											if session("Cliente_Master") then
												mwa = "Buenas tardes " & rs("cliente") &  ", me comunico del servicio de correo de Telecom. Tenemos una entrega en " & rs("direccion") & ". Nuestro repartidor nos informó que no pudo realizar la entrega, le podemos ofrecer retirarla por nuestras oficinas: Irala 1950, Barracas."
											else
												mwa = "Buenas tardes " & rs("cliente") &  ", me comunico del servicio de correo de Telecom. Tenemos una entrega en " & rs("direccion") & ". Le recordamos que el envío no tiene costo a su cargo."
											end if

											%>
											<i class="fa fa-whatsapp" style="color:green"></i>
											<a class="text-decoration-none" href="https://wa.me/<%=tele%>?text=<%=mwa%>" style="color:green">Enviar Whatsapp</a>
											 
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
										<p class="lead">Comentarios retiro:</p>
										<p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
											<%=rs("inforetiro")%>
										</p>
									</div>
								</div>
								<div class="row">
									<!-- accepted payments column -->
									<div class="col-xs-12">
										<p class="lead">Comentarios entrega:</p>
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
									 	
										<%if tipoAPI then
											if PrimeraVisita = "" then%>
												<button type="submit" class="btn btn-success" onclick='$("#Nuevo_EstadoID").val("-1")'>PRIMERA VISITA</button>
											<%else%>
												Primera Visita:<%=PrimeraVisita%>
											<%end if%>
										&nbsp;&nbsp;&nbsp;&nbsp;
										<%end if%>
										
										<button type="button" class="btn btn-danger"  data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i>NO Entregado</button>
										&nbsp;&nbsp;&nbsp;&nbsp;	
										<button type="button" class="btn btn-info"  data-toggle="modal" data-target="#modal-info"><i class="fa fa-check-square-o"></i>Entregado</button>
									
									<%end if%>
								</div>
								
								<%end if%>
								
								<%if session("Cliente_Master") then%>
									<div class="box-footer">
										SOLO ADMINISTRADOR : 
										<button type="button" class="btn btn-warning"  data-toggle="modal" data-target="#modal-admision"><i class="fa fa-shopping-cart"></i> Admision</button>
										&nbsp;&nbsp;&nbsp;&nbsp;									 	
										<button type="button" class="btn btn-danger"  data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i> NO Entregado</button>
										&nbsp;&nbsp;&nbsp;&nbsp;	
										<button type="button" class="btn btn-info"  data-toggle="modal" data-target="#modal-info"><i class="fa fa-check-square-o"></i> Entregado</button>	
									
										&nbsp;&nbsp;&nbsp;&nbsp;	
										<button type="button" class="btn btn-succes" onclick="window.open ('<%=Application("Dominio")%>verguia-teco/<%=rs("codSeg")%>/')" ><i class="fa fa-print"></i> Imprimir</button>	
									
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
					<select name="motivoSI" id="motivoSI" style="background-color:blue">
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
						set rM = conn.execute("select * from Pedido_Estados_NoEntrega_Teco")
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