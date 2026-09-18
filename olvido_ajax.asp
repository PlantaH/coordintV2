<!-- #include file="includes/conn.asp" -->
<%
rw =  "error"
''set rs = conn.execute("select * from Clientes where borrado=0 and habilitado=1 and Usuario = '" & noErrorSQL(request("usuario")) & "' and Pass = '" &  noErrorSQL(request("Clave")) & "'")

''if not rs.eof then
''	session("log")=true
	
''	session("ClienteID") = rs("ClienteID")
	
''	session("SessionID") =  session.SessionID
	
''	session("ClienteNombre") = rs("Nombre")
''	session("ClienteApellido") = rs("Apellido")
''	session("ClienteEmail") = rs("email")
''	session("ClienteTelefono") = rs("telefono")
	
    rw =  "ok"

''end if

Response.Write rw
%>