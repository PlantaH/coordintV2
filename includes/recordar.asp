<%
'==============================================================================
' CoordInt - "Mantener la sesión iniciada" (7 días)
'
' Cookie ci_rec = <selector>-<validador> (HttpOnly, Secure, SameSite=Lax).
' En la tabla UsuariosRecordar se guarda sólo el SHA-1 del validador, nunca la
' contraseña ni el validador en claro. Al cerrar sesión se borra el token.
'
' Requiere incluir antes includes/totp.asp (usa su SHA-1) y, para restaurar la
' sesión, includes/login_session.asp (CompletarLogin).
' Si la tabla todavía no existe (SQL\Recordar_Sesion.sql sin ejecutar), todas
' las funciones fallan en silencio y el login funciona como siempre.
'==============================================================================
Const REC_COOKIE = "ci_rec"
Const REC_DIAS   = 7

Sub REC_SetCookie(valor, segundos)
	Response.AddHeader "Set-Cookie", REC_COOKIE & "=" & valor & "; Max-Age=" & segundos & "; Path=/; Secure; HttpOnly; SameSite=Lax"
End Sub

Function REC_LeerCookie(ByRef selector, ByRef validador)
	Dim v, p
	REC_LeerCookie = False
	v = "" & Request.Cookies(REC_COOKIE)
	p = InStr(v, "-")
	if p <> 17 or Len(v) <> 57 then Exit Function
	selector = Left(v, 16)
	validador = Mid(v, 18)
	if not REC_EsHex(selector) or not REC_EsHex(validador) then Exit Function
	REC_LeerCookie = True
End Function

' Crea el token y la cookie para el usuario (tras un login completo).
' Devuelve "creado" o el motivo del fallo; además lo informa en el header
' X-CI-Recordar para poder diagnosticar desde el navegador (F12 > Red).
Function REC_Crear(cn, uid)
	Dim selector, validador, hex, rr, Cmd, estado
	estado = "creado"
	On Error Resume Next

	' 1) Aleatorio criptográfico generado por SQL Server
	hex = ""
	Set rr = cn.Execute("select convert(varchar(80), CRYPT_GEN_RANDOM(28), 2) as h")
	if Err.Number = 0 then
		if not rr.eof then hex = LCase("" & rr("h"))
		rr.Close
	end if
	Set rr = Nothing
	Err.Clear

	' 2) Respaldo: GUIDs de SQL Server
	if Len(hex) < 56 then
		Set rr = cn.Execute("select lower(replace(convert(varchar(36), newid()), '-', '') + replace(convert(varchar(36), newid()), '-', '')) as h")
		if Err.Number = 0 then
			if not rr.eof then hex = "" & rr("h")
			rr.Close
		end if
		Set rr = Nothing
		Err.Clear
	end if

	' 3) Último respaldo: Scriptlet.TypeLib
	if Len(hex) < 56 then hex = REC_RandomHex(28)
	Err.Clear

	if Len(hex) < 56 or not REC_EsHex(Left(hex, 56)) then
		estado = "sin-aleatorio"
	else
		selector = Left(hex, 16)
		validador = Mid(hex, 17, 40)

		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.ActiveConnection = cn
		Cmd.CommandType = 1
		Cmd.CommandText = "insert into UsuariosRecordar (UsuarioID, Selector, ValidadorHash, Vence, UserAgent) values (?, ?, ?, DATEADD(day, " & REC_DIAS & ", GETDATE()), ?)"
		Cmd.Parameters.Append Cmd.CreateParameter("u", 3, 1, , CLng(uid))
		Cmd.Parameters.Append Cmd.CreateParameter("s", 200, 1, 16, selector)
		Cmd.Parameters.Append Cmd.CreateParameter("h", 200, 1, 40, REC_Sha1Hex(validador))
		Cmd.Parameters.Append Cmd.CreateParameter("a", 200, 1, 255, Left("" & Request.ServerVariables("HTTP_USER_AGENT"), 255))
		Cmd.Execute , , 128
		if Err.Number <> 0 then
			estado = "error-db"
		elseif Len(REC_Sha1Hex(validador)) <> 40 then
			estado = "error-hash"
		else
			REC_SetCookie selector & "-" & validador, REC_DIAS * 86400
			' limpieza de tokens vencidos
			cn.Execute "delete from UsuariosRecordar where Vence < GETDATE()", , 128
		end if
		Set Cmd = Nothing
	end if

	Err.Clear
	On Error Goto 0
	Response.AddHeader "X-CI-Recordar", estado
	REC_Crear = estado
