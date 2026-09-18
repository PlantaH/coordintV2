<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Depósito para acreditar
		<!--<small>advanced tables</small>-->
	  </h1>
	  <!-- #include file="Saldo.asp" -->
	</section>

	<!-- Main content -->
	<%
	
	set rsHayPedido = conn.execute("select * from Pedidos_Depositos where ClienteID="&session("ClienteID")&" and Realizado=0")
	
	if rsHayPedido.eof then
		MsjHotel = ""
		MsjPago = ""
		if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="PedidoDeposito" then
			
			conn.execute("insert into Pedidos_Depositos (ClienteID,MonedaID,Monto,Comprobante) values ("&session("ClienteID")&","&request("MonedaID")&","&request("Monto")&",'"&request("storageDataUpload")&"')")
			
			MsjPedidoDeposito = "El pedido de depósito para acreditar en su cuenta se ha generado de manera exitosa. El mismo sera procesado y en breve podra contar con el nuevo saldo."
			
			set rsMo = conn.execute("select moneda from monedas where ID = "& request("MonedaID"))
			
			Moneda = rsMo("Moneda")
			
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
			bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_titulo"">Nuevo pedido de depósito para acreditar</td>"
			bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_fecha"">" & FechaHoy() & "</td>"
			bodyHTML = bodyHTML & chr(10) & "</tr>"
			bodyHTML = bodyHTML & chr(10) & "<tr>"
			bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_data"" colspan=""2"">"
			bodyHTML = bodyHTML & chr(10) & "<p class=""rss_mail_tipo"">Datos del pedido</p>"
			bodyHTML = bodyHTML & chr(10) & "<ul class=""rss_mail_ul"">"
			bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Operador:&nbsp;<strong>" & toXHTML(session("Cliente_Nombre")) & "</strong></li>"		
			bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Monto:&nbsp;<strong>"&Moneda &" " & toXHTML(request("Monto")) & "</strong></li>"		
			bodyHTML = bodyHTML & chr(10) & "</ul>"
			bodyHTML = bodyHTML & chr(10) & "</td>"
			bodyHTML = bodyHTML & chr(10) & "</tr>"
			bodyHTML = bodyHTML & chr(10) & "</table>"
			bodyHTML = bodyHTML & chr(10) & "</div>"
			'''''''''''''''''''''''''''''''''''''''
				
			Dim sEmail, envioemail
			set sEmail = server.createobject("RSS_Email.RSS_Email")		
			sEmail.DataSMTP Application("RSS_ServerAddres"),Application("Sender"), Application("SenderName") , Application("RSS_Usuario"), Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL")
			sEmail.Asunto =  "Nuevo pedido de deposito"
			sEmail.Cuerpo  = bodyHTML
			
			sEmail.AddDestinatario cstr(Application("AddRecipient"))
			
			'envioemail = sEmail.Enviar()	
			Set sEmail = Nothing
			
		end if%>
		
		<section class="content">
		  <div class="row">
			<%if MsjPedidoDeposito<>"" then%>
				<div class="col-xs-12 col-lg-12">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<div class="box-header">
					  <h3 class="box-title"><%=MsjPedidoDeposito%></h3>			  
					</div><!-- /.box-header -->
				  </div>
				</div>
			<%else%>
				<div class="col-xs-12 col-lg-4">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<div class="box-body body-form">
					  <form role="form"  method="post" id="formPago">
							<input type="hidden" name="QueCarga" value="PedidoDeposito">
							<input type="hidden" name="storageDataUpload" id="storageDataUpload" value="">

							<!-- select -->
							<div class="form-group">
								<label>Monto</label>
								<div class="row">
									<div class="col-xs-5 col-sm-4">
										<select name="MonedaID" id="MonedaID" class="form-control">
											<%set mo=conn.execute("select * from Monedas where ID=2 order by Moneda")
											while not mo.eof%>
												<option value="<%=mo("ID")%>" <%if mo("ID")=cint(MonedaID) then response.write "selected"%>><%=mo("Moneda")%></option>
											<%mo.movenext
											wend%>
										</select>
									</div>
									<div class="col-xs-7 col-sm-8">
										<input type="text" class="form-control" name="Monto" id="Monto"  required data-bv-notempty-message="El monto es requerido" onkeypress="return isNumberKey(event)" placeholder="Ingrese el monto" />
									</div>
								</div>
							</div>
							<!-- select -->
							
							<div class="box-footer">
								<button type="submit" class="btn btn-primary">Generar Pedido</button>
							</div>
					  </form>
					</div><!-- /.box-body -->		
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
			<%end if%>
			<%if MsjPedidoDeposito="" then%>
				<div class="col-xs-12 col-lg-8">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
						<div class="box-body body-form">
							<h2 class="lead">Subir depósito</h2>

							<!-- The file upload form used as target for the file upload widget -->
							<%
							''Por parametro se pasa 
							''Carpeta donde se guarda la imagen y sus versiones, (si no existe se crea en el momento): data-file-set-type=""  
							''Tabla de la DDBB en donde se debe guardar: data-file-db-table="" 
							''ID de referencia para el grabado en DDBB: data-file-db-id=""
							%>
							<form class="js--fileupload" data-file-set-type="depositos_acreditar" method="POST" enctype="multipart/form-data">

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
						</div><!-- /.box-body -->
				  </div>
				</div>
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

		  </div>   <!-- /.row -->
		<!--</section>--><!-- /.content -->
	<%else%>
		<section class="content">
			<div class="row">			
				<div class="col-xs-12 col-lg-12">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<div class="box-header">
					  <h3 class="box-title">Su cuenta registra un pedido de depósito para acreditar sin realizar. Aguarde hasta que el mismo este acreditado para poder realizar un nuevo pedido.</h3>			  
					</div><!-- /.box-header -->
				  </div>
				</div>
			</div>
		<!--</section>-->
	<%end if%>
	
	<!-- #include file="Listado_Depositos_Acreditar.asp" -->
	</section>
</div><!-- /.content-wrapper -->