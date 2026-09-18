<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Mis Pagos para terceros
		<!--<small>advanced tables</small>-->
	  </h1>
	 <!-- #include file="Saldo.asp" -->
	</section>

	<!-- Main content -->
	<%
	MsjPago = ""
	if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="Comprobante"  then
	
		set rsEst = conn.execute("select EstadoID from pagos where ID = " & request("PagoID"))
		
		if rsEst("EstadoID")=3 then 
			conn.execute("update pagos set EstadoID=4 where ID = " & request("PagoID"))
			
			MsjPago = "Hemos recibido el despósito satisfactoriamente. Su pago queda en instancias de validación del mismo."
			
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
			bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_titulo"">Nuevo carga de comprobantes de deposito</td>"
			bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_fecha"">" & FechaHoy() & "</td>"
			bodyHTML = bodyHTML & chr(10) & "</tr>"
			bodyHTML = bodyHTML & chr(10) & "<tr>"
			bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_data"" colspan=""2"">"
			bodyHTML = bodyHTML & chr(10) & "<p class=""rss_mail_tipo"">Datos del pago</p>"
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
			sEmailPago.Asunto =  "Nuevo carga de comprobantes de deposito"
			sEmailPago.Cuerpo  = bodyHTML
			
			sEmailPago.AddDestinatario cstr(Application("AddRecipient"))
			
			'envioemailPago=sEmailPago.Enviar()	
			Set sEmailPago = Nothing
		
		end if
			
	end if
	
	
	sSql = "select dp.*,p.Pais,c.Nombre as Cliente,mo.Moneda,e.Estado,h.Nombre as Hotel,h.Direccion, h.Banco, h.Sucursal,h.RazonSocial,h.TipoCuenta,h.Numcuenta,isnull(cdp.Nombre,'Hotel y Pago') as Cliente_Deposito,dp.Fechafin,dp.FechaCancel,h.ciudad ,h.Cuit,h.cbu,h.alias,h.Observaciones,mo2.Moneda as MonedaConversion,dp.MontoConversion,mo3.id as MonedaPaisID,mo3.Moneda as MonedaPais from Pagos dp inner join Paises p on p.PaisID = dp.PaisID inner join Hoteles h on h.HotelID = dp.HotelID inner join Clientes c on c.ClienteID = dp.ClienteID_Pedido left join Clientes cdp on cdp.ClienteID = dp.ClienteID_Deposito inner join Monedas mo on mo.ID = dp.MonedaID inner join Monedas mo2 on mo2.ID = dp.MonedaConversionID inner join monedas mo3 on mo3.ID = p.MonedaID inner join Estados e on e.EstadoID = dp.EstadoID where dp.ID="&request("ID")
	
	set rs=conn.execute(sSql)
	%>
	
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-5">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if not rs.eof then
				Direccion = rs("Direccion")
				Banco = rs("Banco")
				Sucursal = rs("Sucursal")
				RazonSocial = rs("RazonSocial")
				TipoCuenta = rs("TipoCuenta")
				NumCuenta = rs("NumCuenta")
				CUIT = rs("CUIT")
				Aliass = rs("Alias")
				CBU = rs("CBU")
				Observaciones = rs("Observaciones")%>
				
				<div class="box-body body-form">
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
						<%if CUIT<>"" then%>CUIT:&nbsp;<%=CUIT%><br><%end if%>
						<%if TipoCuenta<>"" then%>Tipo de cuenta:&nbsp;<%=TipoCuenta%><br><%end if%>
						<%if NumCuenta<>"" then%>Número de cuenta:&nbsp;<%=NumCuenta%><br><%end if%>
						<%if CBU<>"" then%>CBU:&nbsp;<%=CBU%><br><%end if%>
						<%if Aliass<>"" then%>Alias:&nbsp;<%=Aliass%><br><%end if%>						
						<%if Observaciones<>"" then%>Observaciones:&nbsp;<%=Observaciones%><%end if%>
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
						  <p><%=rs("Moneda")%>&nbsp;<%=FormatearNumero(rs("MontoConversion")/rs("CambioDiaV"))%></p>	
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
							  <p><%=rs("MonedaPais")%>&nbsp;<%=FormatearNumero(rs("MontoConversion")*rs("CambioDiaV"))%></p>	
							</div>
						<%end if%>
					<%end if%>
					<!-- text input -->
					<!--
					<div class="form-group">
					  <label>Código Reserva</label>
					  <p><%=rs("CodigoReserva")%></p>
					</div>-->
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
					</div>-->
					<!-- /.form group -->
				</div><!-- /.box-body -->
			<%end if%>			
		  </div><!-- /.box -->
		</div><!--/.col (right) -->
        
		<div class="col-xs-12 col-lg-7">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjPago<>"" then%>				
				<div class="box-header">
					<h3 class="box-title"><%=MsjPago%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='./'">continuar</button>
					</div>
				</div>
			<%else%>
				<%if rs("EstadoID")=>4 then%>

					<div class="box-header">
						<h3 class="box-title">Listado de comprobantes</h3>		
						<div><br></div>
						<%set rsCo=conn.execute("select * from Pagos_Comprobantes where PagoID = "  & rs("ID"))
						if rsCo.eof then%>
							<div class="form-group">						
								<p>No se encuentran comprobantes de pago para este requerimiento</p>
							</div>
						<%else%>
							<div class="form-group">						
								<%set rsCoI=conn.execute("select * from Pagos_Comprobantes where (right(imagen,4) like 'jpeg' or right(imagen,3)  like 'jpg' or right(imagen,3)  like 'gif' or right(imagen,3)  like 'png') and PagoID = "  & rs("ID"))
								
								while not rsCoI.eof%>							
									<div id="links">
										<a href="upload/Comprobantes/<%=rsCoI("Imagen")%>"><%=rsCoI("Imagen")%></a><br>										
									</div>
								<%rsCoI.movenext
								wend%>
								<%set rsCoA=conn.execute("select * from Pagos_Comprobantes where (right(imagen,3) like 'pdf' or right(imagen,3)  like 'doc%' or right(imagen,4)  like 'docx' or right(imagen,3) like 'xls' or right(imagen,4) like 'xlsx' or right(imagen,3) like 'ppt' or right(imagen,4) like 'pptx') and PagoID = "  & rs("ID"))
								
								while not rsCoA.eof%>							
									<div ><a href="upload/Comprobantes/<%=rsCoA("Imagen")%>" target="_blank"><%=rsCoA("Imagen")%></a><br></div>
								<%rsCoA.movenext
								wend%>
							</div>						
						<%end if%>		
					</div><!-- /.box-header -->
				<%else
					if rs("EstadoID")=3 then %>
						<div class="box-body body-form">
						  

							<h2 class="lead">Subir depósito</h2>

							<!-- The file upload form used as target for the file upload widget -->
							<%
							''Por parametro se pasa 
							''Carpeta donde se guarda la imagen y sus versiones, (si no existe se crea en el momento): data-file-set-type=""  
							''Tabla de la DDBB en donde se debe guardar: data-file-db-table="" 
							''ID de referencia para el grabado en DDBB: data-file-db-id=""
							%>
							<form class="js--fileupload" data-file-set-type="comprobantes" data-file-db-table="pagos" data-file-db-id="<%=rs("ID")%>" method="POST" enctype="multipart/form-data">
								<!-- Redirect browsers with JavaScript disabled to the origin page -->
								<noscript><input type="hidden" name="redirect" value="https://blueimp.github.io/jQuery-File-Upload/"></noscript>
								<!-- The fileupload-buttonbar contains buttons to add/delete files and start/cancel the upload -->
								<div class="fileupload-buttonbar">
									<div>
										<!-- The fileinput-button span is used to style the file input field as button -->
										<span class="btn btn-success fileinput-button">
												<i class="glyphicon glyphicon-plus"></i>
												<span>Agregar archivos...</span>
												<input type="file" name="files[]" multiple>
										</span>
										<button type="submit" class="btn btn-primary start">
												<i class="glyphicon glyphicon-upload"></i>
												<span>Iniciar subida</span>
										</button>
										<button type="reset" class="btn btn-warning cancel">
												<i class="glyphicon glyphicon-ban-circle"></i>
												<span>Cancelar subida</span>
										</button>
										<button type="button" class="btn btn-danger delete temp-display-none">
												<i class="glyphicon glyphicon-trash"></i>
												<span>Borrar</span>
										</button>
										<input type="checkbox" class="toggle temp-display-none">
										<!-- The global file processing state -->
										<span class="fileupload-process"></span>
									</div>
									<!-- The global progress state -->
									<div class="fileupload-progress fade">
											<!-- The global progress bar -->
											<div class="progress progress-striped active" role="progressbar" aria-valuemin="0" aria-valuemax="100">
													<div class="progress-bar progress-bar-success" style="width:0%;"></div>
											</div>
											<!-- The extended global progress state -->
											<div class="progress-extended">&nbsp;</div>
									</div>
								</div>

								<div class="js--drag-zone drag-and-drop-zone">
									<div>
										Puede soltar los archivos aqu&iacute; para cargarlos.
									</div>
								</div>
								
								<div class="fileupload-buttonbar">
									<div>
										<!-- The table listing the files available for upload/download -->
										<table role="presentation" class="table table-striped"><tbody class="files"></tbody></table>
									</div>
								</div>
							</form>

							
							<form role="form" method="post" id="subirComprobante">
								<input type="hidden" name="QueCarga" value="Comprobante">
								<input type="hidden" name="PagoID" value="<%=rs("ID")%>">
								<input type="hidden" name="CodigoReserva" value="<%=rs("CodigoReserva")%>">
								
								<div class="row fileupload-buttonbar">
									<div class="col-lg-12">
										<button type="submit" class="btn btn-primary btn-custom-rss" disabled="disabled">
												<span>Confirmar</span>
										</button>
									</div>
								</div>					
							</form>	
						</div><!-- /.box-body -->	
					<%end if%>
				<%end if%>
				<!-- The blueimp Gallery widget -->
				<div id="blueimp-gallery" class="blueimp-gallery blueimp-gallery-controls" data-filter=":even">
					<div class="slides"></div>
					<h3 class="title"></h3>
					<a class="prev">‹</a>
					<a class="next">›</a>
					<a class="close">×</a>
					<a class="play-pause"></a>
					<ol class="indicator"></ol>
				</div>
				<!-- /The blueimp Gallery widget -->
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->		
	  </div>   <!-- /.row -->
	</section><!-- /.content -->
</div><!-- /.content-wrapper -->