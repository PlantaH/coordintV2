<!-- #include file="includes/conn.asp" -->
<%
rw =  "error"

set es = conn.execute("select * from clientes where usuario='" & request("Email") & "' and clave='" & request("password") & "'")
		
if es.eof then
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Front_Clientes_Alta"
	Cmd.CommandType = 4
						
	Cmd.parameters.refresh
			
	Cmd(1) = request("Nombre")
	Cmd(2) = request("RazonSocial")
	Cmd(3) = request("Email")
	Cmd(4) = request("PaginaTurismo")
	Cmd(5) = request("PaisID")
	Cmd(6) = request("Email")
	Cmd(7) = request("password")
	Cmd(8) = request("Contacto")
	Cmd(9) = request("Telefono")
	Cmd(10) = request("Mensajeria")
	Cmd(11) = request("DatosConexion")
																	
	Cmd.execute,,adexecutenorecords	
	
	rw =  "ok"
	 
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
	bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_titulo"">Alta de operador</td>"
	bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_fecha"">" & FechaHoy() & "</td>"
	bodyHTML = bodyHTML & chr(10) & "</tr>"
	bodyHTML = bodyHTML & chr(10) & "<tr>"
	bodyHTML = bodyHTML & chr(10) & "<td class=""rss_mail_data"" colspan=""2"">"
	bodyHTML = bodyHTML & chr(10) & "<p class=""rss_mail_tipo"">Empresa que solicita</p>"
	bodyHTML = bodyHTML & chr(10) & "<ul class=""rss_mail_ul"">"
	bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Nombre de la empresa:&nbsp;<strong>" & toXHTML(request("Nombre")) & "</strong></li>"
	bodyHTML = bodyHTML & chr(10) & "<li class=""rss_mail_desc"">Razon social:&nbsp;<strong>" & toXHTML(request("RazonSocial")) & "</strong></li>"		
	bodyHTML = bodyHTML & chr(10) & "</ul>"
	bodyHTML = bodyHTML & chr(10) & "</td>"
	bodyHTML = bodyHTML & chr(10) & "</tr>"
	bodyHTML = bodyHTML & chr(10) & "</table>"
	bodyHTML = bodyHTML & chr(10) & "</div>"
	'''''''''''''''''''''''''''''''''''''''
		
	Dim sEmailHotel, envioemailHotel
	set sEmailHotel = server.createobject("RSS_Email.RSS_Email")		
	sEmailHotel.DataSMTP Application("RSS_ServerAddres"),Application("Sender"), Application("SenderName") , Application("RSS_Usuario"), Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL")
	sEmailHotel.Asunto =  "Alta de operador en la web"
	sEmailHotel.Cuerpo  = bodyHTML
	
	sEmailHotel.AddDestinatario cstr(Application("AddRecipient"))
	
	'envioemailHotel=sEmailHotel.Enviar()	
	Set sEmailHotel = Nothing
	
else
	rw =  "error"
end if

Response.Write rw
%>