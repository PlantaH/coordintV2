<!-- #include file="includes/totp.asp" -->
<!-- #include file="includes/login_session.asp" -->
<!-- #include file="includes/recordar.asp" -->
<%
'==============================================================================
' Login - paso 2: autenticador (TOTP)
' POST accion=setup             -> genera secreto + URI para el QR (sólo si el
'                                  usuario todavía no vinculó un autenticador)
' POST accion=verificar&codigo= -> valida el código; si es correcto inicia sesión
' Respuesta JSON: {"estado": "...", ...}
'==============================================================================
Response.ContentType = "application/json"
Response.Charset = "utf-8"
Response.AddHeader "Cache-Control", "no-store, no-cache, must-revalidate"

Function JS(s)
	Dim r
	r = "" & s
	r = Replace(r, "\", "\\")
	r = Replace(r, """", "\""")
	r = Replace(r, vbCr, "\r")
	r = Replace(r, vbLf, "\n")
	r = Replace(r, "<", "<")
	JS = """" & r & """"
End Function

Sub Salir(json)
	Response.Clear
	Response.Write json
	Response.End
End Sub

if Request.ServerVariables("REQUEST_METHOD") <> "POST" then Salir "{""estado"":""error""}"

uid = session("2FA_UID")
if IsEmpty(uid) or "" & uid = "" then Salir "{""estado"":""expirado""}"

if DateDiff("s", session("2FA_INICIO"), Now()) > TOTP_VENCE_SEG then
	TOTP_LimpiarPendiente()
	Salir "{""estado"":""expirado""}"
end if

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

set rs = conn.execute("select * from usuarios where UsuarioID = " & CLng(uid) & " and estado=1")
if rs.eof then
	TOTP_LimpiarPendiente()
	Salir "{""estado"":""expirado""}"
end if

usuarioActivo = TOTP_UsuarioActivo(rs)
tieneUltimoPaso = TOTP_CampoExiste(rs, "TotpLastStep")

Select Case Request.Form("accion")

	Case "setup"
		if usuarioActivo then Salir "{""estado"":""ya_activo""}"
		if "" & session("2FA_SECRETO_NUEVO") = "" then session("2FA_SECRETO_NUEVO") = TOTP_GenerarSecreto()
		secreto = session("2FA_SECRETO_NUEVO")
		Salir "{""estado"":""setup""" & _
			",""secreto"":" & JS(TOTP_Formatear(secreto)) & _
			",""uri"":" & JS(TOTP_UriOtpauth(secreto, rs("email"), TOTP_EMISOR)) & _
			",""cuenta"":" & JS(rs("email")) & _
			",""emisor"":" & JS(TOTP_EMISOR) & "}"

	Case "verificar"
		intentos = CInt("0" & session("2FA_INTENTOS")) + 1
		session("2FA_INTENTOS") = intentos
		if intentos > TOTP_MAX_INTENTOS then
			TOTP_LimpiarPendiente()
			Salir "{""estado"":""bloqueado""}"
		end if

		if usuarioActivo then
			secreto = "" & rs("TotpSecret")
			ultimoPaso = -1
			if tieneUltimoPaso then
				if not IsNull(rs("TotpLastStep")) then ultimoPaso = rs("TotpLastStep")
			end if
		else
			secreto = "" & session("2FA_SECRETO_NUEVO")
			ultimoPaso = -1
			if secreto = "" then Salir "{""estado"":""expirado""}"
		end if

		paso = TOTP_Verificar(secreto, "" & Request.Form("codigo"), ultimoPaso)

		if paso < 0 then
			Salir "{""estado"":""codigo_invalido"",""restantes"":" & (TOTP_MAX_INTENTOS - intentos) & "}"
		end if

		' Código correcto: guardar secreto (alta) y/o último paso usado
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.ActiveConnection = conn
		Cmd.CommandType = 1
		if not usuarioActivo then
			if tieneUltimoPaso then
				Cmd.CommandText = "update usuarios set TotpSecret = ?, TotpEnabled = 1, TotpLastStep = ? where UsuarioID = ?"
				Cmd.Parameters.Append Cmd.CreateParameter("s", 200, 1, 64, secreto)
				Cmd.Parameters.Append Cmd.CreateParameter("p", 20, 1, , paso)
			else
				Cmd.CommandText = "update usuarios set TotpSecret = ?, TotpEnabled = 1 where UsuarioID = ?"
				Cmd.Parameters.Append Cmd.CreateParameter("s", 200, 1, 64, secreto)
			end if
		else
			Cmd.CommandText = "update usuarios set TotpLastStep = ? where UsuarioID = ?"
			Cmd.Parameters.Append Cmd.CreateParameter("p", 20, 1, , paso)
		end if
		if usuarioActivo and not tieneUltimoPaso then
			' nada que actualizar
		else
			Cmd.Parameters.Append Cmd.CreateParameter("u", 3, 1, , CLng(uid))
			Cmd.Execute , , 128
		end if
		Set Cmd = Nothing
		if not usuarioActivo and TOTP_CampoExiste(rs, "TotpActivado") then
			conn.execute "update usuarios set TotpActivado = getdate() where UsuarioID = " & CLng(uid), , 128
		end if

		lat = session("2FA_LAT")
		lon = session("2FA_LON")
		recordar = (session("2FA_RECORDAR") = True)
		TOTP_LimpiarPendiente()

		destino = CompletarLogin(rs, conn, lat, lon)
		REC_Borrar conn
		estadoRec = "no-pedido"
		if recordar then estadoRec = REC_Crear(conn, CLng(uid))
		Salir "{""estado"":""ok"",""destino"":" & JS(destino) & ",""nuevo"":" & LCase(CStr(not usuarioActivo)) & ",""recordar"":" & JS(estadoRec) & "}"

	Case Else
		Salir "{""estado"":""error""}"
End Select
%>
