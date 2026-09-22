<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <title>Login - Coordint S.R.L.</title>
  <link rel="stylesheet" href="estilos.css">
  <link rel="manifest" href="manifest.json">
  <meta name="theme-color" content="#0052cc">
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
  <meta name="apple-mobile-web-app-title" content="Coordint">
  <link rel="apple-touch-icon" href="https://coordint.hql.com.ar/dist/img/logo.gif?v=0.0.3">
  <script src="pwa-init.js" defer></script>
  <style>
    body {
      justify-content: center;
      align-items: center;
      padding: 16px;
    }
    .login-card {
      width: 100%;
      max-width: 400px;
      text-align: center;
    }
    .login-card img {
      max-width: 180px;
      margin-bottom: 20px;
    }
  </style>
</head>
<body>

  <div class="card login-card">
    <img src="https://coordint.hql.com.ar/dist/img/logo.gif?v=0.0.3" alt="Coordint S.R.L. Correo">
    <h2 style="font-size: 1.4rem; margin-bottom: 4px;">Iniciar Sesión</h2>
    <p style="color: var(--text-muted); margin-bottom: 20px; font-size: 0.85rem;">Acceso al sistema de gestión</p>
    
    <div id="alert-msg" style="margin-bottom: 14px; font-size: 0.85rem; font-weight: 600; min-height: 20px;"></div>

    <form id="loginForm">
      <div class="form-group" style="text-align: left;">
        <label for="username">Usuario / Email</label>
        <input type="text" id="username" name="username" required placeholder="ej: email@coordint.com">
      </div>
      
      <div class="form-group" style="text-align: left;">
        <label for="password">Contraseña</label>
        <input type="password" id="password" name="password" required placeholder="••••••••">
      </div>

      <button type="submit" id="btnSubmit" class="btn btn-primary btn-full">Ingresar</button>
    </form>
  </div>

  <script>
    
    // Verificar si ya está logueado al entrar a la app
	  document.addEventListener("DOMContentLoaded", function() {
		var userDataStr = localStorage.getItem('userData');
		
		if (userDataStr) {
		  try {
			var userData = JSON.parse(userDataStr);
			// Verificar que exista el ID del usuario antes de redirigir
			if (userData && userData.id) {
			  window.location.href = 'loginasyn.asp?id=' + encodeURIComponent(userData.id);
			  return;
			}
		  } catch (e) {
			// Si los datos guardados están corruptos, se limpian
			localStorage.removeItem('userData');
		  }
		}
	  });

    document.getElementById('loginForm').addEventListener('submit', function(e) {
      e.preventDefault();
      
      var alertMsg = document.getElementById('alert-msg');
      var btnSubmit = document.getElementById('btnSubmit');
      
      var usernameVal = document.getElementById('username').value;
      var passwordVal = document.getElementById('password').value;

      alertMsg.style.color = '#0052cc';
      alertMsg.textContent = "Validando credenciales...";
      btnSubmit.disabled = true;

      var params = new URLSearchParams();
      params.append('username', usernameVal);
      params.append('password', passwordVal);

      var xhr = new XMLHttpRequest();
      xhr.open('POST', 'login_xhr.asp', true);
      xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

      xhr.onreadystatechange = function() {
        if (xhr.readyState === 4) {
          btnSubmit.disabled = false;
          
          if (xhr.status === 200) {
            try {
              var response = JSON.parse(xhr.responseText);
              
              if (response.success) {
                // Guardar la información del usuario de forma permanente en el cliente
                localStorage.setItem('userData', JSON.stringify(response.user));
                window.location.href = 'guias.asp';
              } else {
                alertMsg.style.color = '#ef4444';
                alertMsg.textContent = response.message || 'Credenciales inválidas.';
              }
            } catch (err) {
              alertMsg.style.color = '#ef4444';
              alertMsg.textContent = 'Error al procesar la respuesta del servidor.';
            }
          } else {
            alertMsg.style.color = '#ef4444';
            alertMsg.textContent = 'Error de conexión con el servidor (' + xhr.status + ').';
          }
        }
      };

      xhr.send(params.toString());
    });
  </script>

</body>
</html>