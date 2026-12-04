<%
'==============================================================================
' CoordInt - Arma la sesión del usuario una vez validadas las credenciales
' (y, si corresponde, el código del autenticador).
' Devuelve el código que el front usa para redirigir: ok / okteco / oksanta / okpga
' Es la misma lógica que antes estaba dentro de login_ajax.asp.
'==============================================================================
Function CompletarLogin(rs, conn, lat, lon)
	Dim rw, Cmd

	session("log") = true

	session("UsuarioID") = rs("UsuarioID")

	session("Cliente_Master") = False
	if rs("master") then session("Cliente_Master") = True

	session("Cliente_AsignadorExterno") = False
	if rs("AsignadorExterno") then session("Cliente_AsignadorExterno") = True

	session("Habilitado_Santander") = False
	if rs("Santander") then session("Habilitado_Santander") = True
	session("Habilitado_Recupero") = False
	if rs("Recupero") then session("Habilitado_Recupero") = True
	session("Habilitado_OperaClientePGA") = False
	if rs("operaCliente") then session("Habilitado_OperaClientePGA") = True

	session("Habilitado_OperaClienteEventual") = False
	if rs("operaEventuales") then session("Habilitado_OperaClienteEventual") = True

	session("EsOperador") = true

	session("SessionID") = session.SessionID

	session("Cliente_Nombre") = rs("Nombre") & " <br> " & rs("apellido")
	session("Cliente_Empresa") = "SERVICIOINMEDIATO"
	session("Cliente_Email") = rs("email")
	session("Cliente_RazonSocial") = "SERVICIOINMEDIATO"

	session("Cliente_Codigo_Empresa") = rs("Empresa")

	if lon <> "" and lat <> "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "PosicionUsuario_Ingreso"
		Cmd.CommandType = 4
		Cmd.parameters.refresh
		Cmd(1) = session("UsuarioID")
		Cmd(2) = lat
		Cmd(3) = lon
		Cmd(4) = 1
		Cmd.execute , , 128
		Set Cmd = Nothing
	end if

	if session("UsuarioID") = 1149 then
		conn.execute("insert into LogAccesoNaranja(usuarioid,request) values(" & session("UsuarioID") & ",'Acceso al sistema')")
	end if

	rw = "ok"
	if session("Cliente_Codigo_Empresa") = "TECO" then rw = "okteco"
	if session("Cliente_Codigo_Empresa") = "SANTANDER" then rw = "oksanta"
	if session("Cliente_Codigo_Empresa") = "NEWPGA" then rw = "okpga"

	session("ML_Code") = ""

	CompletarLogin = rw
End Function
%>
