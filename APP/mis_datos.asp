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

  <main>
    <h2 style="margin-bottom: 16px; font-size: 1.5rem;">Mis Datos</h2>

    <div class="card" style="max-width: 600px; margin: 0 auto; border-top: 4px solid #f59e0b;">
      <form id="profileForm">
        <div class="form-group">
          <label>Nombre de la empresa: 👤</label>
          <input type="text" id="nombre" value="Martin">
        </div>

        <div class="form-group">
          <label>Apellido: 👤</label>
          <input type="text" id="apellido" value="Lomazzo">
        </div>

        <div class="form-group">
          <label>Email: 👤</label>
          <input type="email" id="email" value="mlomazzo@coordint.com">
        </div>

        <div class="form-group">
          <label>Teléfono: 📱</label>
          <input type="text" id="telefono" value="1124593204">
        </div>

        <div class="form-group">
          <label>Contraseña: 🔒</label>
          <input type="password" id="pass" value="••••••••">
        </div>

        <div class="form-group">
          <label>Confirmar contraseña: 🔒</label>
          <input type="password" id="confirmPass" value="••••••••">
        </div>

        <button type="submit" class="btn btn-primary btn-full">Guardar</button>
      </form>
    </div>
  </main>

</body>
</html>