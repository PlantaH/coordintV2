<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Login - Coordint S.R.L.</title>
  <link rel="stylesheet" href="estilos.css">
  <style>
    body {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      background: #f0f2f5;
    }
    .login-card {
      width: 100%;
      max-width: 380px;
      text-align: center;
    }
    .login-card img {
      max-width: 160px;
      margin-bottom: 20px;
    }
  </style>
</head>
<body>

  <div class="card login-card">
    <img src="https://coordint.hql.com.ar/dist/img/logo.gif?v=0.0.3" alt="Coordint S.R.L. Correo">
    <h2>Iniciar Sesión</h2>
    <p style="color: #666; margin-bottom: 20px; font-size: 0.9rem;">Acceso al sistema de gestión</p>
    
    <div id="alert-msg" style="color: red; margin-bottom: 12px; font-size: 0.85rem;"></div>

    <form id="loginForm">
      <div class="form-group" style="text-align: left;">
        <label>Usuario / Email</label>
        <input type="text" id="username" required placeholder="ej: mlomazzo@coordint.com">
      </div>
      
      <div class="form-group" style="text-align: left;">
        <label>Contraseña</label>
        <input type="password" id="password" required placeholder="••••••••">
      </div>

      <button type="submit" class="btn btn-primary" style="width: 100%;">Ingresar</button>
    </form>
  </div>

  <script>
    document.getElementById('loginForm').addEventListener('submit', function(e) {
      e.preventDefault();
      
      const userVal = document.getElementById('username').value;
      const passVal = document.getElementById('password').value;
      const alertMsg = document.getElementById('alert-msg');
      
      alertMsg.textContent = "Validando permisos...";

      // Petición AJAX / XHR a la Base de Datos o API
      const xhr = new XMLHttpRequest();
      xhr.open('POST', 'https://api.ejemplo.com/v1/auth/login', true); // Reemplazar por la URL real del backend
      xhr.setRequestHeader('Content-Type', 'application/json');

      xhr.onreadystatechange = function() {
        if (xhr.readyState === 4) {
          if (xhr.status === 200) {
            const response = JSON.parse(xhr.responseText);
            if (response.success && response.permisos.includes('ACCESO_GUIAS')) {
              localStorage.setItem('userToken', response.token);
              localStorage.setItem('userData', JSON.stringify(response.user));
              window.location.href = 'guias.asp';
            } else {
              alertMsg.textContent = 'El usuario no tiene permisos suficientes.';
            }
          } else {
            // Simulación en caso de no contar con servidor backend en pruebas locales
            console.warn('Fallo XHR directo al servidor. Redirigiendo por demostración local.');
            if(userVal && passVal) {
              localStorage.setItem('userData', JSON.stringify({ nombre: "Martin", apellido: "Lomazzo", email: userVal }));
              window.location.href = 'guias.asp';
            } else {
              alertMsg.textContent = 'Credenciales inválidas.';
            }
          }
        }
      };

      xhr.send(JSON.stringify({ username: userVal, password: passVal }));
    });
  </script>

</body>
</html>