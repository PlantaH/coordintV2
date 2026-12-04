<!-- #include file="includes/totp.asp" -->
<!-- #include file="includes/login_session.asp" -->
<!-- #include file="includes/recordar.asp" -->
<%
versionNoCache = "1.0.2"
pageName = "login"

dim socket
if Request.ServerVariables("HTTPS") = "on" then
	socket = "https"
	UsarHttps = true
else
	socket = "http"
	UsarHttps = False
end if

if socket = "http" then response.redirect "https://coordint.hql.com.ar/"

session("empresa_logo") = "logo.gif"
if request("em")="teco" then session("empresa_logo") = "telecom.png"
if request("em")="santander" then session("empresa_logo") = "santander.png"
if request("em")="newpga" then session("empresa_logo") = ""

' Ya hay sesión activa, o hay una cookie válida de "mantener la sesión iniciada":
' se entra directo sin volver a pedir clave ni código del autenticador.
Function ciDestinoLogin(codigo)
	select case codigo
		case "okteco"  : ciDestinoLogin = "CONTROL_TELECOM/"
		case "oksanta" : ciDestinoLogin = "bancagestion/"
		case "okpga"   : ciDestinoLogin = "clientegestion/"
		case else      : ciDestinoLogin = "principal/NARANJA/"
	end select
End Function

if request("forzar") <> "1" then
	if session("log") = true and session("EsOperador") = true then
		Response.AddHeader "X-CI-Recordar", "sesion-activa"
		codigoEmp = "ok"
		if session("Cliente_Codigo_Empresa") = "TECO" then codigoEmp = "okteco"
		if session("Cliente_Codigo_Empresa") = "SANTANDER" then codigoEmp = "oksanta"
		if session("Cliente_Codigo_Empresa") = "NEWPGA" then codigoEmp = "okpga"
		Response.Redirect Application("URL_BASE") & ciDestinoLogin(codigoEmp)
	end if

	if "" & Request.Cookies(REC_COOKIE) <> "" then
		Set connRec = Server.CreateObject("ADODB.Connection")
		connRec.ConnectionString = Application("String")
		connRec.open
		destinoRec = REC_Restaurar(connRec)
		connRec.close : Set connRec = Nothing
		if destinoRec <> "" then
			Response.AddHeader "X-CI-Recordar", "restaurada"
			Response.Redirect Application("URL_BASE") & ciDestinoLogin(destinoRec)
		else
			Response.AddHeader "X-CI-Recordar", "cookie-rechazada"
		end if
	else
		Response.AddHeader "X-CI-Recordar", "sin-cookie"
	end if
end if

Response.AddHeader "Cache-Control", "no-store, no-cache, must-revalidate"
%>
<!DOCTYPE html>
<html lang="es">
<head>
	<meta charset="UTF-8">
	<title>Ingresar &middot; <%=Application("SITE_NAME")%></title>
	<base href="<%=Application("URL_BASE")%>">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<meta name="robots" content="noindex, nofollow">
	<meta name="theme-color" content="#13233a">

	<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
	<link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
	<link href="plugins/bootstrapValidator/css/bootstrapValidator.css" rel="stylesheet" />
	<link href="dist/css/coordint-login.css?v=<%=versionNoCache%>" rel="stylesheet" type="text/css" />
</head>

<body class="ci-auth-body">

	<!-- #include file="includes/login.asp" -->

	<script src="plugins/jQuery/jQuery-2.1.3.min.js"></script>
	<script src="bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
	<script src="plugins/bootstrapValidator/js/bootstrapValidator.js" type="text/javascript"></script>
	<script src="plugins/mainNew.js?v=<%=versionNoCache%>"></script>
	<script src="plugins/qrcode/qrcode.js?v=<%=versionNoCache%>"></script>
	<script src="plugins/login2fa.js?v=<%=versionNoCache%>"></script>

	<script>
		$(function () {
			loginAjax.init('C');
			showPasword();
			login2FA.init();
		});
	</script>
</body>
</html>
