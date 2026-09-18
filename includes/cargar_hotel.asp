<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Generar Hotel
		<!--<small>advanced tables</small>-->
	  </h1>
	 <!-- #include file="Saldo.asp" -->
	</section>

	<!-- Main content -->
	<%
	MsjHotel = ""
	MsjPago = ""
	if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("QueCarga")="Hotel"  then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "HOT_Hoteles_Alta"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		
		Cmd(1) = request("Hotel_Nombre")
		Cmd(2) = request("Hotel_Direccion")
		Cmd(3) = request("Hotel_Ciudad")
		Cmd(4) = ""'request("Banco")
		Cmd(5) = ""'request("Sucursal")
		Cmd(6) = ""'request("RazonSocial")
		Cmd(7) = ""'request("CUIT")
		Cmd(8) = ""'request("TipoCuenta")
		Cmd(9) = ""'request("NumCuenta")
		Cmd(10) = ""'request("CBU")
		Cmd(11) = ""'request("Alias")
		Cmd(12) = ""'request("Observaciones")
		Cmd(13) = 0'Habilitado
		Cmd(14) = request("PaisID")
		Cmd(15) = ""'request("Usuario")
		Cmd(16) = ""'request("Pass")
		Cmd(17) = 0'HabilitadoAcceso
		
		Cmd.Execute , , adExecuteNoRecords
		
		MsjHotel="Se ha dado de alta el hotel, en breve nos comunicaremos para avisarle cuando puede utilizarlo."
		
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
		bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_titulo"">Alta de Hotel</td>"
		bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_fecha"">" & FechaHoy() & "</td>"
		bodyHTML = bodyHTML & chr(10) & "</tr>"
		bodyHTML = bodyHTML & chr(10) & "<tr>"
		bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_data"" colspan=""2"">"
		bodyHTML = bodyHTML & chr(10) & "<p class=""rss_mail_tipo"">Hotel Solicitado</p>"
		bodyHTML = bodyHTML & chr(10) & "<ul class=""rss_mail_ul"">"
		bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Hotel:&nbsp;<strong>" & toXHTML(request("Hotel_Nombre")) & "</strong></li>"
		bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Operador:&nbsp;<strong>" & toXHTML(session("Cliente_Nombre")) & "</strong></li>"		
		bodyHTML = bodyHTML & chr(10) & "</ul>"
		bodyHTML = bodyHTML & chr(10) & "</td>"
		bodyHTML = bodyHTML & chr(10) & "</tr>"
		bodyHTML = bodyHTML & chr(10) & "</table>"
		bodyHTML = bodyHTML & chr(10) & "</div>"
		'''''''''''''''''''''''''''''''''''''''
			
		Dim sEmailHotel, envioemailHotel
		set sEmailHotel = server.createobject("RSS_Email.RSS_Email")		
		sEmailHotel.DataSMTP Application("RSS_ServerAddres"),Application("Sender"), Application("SenderName") , Application("RSS_Usuario"), Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL")
		sEmailHotel.Asunto =  "Alta de hotel en la web"
		sEmailHotel.Cuerpo  = bodyHTML
		
		sEmailHotel.AddDestinatario cstr(Application("AddRecipient"))
		
		'envioemailHotel=sEmailHotel.Enviar()	
		Set sEmailHotel = Nothing
	end if
	
	%>
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-12">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<div class="box-header">
			  <%if MsjHotel<>"" then%>
				<h3 class="box-title"><%=MsjHotel%></h3>
				<div class="box-footer">
					<button type="button" class="btn btn-primary pull-right" onclick="window.location='./'">continuar</button>
				</div>
			  <%end if%>
			</div><!-- /.box-header -->
			<%if MsjHotel="" then%>
				<div class="box-body body-form">
				  <form role="form" method="post" id="formHotel">
					<input type="hidden" name="QueCarga" value="Hotel">
					<div class="form-group">
					  <label>Nombre</label>
					  <input type="text" class="form-control" name="Hotel_Nombre" id="Hotel_Nombre" maxlength="500" placeholder="ingrese el nombre del hotel ..." required data-bv-notempty-message="El nombre del hotel es requerido"/>
					</div>
					<!-- select -->
					<div class="form-group">
					  <label>Pa&iacute;s</label>
					  <select name="PaisID" id="PaisID" class="form-control">
						<%set pa=conn.execute("select * from paises where habilitado=1 and paisID<>"&session("Cliente_PaisID")&" order by paisID")
						while not pa.eof%>
							<option value="<%=pa("PaisID")%>" <%if pa("PaisID")=cint(PaisID) then response.write "selected"%>><%=pa("Pais")%></option>
						<%pa.movenext
						wend%>
						</select>
					</div>				
					<!-- text input -->
					<div class="form-group">
					  <label>Ciudad</label>
					  <input type="text" class="form-control" name="Hotel_Ciudad" id="Hotel_Ciudad" maxlength="150" placeholder="ingrese la ciudad del hotel ..." required data-bv-notempty-message="La ciudad del hotel es requerida"/>
					</div>
					<div class="form-group">
					  <label>Dirección</label>
					  <input type="text" class="form-control" name="Hotel_Direccion" id="Hotel_Direccion" maxlength="500" placeholder="ingrese la dirección del hotel ..." required data-bv-notempty-message="La dirección del hotel es requerida" />
					</div>
					<div class="box-footer">
						<button type="submit" class="btn btn-primary">Generar Hotel</button>
					</div>
				  </form>			  
				</div><!-- /.box-body -->
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->
	  </div>   <!-- /.row -->
	</section><!-- /.content -->
</div><!-- /.content-wrapper -->