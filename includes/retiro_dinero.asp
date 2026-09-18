

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Retiro de dinero
            <!--<small>advanced tables</small>-->
          </h1>
          <!-- #include file="Saldo.asp" -->
        </section>

        <!-- Main content -->
		<%		
		set rsHayPedido = conn.execute("select * from Retiro_Dinero where ClienteID="&session("ClienteID")&" and Realizado=0")
	
		if rsHayPedido.eof then
		
			MsjHotel = ""
			MsjPago = ""
			if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="PedidoDeposito" then
				
				
				if not session("CancelarF5_Requerimiento") then
				
					session("CancelarF5_Requerimiento") = true
					
					conn.execute("insert into Retiro_Dinero (ClienteID,MonedaID,Monto,DatosBancarios) values ("&session("ClienteID")&","&request("MonedaID")&","&request("Monto")&",'"&request("DatosBancarios")&"')")
					
					MsjPedidoDeposito = "El pedido de retiro de dinero se ha generado de manera exitosa. El mismo sera procesado y en breve nos comunicaremos."
					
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
					bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_titulo"">Nuevo retiro de dinero</td>"
					bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_fecha"">" & FechaHoy() & "</td>"
					bodyHTML = bodyHTML & chr(10) & "</tr>"
					bodyHTML = bodyHTML & chr(10) & "<tr>"
					bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_data"" colspan=""2"">"
					bodyHTML = bodyHTML & chr(10) & "<p class=""rss_mail_tipo"">Datos del retiro</p>"
					bodyHTML = bodyHTML & chr(10) & "<ul class=""rss_mail_ul"">"
					bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Operador:&nbsp;<strong>" & toXHTML(session("Cliente_Nombre")) & "</strong></li>"		
					bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Monto:&nbsp;<strong>"&Moneda &" " & toXHTML(request("Monto")) & "</strong></li>"		
					bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Datos Bancarios:&nbsp;<strong>"& toXHTML(request("DatosBancarios")) & "</strong></li>"		
					bodyHTML = bodyHTML & chr(10) & "</ul>"
					bodyHTML = bodyHTML & chr(10) & "</td>"
					bodyHTML = bodyHTML & chr(10) & "</tr>"
					bodyHTML = bodyHTML & chr(10) & "</table>"
					bodyHTML = bodyHTML & chr(10) & "</div>"
					'''''''''''''''''''''''''''''''''''''''
						
					Dim sEmail, envioemail
					set sEmail = server.createobject("RSS_Email.RSS_Email")		
					sEmail.DataSMTP Application("RSS_ServerAddres"),Application("Sender"), Application("SenderName") , Application("RSS_Usuario"), Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL")
					sEmail.Asunto =  "Nuevo pedido de retiro de dinero"
					sEmail.Cuerpo  = bodyHTML
					
					sEmail.AddDestinatario cstr(Application("AddRecipient"))
					
					'envioemail = sEmail.Enviar()	
					Set sEmail = Nothing
				else
					session("CancelarF5_Requerimiento") = false
					response.redirect "/deposito-para-terceros/"
				end if
			
			end if
			
		%>
		
			<section class="content">
			  <div class="row">
				<div class="col-xs-12 col-lg-12">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<%if MsjPedidoDeposito<>"" then%>
						<div class="box-header">
						  <h3 class="box-title"><%=MsjPedidoDeposito%></h3>			  
						</div><!-- /.box-header -->
					<%else%>
						<div class="box-body body-form">
						  <form role="form"  method="post" id="formPago">
							<input type="hidden" name="QueCarga" value="PedidoDeposito">
							
							<!-- select -->
							<div class="form-group">
							  <label>Monto</label>
								<div class="row">
									<div class="col-xs-5 col-sm-2">
										<select name="MonedaID" id="MonedaID" class="form-control">
											<%set mo=conn.execute("select * from Monedas where ID=2 order by Moneda")
											while not mo.eof%>
												<option value="<%=mo("ID")%>" <%if mo("ID")=cint(MonedaID) then response.write "selected"%>><%=mo("Moneda")%></option>
											<%mo.movenext
											wend%>
										</select>
									</div>
									<div class="col-xs-7 col-sm-10">
									<input type="text" class="form-control" name="Monto" id="Monto"  required data-bv-notempty-message="El monto es requerido" onkeypress="return isNumberKey(event)" placeholder="Ingrese el monto" />
									</div>
								</div>
							</div>
							<!-- select -->
							<div class="form-group">
							  <label>Datos bancarios</label>
							  <textarea class="form-control" rows="3" id="DatosBancarios" name="DatosBancarios" placeholder="ingrese los datos de su cuenta"></textarea>
							</div>
							<div class="box-footer">
								<button type="submit" class="btn btn-primary">Generar Pedido</button>
							</div>
						  </form>
						</div><!-- /.box-body -->		
					<%end if%>
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			<!--</section>--><!-- /.content -->
		<%else%>
			<section class="content">
				<div class="row">			
					<div class="col-xs-12 col-lg-12">
					  <!-- general form elements disabled -->
					  <div class="box box-warning">
						<div class="box-header">
						  <h3 class="box-title">Su cuenta registra un retiro de dinero sin realizar. Aguarde hasta que el mismo este acreditado para poder realizar un nuevo pedido.</h3>			  
						</div><!-- /.box-header -->
					  </div>
					</div>
				</div>
			<!--</section>	-->
		<%end if%>
		<!-- #include file="Listado_Retiro_Dinero.asp" -->
      </div><!-- /.content-wrapper -->

