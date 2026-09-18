<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Requerimiento de pago
		<!--<small>advanced tables</small>-->
	  </h1>
	  <!-- #include file="Saldo.asp" -->	  
	</section>

	<!-- Main content -->
	<%
	MsjHotel = ""
	MsjPago = ""
	
	if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="Pago" and not session("CancelarF5_Requerimiento") then
	
		'response.write request("MonedaID")&"<br>"
		MontoCalculo = CambiarMoneda(request("Monto"),request("MonedaID"),"C")
		'response.write CambiarMoneda(request("Monto"),request("MonedaID"),"V")&"<br>"
		'response.write TraerCambioDia(request("MonedaID"),"C")
		'response.write replace(TraerCambioDia(request("MonedaID"),"C"),".",",")
		
		
		'response.write MontoCalculo
		'response.end
		
		
		
		if not session("CancelarF5_Requerimiento") then 
			TieneSaldo = CalcularSaldo(MontoCalculo,"R")		
			
			If TieneSaldo then 
				
				session("CancelarF5_Requerimiento") = true
				
				
				set rsMonedaPais = conn.execute("select mo.id from monedas mo inner join paises pa on pa.MonedaID = mo.id where pa.PaisID= " & request("PaisID"))
				
				FechaIN = 0
				FechaOUT = 0
				if request("FechaIN")<>"" then FechaIN = Fecha2Int(request("FechaIN"))
				if request("FechaOUT")<>"" then FechaOUT = Fecha2Int(request("FechaOUT"))
				
				Set Cmd = Server.CreateObject("ADODB.Command")
				Cmd.Activeconnection = conn
				Cmd.CommandText = "Front_Pagos_Alta"
				Cmd.CommandType = 4
									
				Cmd.parameters.refresh
						
				Cmd(1) = request("PaisID")
				Cmd(2) = session("ClienteID")
				Cmd(3) = 0'request("ClienteID_Deposito")	
				Cmd(4) = request("NombrePax")
				Cmd(5) = FechaIN
				Cmd(6) = FechaOUT
				Cmd(7) = request("HotelID")
				Cmd(8) = request("CodigoReserva")
				Cmd(9) = replace(CambiarMoneda(request("Monto"),request("MonedaID"),"C"),".",",")
				Cmd(10) = 2'Siempre USD 
				Cmd(11) = 1'request("EstadoID")
				Cmd(12) = session("Vencimiento_Inicial_Pago")
				Cmd(13) = session("Vencimiento_Inicial_Pago_HYP")
				Cmd(14) = 0'Habilitado
				Cmd(15) = ""'request("loadFiles")		
				Cmd(16) = session("ClienteID")
				Cmd(17) = replace(session("Cliente_Comision_Requerimiento"),".",",")
				Cmd(18) = DateAdd("h",session("Vencimiento_Inicial_Pago"),now())
				Cmd(19) = request("MonedaID")
				Cmd(20) = replace(request("Monto"),".",",")
				Cmd(21) = replace(TraerCambioDia(rsMonedaPais("ID"),"C"),".",",")
				Cmd(22) = 0'replace(TraerCambioDia(request("MonedaID"),"V"),".",",")				
															
				Cmd.execute,,adexecutenorecords	
				
				MsjPago = "El requerimiento de pago se ha generado de manera exitosa. El mismo sera procesado y en breve podra darle seguiento en depositos para terceros."
				
				'''''''''''''''''''''''''''''''''''''''
				bodyHTML = ""
				bodyHTML = bodyHTML & chr(10) & "<div>"
				bodyHTML = bodyHTML & chr(10) & "<style type=""text/css"">"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_tabla{background:#fff;border:5px solid #A3D3E9;width:500px;}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_titulo{font:bold 15px Verdana, Arial, Helvetica, sans-serif;color:#008CCB;}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_desc{font:normal 11px Arial, Helvetica, sans-serif;color:#828282;line-height:15px;padding-bottom:10px;list-style-type:square;}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_tipo{font:bold 11px Verdana, Arial, Helvetica, sans-serif;color:#666;padding:0;margin:0 0 5px 0;}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_link{font:bold 11px Arial, Helvetica, sans-serif;color:#1F75B4;}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_fecha{font:normal 10px Verdana, Arial, Helvetica, sans-serif;color:#999;text-align:right;}"
				bodyHTML = bodyHTML & chr(10) & "a:hover.rss_mail_link{color:#09c}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_data{border:1px solid #E8E8E8;}"
				bodyHTML = bodyHTML & chr(10) & ".rss_mail_ul{padding:5px 20px;magin:0;}"
				bodyHTML = bodyHTML & chr(10) & "</style>"
				bodyHTML = bodyHTML & chr(10) & "<table cellpadding=""6"" cellspacing=""10"" align=""center"" class=""rss_mail_tabla"">"
				bodyHTML = bodyHTML & chr(10) & "<tr>"
				bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_titulo"">Nuevo requerimiento de pago</td>"
				bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_fecha"">" & FechaHoy() & "</td>"
				bodyHTML = bodyHTML & chr(10) & "</tr>"
				bodyHTML = bodyHTML & chr(10) & "<tr>"
				bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_data"" colspan=""2"">"
				bodyHTML = bodyHTML & chr(10) & "<p class=""rss_mail_tipo"">Datos del requerimiento</p>"
				bodyHTML = bodyHTML & chr(10) & "<ul class=""rss_mail_ul"">"
				bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Operador:&nbsp;<strong>" & toXHTML(session("Cliente_Nombre")) & "</strong></li>"		
				bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">C&oacute;digo de reserva:&nbsp;<strong>" & toXHTML(request("CodigoReserva")) & "</strong></li>"		
				bodyHTML = bodyHTML & chr(10) & "</ul>"
				bodyHTML = bodyHTML & chr(10) & "</td>"
				bodyHTML = bodyHTML & chr(10) & "</tr>"
				bodyHTML = bodyHTML & chr(10) & "</table>"
				bodyHTML = bodyHTML & chr(10) & "</div>"
				'''''''''''''''''''''''''''''''''''''''
					
				Dim sEmailPago, envioemailPago
				set sEmailPago = server.createobject("RSS_Email.RSS_Email")		
				sEmailPago.DataSMTP Application("RSS_ServerAddres"),Application("Sender"), Application("SenderName") , Application("RSS_Usuario"), Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL")
				sEmailPago.Asunto =  "Nuevo requerimiento de pago"
				sEmailPago.Cuerpo  = bodyHTML
				
				sEmailPago.AddDestinatario cstr(Application("AddRecipient"))
				
				'envioemailPago=sEmailPago.Enviar()	
				Set sEmailPago = Nothing
			else
				MsjPago = "El requerimiento de pago no se puede generar dado que su saldo no es suficiente."
			end if
		end if
	else
		if session("CancelarF5_Requerimiento") then response.redirect "/mis-requerimientos/"
	end if%>
	
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-8">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjPago<>"" then%>
				<div class="box-header">
				  <h3 class="box-title"><%=MsjPago%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='/mis-requerimientos/'">continuar</button>
					</div>				  
				</div><!-- /.box-header -->
			<%else%>
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formPago">
					<input type="hidden" name="QueCarga" value="Pago">
					<div class="form-group">
					  <label>Pa&iacute;s</label>
					  <select name="PaisID" id="PaisID" class="form-control" required data-bv-notempty-message="El pa&iacute;s es requerido">
						<option value="">Seleccione un pa&iacute;s</option>
						<%set pa=conn.execute("select * from paises where habilitado=1 and paisID<>"&session("Cliente_PaisID")&" order by paisID")
						while not pa.eof%>
							<option value="<%=pa("PaisID")%>" <%if pa("PaisID")=cint(PaisID) then response.write "selected"%>><%=pa("Pais")%></option>
						<%pa.movenext
						wend%>
						</select>
					</div>
					<!-- select -->
					<div class="form-group disable-form-group">
					  <label>Hotel</label>
					  <input id="HotelName" name="HotelName" autocomplete="off" class="typeahead form-control" type="text" required data-bv-notempty-message="El hotel es requerido" placeholder="Ingrese el nombre del hotel">
						<input id="HotelID" name="HotelID" type="hidden">
					</div>					
					<!-- select -->

					<div class="form-group">
					  <label>Monto</label>
						<div class="row">
							<div class="col-xs-5 col-sm-3">
								<!--
								<select name="MonedaID" id="MonedaID" class="form-control">
									<%set mo=conn.execute("select * from Monedas where ID=2 order by Moneda")
									while not mo.eof%>
										<option value="<%=mo("ID")%>" <%if mo("ID")=cint(MonedaID) then response.write "selected"%>><%=mo("Moneda")%></option>
									<%mo.movenext
									wend%>
								</select>
								-->
								<select name="MonedaID" id="MonedaID" class="form-control">
									
								</select>
							</div>
							<div class="col-xs-7 col-sm-9">
					  		<input type="text" class="form-control" name="Monto" id="Monto"  required data-bv-notempty-message="El monto es requerido" onkeypress="return isNumberAndDotKey(this, event)" placeholder="Ingrese el monto" />
							</div>
						</div>
					</div>
					<!-- text input -->

					<div class="form-group">
					  <label>Código Reserva</label>
					  <input type="text" class="form-control" name="CodigoReserva" id="CodigoReserva" maxlength="200" placeholder="ingrese el código de reserva ..." required data-bv-notempty-message="El código de reserva es requerido" />
					</div>
					<div class="form-group">
					  <label>Pasajero</label>
					  <input type="text" class="form-control" name="NombrePax" id="NombrePax" maxlength="500" placeholder="ingrese el nombre y apellido de pasajero ..." required data-bv-notempty-message="El nombre y apellido del pasajero es requerido" />
					</div>                
					<!-- Date dd/mm/yyyy -->

					<div class="form-group">
						<label>Fecha IN:</label>
						<div class="input-group">
						  <div class="input-group-addon">
							<i class="fa fa-calendar"></i>
						  </div>
						  <!--<input type="text" class="form-control" data-inputmask="'alias': 'dd/mm/yyyy'" data-mask/>-->
						  <input type="text" class="form-control" name="FechaIN" id="FechaIN" placeholder="ingrese fecha de ingreso ..." required data-bv-notempty-message="La fecha de ingreso es requerida" data-mask data-rss-validatemask-minorto="FechaOUT" data-rss-validatemask-currentdate="major"  data-rss-validatemask-message="La fecha IN no puede ser superior a la fecha OUT" />
						</div><!-- /.input group -->
					</div>
					<!-- Date dd/mm/yyyy -->

					<div class="form-group">
						<label>Fecha OUT:</label>
						<div class="input-group">
						  <div class="input-group-addon">
							<i class="fa fa-calendar"></i>
						  </div>
						  <!--<input type="text" class="form-control" data-inputmask="'alias': 'dd/mm/yyyy'" data-mask/>-->
						  <input type="text" class="form-control" name="FechaOUT" id="FechaOUT" placeholder="ingrese fecha de salida ..." required data-bv-notempty-message="La fecha de salida es requerida" data-mask data-rss-validatemask-majorto="FechaIN"  data-rss-validatemask-message="La fecha OUT no puede ser inferior a la fecha IN" />
						</div><!-- /.input group -->
					</div><!-- /.form group -->
					<div class="callout callout-info">
						<p>Los datos de la reserva deben estar 100% correctos (nombre del pasajero, in y out), caso contrario hotelypago no podrá validar el pago y esta tarea deberá ser realizada por el operador.</p>
					</div>
					<div class="box-footer">
						<button type="submit" class="btn btn-primary btn-custom-rss">Generar Requerimiento</button>
					</div>				
					
				  </form>
				</div><!-- /.box-body -->		
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->
        <%if MsjPago="" then%>
			<div class="col-xs-12 col-lg-4">
			  <!-- general form elements disabled -->
				<div class="row">
					<div class="col-xs-12 col-lg-12">
						<div class="callout callout-info">
							<h4>Atención!</h4>
							<p>En caso de no encontrarse el hotel que requiere pagar en nuestra base de datos, cárguelo haciendo click en el siguiente botón.</p>
						</div>
					</div>
					<div class="col-xs-12 col-lg-12">
						<form role="form" method="post" id="formHotel">
							<input type="hidden" name="QueCarga" value="Hotel">
							<!-- select -->
							<div class="form-group">
								<a href="cargar-hotel.asp" class="btn btn-primary btn-custom-rss">
									<i class="fa fa-plus"></i> Generar Hotel
								</a>
							</div>					
						</form>
					</div>					
				</div>
			</div><!--/.col (right) -->
		<%end if%>
	  </div>   <!-- /.row -->
	</section><!-- /.content -->
</div><!-- /.content-wrapper -->