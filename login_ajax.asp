<!-- #include file="includes/totp.asp" -->
<!-- #include file="includes/login_session.asp" -->
<!-- #include file="includes/recordar.asp" -->
<%
'==============================================================================
' Login - paso 1: usuario y contraseña
' Respuestas:
'   ok / okteco / oksanta / okpga -> sesión iniciada (sin 2FA disponible)
'   2fa        -> credenciales OK, falta el código del autenticador
'   2fa_setup  -> credenciales OK, el usuario debe vincular su autenticador
'   error      -> datos incorrectos
'==============================================================================
Response.AddHeader "Cache-Control", "no-store, no-cache, must-revalidate"

Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

rw = "error"

if Request.ServerVariables("REQUEST_METHOD") = "POST" then

	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = Application("String")
	conn.open

	sSql = "select * from usuarios where email = '" & noErrorSQL(request.form("email")) & "' and password = '" & noErrorSQL(request.form("password")) & "' and estado=1"
	set rs = conn.execute(sSql)

	if not rs.eof then

		' Cualquier sesión anterior queda invalidada hasta completar el login
		session("log") = false
		TOTP_LimpiarPendiente()
		recordar = (request.form("recordar") = "1")

		if TOTP_Disponible(rs) and (TOTP_UsuarioActivo(rs) or TOTP_OBLIGATORIO) then
			session("2FA_UID") = rs("UsuarioID")
			session("2FA_INICIO") = Now()
			session("2FA_INTENTOS") = 0
			session("2FA_LAT") = request.form("urs_lat")
			session("2FA_LON") = request.form("urs_lon")
			session("2FA_RECORDAR") = recordar

			if TOTP_UsuarioActivo(rs) then
				rw = "2fa"
			else
				rw = "2fa_setup"
			end if
		else
			' Base sin columnas de 2FA o 2FA opcional y no activado: login directo
			rw = CompletarLogin(rs, conn, request.form("urs_lat"), request.form("urs_lon"))
			if recordar then
				REC_Borrar conn
				REC_Crear conn, rs("UsuarioID")
			else
				REC_Borrar conn
			end if
		end if
	end if

	rs.close : set rs = nothing
	conn.close : set conn = nothing
end if

Response.Clear
Response.Write rw
%>
