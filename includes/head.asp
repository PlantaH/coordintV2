<!-- #include file="conn.asp" -->
<!-- #include file="totp.asp" -->
<!-- #include file="login_session.asp" -->
<!-- #include file="recordar.asp" -->
<% 
' Sesión vencida pero el usuario eligió "mantener la sesión iniciada": se restaura
if not session("log") then
	if "" & Request.Cookies(REC_COOKIE) <> "" then Call REC_Restaurar(conn)
end if
versionNoCache = "0.0.9"




if session("EsOperador") then
	EsOperador = true
	'if isEmpty(session("ClienteID")) or len(trim(session("ClienteID")))=0 then response.redirect Application("Dominio") & "login/"
end if

Dim logueado, titulo

 
if session("log") then logueado=true
%>
        <meta charset="UTF-8">
        <title><%=Application("SITE_NAME")%></title>
        
        <base href="<%=Application("URL_BASE")%>">
        
        <meta content='width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no' name='viewport'>
        <!-- Bootstrap 3.3.2 -->
        <!-- <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css" /> -->

        <!-- Bootstrap 3.3.7 -->
        <link href="bootstrap/3.3.7/bootstrap.min.css" rel="stylesheet" type="text/css" /> 

        <!-- FontAwesome 4.3.0 -->
        <!--<link href="bootstrap/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />-->
        
        <!-- FontAwesome 4.7.0 -->
        <link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

		<!-- VanillaUpload 0.0.1 -->
		<link rel="stylesheet" type="text/css" href="Upload_New/css/bootstrap/style.css">
		<script src="Upload_New/js/uploadNew.js?v=0.0.5"></script>
		
        <!-- Ionicons 2.0.0 -->
        <!--<link href="http://code.ionicframework.com/ionicons/2.0.0/css/ionicons.min.css" rel="stylesheet" type="text/css" />-->

        <!-- CSS Autocomplete -->
        <link rel="stylesheet" href="plugins/easy-autocomplete/easy-autocomplete.min.css"> 
	
	 
		 
