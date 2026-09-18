<!-- #include file="includes/conn.asp" -->
<%
rw =  "error"
set rs = conn.execute("select * from hoteles where borrado=0 and habilitado=1 and Usuario = '" & noErrorSQL(request("email")) & "'")

if not rs.eof then

	Dim sEmailHotel, envioemailHotel
	set sEmailHotel = server.createobject("RSS_Email.RSS_Email")		
	sEmailHotel.DataSMTP Application("RSS_ServerAddres"),Application("Sender"), Application("SenderName") , Application("RSS_Usuario"), Application("RSS_Password"), Application("RSS_Puerto"), Application("RSS_SSL")
	sEmailHotel.Asunto =  "Recuperación de contraseña"
	sEmailHotel.Cuerpo  = GetHTML(URL_EIP & "olvido_mail/html.asp" & "?rNombre=" & rs("nombre") & "&rUsuario=" & rs("usuario") & "&rClave=" & rs("pass"))
	
	sEmailHotel.AddDestinatario cstr(request("email"))
	
	envioemailHotel=sEmailHotel.Enviar()
    Set sEmailHotel = Nothing
	
	rw = "ok"

end if

Response.Write rw
%>