End Function

' Borra el token de este navegador (logout o login sin "mantener sesión")
Sub REC_Borrar(cn)
	Dim selector, validador, Cmd
	On Error Resume Next
	if REC_LeerCookie(selector, validador) then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.ActiveConnection = cn
		Cmd.CommandType = 1
		Cmd.CommandText = "delete from UsuariosRecordar where Selector = ?"
		Cmd.Parameters.Append Cmd.CreateParameter("s", 200, 1, 16, selector)
		Cmd.Execute , , 128
		Set Cmd = Nothing
	end if
	if "" & Request.Cookies(REC_COOKIE) <> "" then REC_SetCookie "", 0
	Err.Clear
End Sub

' Si hay una cookie válida, rearma la sesión. Devuelve el destino
' (ok / okteco / oksanta / okpga) o "" si no se pudo.
Function REC_Restaurar(cn)
	Dim selector, validador, Cmd, r, uid, hashOk, rsU
	REC_Restaurar = ""
	if not REC_LeerCookie(selector, validador) then Exit Function

	On Error Resume Next
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.ActiveConnection = cn
	Cmd.CommandType = 1
	Cmd.CommandText = "select UsuarioID, ValidadorHash from UsuariosRecordar where Selector = ? and Vence > GETDATE()"
	Cmd.Parameters.Append Cmd.CreateParameter("s", 200, 1, 16, selector)
	Set r = Cmd.Execute
	if Err.Number <> 0 then Err.Clear : Exit Function

	if r.eof then
		r.Close
		REC_SetCookie "", 0
		Exit Function
	end if
	uid = CLng(r("UsuarioID"))
	hashOk = (LCase("" & r("ValidadorHash")) = REC_Sha1Hex(validador))
	r.Close : Set r = Nothing : Set Cmd = Nothing

	if not hashOk then
		' selector correcto con validador incorrecto: posible robo de cookie
		cn.Execute "delete from UsuariosRecordar where UsuarioID = " & uid, , 128
		REC_SetCookie "", 0
		Err.Clear
		Exit Function
	end if

	Set rsU = cn.Execute("select * from usuarios where UsuarioID = " & uid & " and estado=1")
	if Err.Number <> 0 then Err.Clear : Exit Function
	if rsU.eof then
		rsU.Close
		cn.Execute "delete from UsuariosRecordar where UsuarioID = " & uid, , 128
		REC_SetCookie "", 0
		Err.Clear
		Exit Function
	end if
	On Error Goto 0

	REC_Restaurar = CompletarLogin(rsU, cn, "", "")
	rsU.Close : Set rsU = Nothing
End Function

Function REC_EsHex(s)
	Dim i, c
	REC_EsHex = False
	if Len(s) = 0 then Exit Function
	for i = 1 to Len(s)
		c = Mid(s, i, 1)
		if InStr("0123456789abcdef", c) = 0 then Exit Function
	next
	REC_EsHex = True
End Function
%>
<script language="JScript" runat="server">
// n bytes aleatorios en hexadecimal (minúsculas), a partir de GUID v4 (CryptGenRandom)
function REC_RandomHex(n) {
	var hex = "", g, tl;
	try {
		while (hex.length < n * 2) {
			tl = Server.CreateObject("Scriptlet.TypeLib");
			g = String(tl.Guid).replace(/[^0-9A-Fa-f]/g, "");
			hex += g.substr(0, 12) + g.substr(13, 3) + g.substr(17, 15);
		}
	} catch (e) {
		return "";
	}
	return hex.substr(0, n * 2).toLowerCase();
}

// SHA-1 en hexadecimal de un texto ASCII (usa totp_sha1 de includes/totp.asp)
function REC_Sha1Hex(s) {
	s = String(s);
	var bytes = [], i, out = "", h;
	for (i = 0; i < s.length; i++) bytes.push(s.charCodeAt(i) & 0xFF);
	h = totp_sha1(bytes);
	for (i = 0; i < h.length; i++) out += (h[i] < 16 ? "0" : "") + h[i].toString(16);
	return out;
}
</script>
