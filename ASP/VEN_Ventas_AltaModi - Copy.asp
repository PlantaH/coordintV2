<%	
backURL = Application("Dominio")  & "ventas/"
ID = request("ID")
pN = request("pN") 
 
session("VentaID_Work") = ID

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
		
	'***************************************************************************************************
	ID		  = request("ID")
	estadoID    = request("estadoID")
	estadoTrackID    = request("estadoTrackID")
		 		
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "VEN_Ventas_Modi"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh				
	Cmd(1) = ID
	Cmd(2) = estadoID
	Cmd(3) = estadoTrackID		
	Cmd(4) = session("UsuarioID")	
	Cmd.execute,,adexecutenorecords
	 
		
	'***************************************************************************************************
	
	if request("EnviarCliente")="on" then
		set sEmail = server.createobject("RSS_Email.RSS_Email")		
		sEmail.DataSMTP Application("RSS_ServerAddres"), Application("Sender"), Application("SenderName") , Application("RSS_Usuario"),Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL") 
		sEmail.Asunto =  "Informacion de tu compra - Estilo Salud"
		sEmail.Cuerpo  = GetHTML(Application("Dominio_Mail") & "EIP/mail_fincompra.asp" & "?v=0.0.1&Titulos=NO&rID=" & ID)
		sEmail.AddDestinatario 	cstr(Lcase(Trim(request("emailCliente"))))
		sEmail.AddDestinatario_BCC 	"h@rss.com.ar"
		envioemail=sEmail.Enviar()	
		Set sEmail = Nothing
	end if
	
	'response.redirect backURL 
end if 
		

