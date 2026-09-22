<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <title>Coordint S.R.L.</title>
  
  <!-- Estilos del sitio -->
  <link rel="stylesheet" href="estilos.css">

  <!-- Configuración PWA / WebApp Mobile -->
  <link rel="manifest" href="manifest.json">
  <meta name="theme-color" content="#0052cc">
  
  <!-- Soporte para iOS (Safari) -->
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
  <meta name="apple-mobile-web-app-title" content="Coordint">
  <link rel="apple-touch-icon" href="https://coordint.hql.com.ar/dist/img/logo.gif?v=0.0.3">

  <!-- Registro del Service Worker -->
  <script src="pwa-init.js" defer></script>
</head>
<body>

  <!-- #include file="includes/header.asp" -->
	<!-- #include file="includes/conn.asp" -->
<%
 
table = " Solicitudes "
set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=2 and usuarioID=" & session("usuarioID") & " and historico=0")
t_enRemitente = rV("cantidad")

set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=3 and usuarioID=" & session("usuarioID")  & " and historico=0")
t_enTransito = rV("cantidad")
		
		 
		 %>
		 
  <main>
    <div style="border-bottom: 1px solid var(--border-color); padding-bottom: 8px; margin-bottom: 20px;">
      <span style="background: #e2e8f0; padding: 4px 12px; border-radius: 4px; font-weight: bold; font-size: 0.8rem;">GUIAS</span>
    </div>

    <h2 style="margin-bottom: 16px; font-size: 1.5rem;">Servicios Activos</h2>

    <div class="card" style="display: flex; justify-content: space-between; align-items: center;">
      <div>
        <h1 style="font-size: 2.8rem; color: #1e293b; line-height: 1;"><%=t_enTransito%></h1>
        <p style="color: var(--text-muted); margin-top: 4px;">En calle</p>
      </div>
      <div style="font-size: 3rem; color: #cbd5e1;">🕒</div>
    </div>

    <div>
      <a href="listado.asp" class="btn btn-full" style="background-color: #e2e8f0; color: #475569;">Ver más ➔</a>
    </div>
  </main>

</body>
</html>