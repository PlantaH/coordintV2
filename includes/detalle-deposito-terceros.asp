<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Pagos para terceros
		<!--<small>advanced tables</small>-->
	  </h1>
	 <!-- #include file="Saldo.asp" -->
	</section>

	<!-- Main content -->
	<%
	MsjDeposito = ""
	if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="Deposito"  then
	
		set rsV = conn.execute("select EstadoID,p.Comision_Deposito,pagos.PaisID from pagos inner join paises p on p.PaisID =pagos.PaisID where pagos.ID = " &request("ID"))
			
		if rsV("EstadoID") = 2 then
			'TieneSaldo = CalcularSaldo(request("Monto"),"D")
			
			TieneSaldo = True
			
			If TieneSaldo then 
			
				set rsMonedaPais = conn.execute("select mo.id from monedas mo inner join paises pa on pa.MonedaID = mo.id where pa.PaisID= " & rsV("PaisID"))
				
				Set Cmd = Server.CreateObject("ADODB.Command")
				Cmd.Activeconnection = conn
				Cmd.CommandText = "Front_Depositos_Alta"
				Cmd.CommandType = 4
									
				Cmd.parameters.refresh
						
				Cmd(1) = request("ID")
				Cmd(2) = session("ClienteID")' "ClienteID_Deposito"
				Cmd(3) = 3'"EstadoID"
				Cmd(4) = replace(rsV("Comision_Deposito"),".",",")		
				Cmd(5) = replace(TraerCambioDia(rsMonedaPais("ID"),"V"),".",",")
				
															
				Cmd.execute,,adexecutenorecords					
				
				
				MsjDeposito = "Hemos aceptado tu solicitud de pago. Recorda, una vez realizado el deposito, subir el comprobante del mismo para poder validarlo."
				'LinkVuelta = "detalle-mis-pagos/"&request("ID")&"/"
				LinkVuelta = "deposito-para-terceros/"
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
				MsjDeposito = "El deposito no se puede generar dado que su saldo no es suficiente."
				LinkVuelta = "./"
			end if
		else	
			MsjDeposito = "El deposito no se puede generar dado no esta disponible."
			LinkVuelta = "./"
		end if
	end if
	
	
	sSql = "select dp.*,p.Pais,c.Nombre as Cliente,mo.Moneda,e.Estado,h.Nombre as Hotel,h.Direccion, h.Banco, h.Sucursal,h.RazonSocial,h.TipoCuenta,h.Numcuenta,isnull(cdp.Nombre,'Hotel y Pago') as Cliente_Deposito,dp.Fechafin,dp.FechaCancel,h.ciudad,h.cuit,h.cbu,h.alias,mo2.Moneda as MonedaConversion,dp.MontoConversion,mo3.Id as MonedaPaisID,mo3.Moneda as MonedaPais from Pagos dp inner join Paises p on p.PaisID = dp.PaisID inner join Hoteles h on h.HotelID = dp.HotelID inner join Clientes c on c.ClienteID = dp.ClienteID_Pedido left join Clientes cdp on cdp.ClienteID = dp.ClienteID_Deposito inner join Monedas mo on mo.ID = dp.MonedaID inner join Monedas mo2 on mo2.ID = dp.MonedaConversionID inner join Monedas mo3 on mo3.ID = p.MonedaID inner join Estados e on e.EstadoID = dp.EstadoID where dp.ID="&request("ID")
	'response.write sSql
	set rs=conn.execute(sSql)
	%>
	
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-8">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjPago<>"" then%>
				<div class="box-header">
				  <h3 class="box-title"><%=MsjPago%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='./'">continuar</button>
					</div>				  
				</div><!-- /.box-header -->
			<%else
			
				if not rs.eof then
					Direccion = rs("Direccion")
					Banco = rs("Banco")
					Sucursal = rs("Sucursal")
					RazonSocial = rs("RazonSocial")
					TipoCuenta = rs("TipoCuenta")
					NumCuenta = rs("NumCuenta")
					CUIT = rs("CUIT")
					CBU = rs("CBU")
					ALIAS = rs("ALIAS")
					%>
					
					<div class="box-body body-form">
					  <form role="form"  method="post" id="formPago">
						<input type="hidden" name="QueCarga" value="Pago">
						<div class="form-group">
						  <label>Pa&iacute;s</label>
							<p><%=rs("Pais")%></p>
						</div>
						<!-- select -->
						<div class="form-group">
						  <label>Hotel</label>
						  <p><%=rs("Hotel")%> <br>
							<%if Direccion<>"" then%>Dirección:&nbsp;<%=Direccion%><br><%end if%>
							<%if Ciudad<>"" then%>Ciudad:&nbsp;<%=Ciudad%><br><%end if%>
							<%if Banco<>"" then%>Banco:&nbsp;<%=Banco%><br><%end if%>
							<%if Sucursal<>"" then%>Sucursal:&nbsp;<%=Sucursal%><br><%end if%>
							<%if RazonSocial<>"" then%>Razon Social:&nbsp;<%=RazonSocial%><br><%end if%>
							<%if TipoCuenta<>"" then%>Tipo de cuenta:&nbsp;<%=TipoCuenta%><br><%end if%>
							<%if NumCuenta<>"" then%>Número de cuenta:&nbsp;<%=NumCuenta%><br><%end if%>
							<%if CUIT<>"" then%>CUIT:&nbsp;<%=CUIT%><br><%end if%>
							<%if CBU<>"" then%>CBU:&nbsp;<%=CBU%><br><%end if%>
							<%if ALIAS<>"" then%>Alias:&nbsp;<%=ALIAS%><%end if%>
						  </p>						  
						</div>					
						<!-- select -->

						<%if rs("MonedaConversionID")=2 then%>
							<div class="form-group">
							  <label>Monto</label>
							  <p><%=rs("Moneda")%>&nbsp;<%=FormatearNumero(rs("Monto"))%></p>	
							</div>
						<%else%>
							<div class="form-group">
							  <label>Monto</label>
							  <p><%=rs("Moneda")%>&nbsp;<%=FormatearNumero(rs("MontoConversion")/TraerCambioDia(rs("MonedaConversionID"),"V"))%></p>	
							</div>
							
						<%end if%>
						
						<%if session("Cliente_Mostrar_Moneda_Local") or session("Cliente_Master") then%>
							<%if rs("MonedaConversionID")<>2 then%>
								<div class="form-group">
								  <label>Local</label>
								  <p><%=rs("MonedaConversion")%>&nbsp;<%=FormatearNumero(rs("MontoConversion"))%></p>	
								</div>
							<%else%>
								<div class="form-group">
								  <label>Local</label>
								  <p><%=rs("MonedaPais")%>&nbsp;<%=FormatearNumero(rs("MontoConversion")*TraerCambioDia(rs("MonedaPaisID"),"V"))%></p>	
								</div>
							<%end if%>
						<%end if%>
						
						<!-- text input -->
						<!--
						<div class="form-group">
						  <label>Código Reserva</label>
						  <p><%=rs("CodigoReserva")%></p>
						</div>
						-->
						<!--
						<div class="form-group">
						  <label>Pasajero</label>
						  <p><%=rs("NombrePax")%></p>
						</div>                
						<div class="form-group">
							<label>Fecha IN:</label>
							<p><%=ArmarFecha(rs("FechaIN"))%></p>
						</div>
						<div class="form-group">
							<label>Fecha OUT:</label>
							<p><%=ArmarFecha(rs("FechaOut"))%></p>
						</div>
						-->
						<!-- /.form group -->
					  </form>
					</div><!-- /.box-body -->
				<%end if%>
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->
        
		<div class="col-xs-12 col-lg-4">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjDeposito<>"" then%>
				<div class="box-header">
				  <h3 class="box-title"><%=MsjDeposito%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='<%=linkVuelta%>'">continuar</button>
					</div>				  
				</div><!-- /.box-header -->
			<%else
				if rs("EstadoID")=2 then%>
					<div class="box-body body-form">				  
						<div class="callout callout-info">
							<h4>Atención</h4>
							<p>Al hacer "click" en el botón de "realizar el depósito" está aceptando realizar el depósito seleccionado.</p>
						</div>
						<form role="form" method="post" id="formHotel">
							<input type="hidden" name="QueCarga" value="Deposito">
							<input type="hidden" name="DepositoID" value="<%=request("ID")%>">
							<input type="hidden" name="MonedaID" value="<%=rs("MonedaConversionID")%>">
							<!-- select -->
							<div class="form-group">						
								<button type="submit" class="btn btn-primary btn-block btn-custom-rss">Realizar el depósito</button>
							</div>					
					  </form>			  
					</div><!-- /.box-body -->	
				<%else%>
					<div class="box-body body-form">
					  <form role="form" method="post" id="formHotel">
							<input type="hidden" name="QueCarga" value="Deposito">
							<input type="hidden" name="DepositoID" value="<%=request("ID")%>">
							<input type="hidden" name="MonedaID" value="<%=rs("MonedaConversionID")%>">
							<!-- select -->
							<div class="form-group">						
								subir deposito
							</div>					
					  </form>			  
					</div><!-- /.box-body -->	
				<%end if%>
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->		
	  </div>   <!-- /.row -->
	</section><!-- /.content -->
</div><!-- /.content-wrapper -->