if ID<>"" then
	
		
	Set rs = conn.execute("select * from Ventas_Lista where ID=" & ID )

	ID		  = rs("ID")	
	
	if rs("sucursalRetiro")<>"" then 
		tit_modoEntrega = " retiro"
		direccion = rs("sucursalRetiro") & " " & rs("direccionSucursal") &  " " & rs("horarioSucursal")
		piso = ""
	else
		direccion = rs("direccion")
		piso = rs("piso")
	end if
		
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Venta - Detalle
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
							<input type="hidden" name="emailCliente" value="<%=rs("Email")%>">
							<div class="form-group">
								<div class="row">
									<div class="col-xs-12 col-sm-2">
										<label>Estado Pago</label>
											 
										<select name="EstadoID" id="EstadoID" class="form-control">
										
										<%set pa=conn.execute("select * from Ventas_Estados   order by ID")
										while not pa.eof%>
											<option value="<%=pa("id")%>" <%if cstr(pa("id"))=cstr(rs("estadoID")) then response.write "selected"%>><%=pa("estado")%></option>
										<%pa.movenext
										wend%>
										</select>
										
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>Estado Pedido</label>
											 
										<select name="EstadoTrackID" id="EstadoTrackID" class="form-control">
										
										<%set pa=conn.execute("select * from Ventas_Estados_tracking   order by ID")
										while not pa.eof%>
											<option value="<%=pa("id")%>" <%if cstr(pa("id"))=cstr(rs("EstadoTrackID")) then response.write "selected"%>><%=pa("estado")%></option>
										<%pa.movenext
										wend%>
										</select>
										
									</div>
									<!--
									<div class="col-xs-12 col-sm-2">
										<label>Subtotal</label>
										<input type="text" class="form-control"  value="<%=FormatNumber(rs("subtotal"),2)%>" readonly />
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>Descuento</label>
										<input type="text" class="form-control"  value="<%=FormatNumber(rs("descuento"),2)%>" readonly />
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>Costo Env&iacute;o</label>
										<input type="text" class="form-control"  value="<%=FormatNumber(rs("costoenvio"),2)%>" readonly />
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>Total</label>
										<input type="text" class="form-control"  value="<%=FormatNumber(rs("total"),2)%>" readonly />
									</div>
									-->
								</div>
								<!--
								<div class="row">	
									<div class="col-xs-12 col-sm-4">
										<label>Modo</label>
										<input type="text" class="form-control"  value="<%=rs("metodoenviocodigo")%>" readonly />
									</div>
									
									<div class="col-xs-12 col-sm-4">
										<label>Forma de pago</label>
										<input type="text" class="form-control"  value="<%=rs("formapago")%>" readonly />
									</div>
									<div class="col-xs-12 col-sm-4">
										<label>Transacci&oacute;n MP</label>
										<input type="text" class="form-control"  value="<%=rs("GatewayOrdenNumber")%>" readonly />
									</div>
								</div>
								
								<div class="row">	
									<div class="col-xs-12 col-sm-6">
										<label>Cliente</label>
										<input type="text" class="form-control"  value="<%=rs("Cliente")%>" readonly />
									</div>
									<div class="col-xs-12 col-sm-3">
										<label>Tel&eacute;fono</label>
										<input type="text" class="form-control"  value="<%=rs("Telefono")%>" readonly />
									</div>
								 	<div class="col-xs-12 col-sm-3">
										<label>Email</label>
										<input type="text" class="form-control"  value="<%=rs("Email")%>" readonly />
									</div>							
									
								</div>
								
								<div class="row">	
									 
									<div class="col-xs-12 col-sm-12">
										<label>Direcci&oacute;n</label>
										<input type="text" class="form-control"  value="<%=direccion%>" readonly />
									</div>
								 								
									
								</div>
								 
								<%if rs("metodoenviocodigo") = "ENVIO" then%>
								<div class="row">									
									<div class="col-xs-12 col-sm-12">
										<label>Instrucciones para la entrega</label>
										<input type="text" class="form-control"  value="<%=rs("informacionadicional")%>" readonly />
									</div>
								</div>
								<%end if%>
								-->
							</div>
							<!----------------------------------------------------->
							<div class="form-group">
								<div class="row">
								<section class="invoice">
								   <%if rs("sucursalRetiro")<>"" then 										
										direccion1 = rs("sucursalRetiro") 
										direccion2 = rs("direccionSucursal") 
										direccion3 = rs("horarioSucursal")
										direccion4 = ""
									else
										direccion1 = ""
										direccion2 = rs("direccion")
										direccion3 = rs("piso")
										direccion4 = ""
									end if%>
		
								  <div class="row invoice-info">
									<div class="col-sm-4 invoice-col">
									  Facturaci&oacute;n
									  <address>
										<strong><%=rs("Cliente")%></strong><br>										
										Tel: <%=rs("Telefono")%><br>
										Email: <%=rs("email")%>
									  </address>
									</div>
									<!-- /.col -->
									<div class="col-sm-4 invoice-col">
									  <%=rs("metodoenviocodigo")%>
									  <address>
										<strong><%=direccion1%></strong><br>
										<%=direccion2%><br>
										<%=direccion3%><br>
										<%=direccion4%> 
									  </address>
									</div>
									<!-- /.col -->
									<div class="col-sm-4 invoice-col">
									  <b>Venta #<%=rs("ID")%></b><br>
									  <b>Forma pago:</b> <%=rs("formapago")%><br>
									  <b>Transacci&oacute;n:</b> <%=rs("GatewayOrdenNumber")%><br>
									  <b>Fecha:</b> <%=rs("fecha")%><br>
									  
									</div>
									<!-- /.col -->
								  </div>
								  <!-- /.row -->
								  
								  <div class="row">
									<!-- accepted payments column -->
									<div class="col-xs-6">
									  <p class="lead">M&eacute;todo de pago:</p>
									  <img src="../../dist/img/credit/visa.png" alt="Visa">
									  <img src="../../dist/img/credit/mastercard.png" alt="Mastercard">
									  <img src="../../dist/img/credit/american-express.png" alt="American Express">
									  <img src="../../dist/img/credit/paypal2.png" alt="Paypal">
									 <%if rs("metodoenviocodigo") = "ENVIO" then%>
									  <p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
										<%=rs("informacionadicional")%>
									  </p>
									  <%end if%>
									</div>
									<!-- /.col -->
									<div class="col-xs-6">
									  <div class="table-responsive">
										<table class="table">
										  <tr>
											<th style="width:50%">Subtotal:</th>
											<td>$<%=FormatNumber(rs("subtotal"),2)%></td>
										  </tr>
										  <tr>
											<th>Descuento</th>
											<td>$<%=FormatNumber(rs("descuento"),2)%></td>
										  </tr>
										  <tr>
											<th>Costo Env&iacute;o:</th>
											<td>$<%=FormatNumber(rs("costoenvio"),2)%></td>
										  </tr>
										  <tr>
											<th>Total:</th>
											<td>$<%=FormatNumber(rs("total"),2)%></td>
										  </tr>
										</table>
									  </div>
									</div>
									<!-- /.col -->
								  </div>
								  <!-- /.row -->
								</section>
							</div>

							<!----------------------------------------------------->
							
							<div class="box-footer">
								<button type="button" class="btn btn-primary" onclick="window.open('<%=Application("Dominio_Mail") & "EIP/mail_guia.asp" & "?v=0.0.1&rID=" & ID%>')">Imprimir Guia</button>
								
								<div class="form-check-radio-wrapper">
									<label>Enviar mail al cliente?</label>
									<input type="checkbox" class="flat-blue" id="EnviarCliente" name="EnviarCliente">
								</div>
								<button type="submit" class="btn btn-primary">Guardar</button>
								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
						  </form>
						</div><!-- /.box-body -->		
					<%end if%>
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			  
			  
			  
			  <div class="row">
				  <div class="col-xs-12">
					<div class="box">
					  <div class="box-body">
						<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  >
						  <thead>
							<tr>
							  <th>ID</th>
							  <th>Foto</th>
							  <th>Producto</th>							 
							  <th>CODBARRAS</th>
							   <th>SKU</th>
							  <th>Cantidad</th>
							  <th></th>  				  
							</tr>
						  </thead>                  
						</table>
					  </div>
					  <!-- /.box-body --> 
					</div>
					<!-- /.box --> 
					
				  </div>
				  <!-- /.col --> 
				</div>
				
				 <div class="row">
				  <div class="col-xs-12">
					<div class="box">
					  <div class="box-body">
						<table id="tablaDatosLog"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  >
						  <thead>
							<tr>
							  <th>ID</th>
							  <th>Fecha</th>
							  <th>Usuario</th>
							  <th>Pago</th>
							  <th>Tracking</th>
							  <th></th>  				  
							</tr>
						  </thead>                  
						</table>
					  </div>
					  <!-- /.box-body --> 
					</div>
					<!-- /.box --> 
					
				  </div>
				  <!-- /.col --> 
				</div>
			</section>
			<!--</section>--><!-- /.content -->
		 
		 
      </div><!-- /.content-wrapper -->

