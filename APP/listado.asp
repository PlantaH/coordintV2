<%@ Language="VBScript" %>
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
 
  <style>
    /* Estilos para los botones del paginador */
    .pagination-container {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 12px;
      margin-top: 16px;
      padding-top: 12px;
      border-top: 1px solid var(--border-color);
    }

    .pagination-controls {
      display: flex;
      gap: 4px;
      align-items: center;
    }

    .btn-page {
      padding: 6px 12px;
      border: 1px solid var(--border-color);
      background: white;
      color: var(--text-color);
      border-radius: 4px;
      cursor: pointer;
      font-size: 0.85rem;
      font-weight: 600;
      transition: all 0.2s;
    }

    .btn-page:hover:not(:disabled) {
      background-color: var(--primary-color);
      color: white;
      border-color: var(--primary-color);
    }

    .btn-page.active {
      background-color: var(--primary-color);
      color: white;
      border-color: var(--primary-color);
    }

    .btn-page:disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }
  </style>
</head>
<body>

  <!-- #include file="includes/header.asp" -->

  <main>
    <h2 style="margin-bottom: 16px; font-size: 1.5rem;">Guías</h2>

    <div class="card">
      <!-- Filtros Responsivos -->
      <div style="display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 12px; margin-bottom: 16px;">
        <div style="font-size: 0.9rem;">
          Mostrar 
          <select id="cantRegistros" style="width: auto; display: inline-block; padding: 4px 8px;" onchange="cambiarTamanoPagina()">
            <option value="10">10</option>
            <option value="25">25</option>
            <option value="50" selected>50</option>
          </select> 
          registros
        </div>
        <div style="font-size: 0.9rem; flex-grow: 1; max-width: 280px;">
          <input type="text" id="inputBuscar" placeholder="Buscar por guía, nombre o dirección..." style="padding: 6px 10px;" onkeyup="filtrarGuias()">
        </div>
      </div>

      <!-- Tabla con Scroll Horizontal Responsivo -->
      <div class="table-responsive">
        <table>
          <thead>
            <tr>
              <th>GUIA</th>
              <th>Cargada</th>
              <th>Dirección</th>
              <th>Destinatario</th>
              <th>Estado</th>
              <th>Acción</th>
            </tr>
          </thead>
          <tbody id="tablaCuerpo">
            <tr>
              <td colspan="6" style="text-align: center; padding: 20px;">Cargando guías...</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Barra Inferior de Paginación -->
      <div class="pagination-container">
        <div id="infoPaginacion" style="font-size: 0.85rem; color: var(--text-muted);"></div>
        <div class="pagination-controls" id="paginadorBotones"></div>
      </div>
    </div>
  </main>

  <script>
    var todalLasGuias = [];
    var guiasFiltradas = [];
    
    // Variables de Estado de Paginación
    var paginaActual = 1;
    var registrosPorPagina = 50;

    // Cargar datos al iniciar la página
    document.addEventListener("DOMContentLoaded", function() {
      cargarGuias();
    });

    // Petición AJAX / XHR para obtener las guías
    function cargarGuias() {
      var xhr = new XMLHttpRequest();
      xhr.open('GET', 'obtener_guias.asp', true);

      xhr.onreadystatechange = function() {
        if (xhr.readyState === 4) {
          if (xhr.status === 200) {
            try {
              todalLasGuias = JSON.parse(xhr.responseText);
              guiasFiltradas = todalLasGuias;
              paginaActual = 1;
              renderizarTabla();
            } catch (e) {
              usarDatosMuestra();
            }
          } else {
            usarDatosMuestra();
          }
        }
      };

      xhr.send();
    }

    // Datos de muestra si no responde el backend
    function usarDatosMuestra() {
      todalLasGuias = [];
      for (var i = 1; i <= 120; i++) {
        var numGuia = 559500 + i;
        todalLasGuias.push({
          id_guia: numGuia.toString(),
          fecha_carga: "2026/09/21",
          direccion: "AV. RIVADAVIA " + (1000 + i * 10),
          destinatario: "CLIENTE EJEMPLO " + i,
          estado: "Transporte"
        });
      }
      guiasFiltradas = todalLasGuias;
      paginaActual = 1;
      renderizarTabla();
    }

    // Cambiar la cantidad de ítems a mostrar por página (10, 25, 50)
    function cambiarTamanoPagina() {
      registrosPorPagina = parseInt(document.getElementById("cantRegistros").value);
      paginaActual = 1; // Volver a la primera página al cambiar el tamaño
      renderizarTabla();
    }

    // Filtrar por la búsqueda del usuario
    function filtrarGuias() {
      var query = document.getElementById("inputBuscar").value.toLowerCase();
      
      guiasFiltradas = todalLasGuias.filter(function(item) {
        return item.id.toLowerCase().includes(query) ||
			   item.id_guia.toLowerCase().includes(query) ||
               item.destinatario.toLowerCase().includes(query) ||
               item.direccion.toLowerCase().includes(query) ||
               item.estado.toLowerCase().includes(query);
      });

      paginaActual = 1; // Volver a la primera página tras filtrar
      renderizarTabla();
    }

    // Ir a una página específica
    function irAPagina(numPagina) {
      paginaActual = numPagina;
      renderizarTabla();
    }

    // Renderizar Filas de la Tabla + Paginador
    function renderizarTabla() {
      var tbody = document.getElementById("tablaCuerpo");
      tbody.innerHTML = "";

      var totalRegistros = guiasFiltradas.length;

      if (totalRegistros === 0) {
        tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px;">No se encontraron registros.</td></tr>';
        document.getElementById("infoPaginacion").textContent = "Mostrando 0 registros";
        document.getElementById("paginadorBotones").innerHTML = "";
        return;
      }

      var totalPaginas = Math.ceil(totalRegistros / registrosPorPagina);

      // Asegurar que la página actual no sobrepase el número máximo de páginas
      if (paginaActual > totalPaginas) paginaActual = totalPaginas;

      var inicio = (paginaActual - 1) * registrosPorPagina;
      var fin = Math.min(inicio + registrosPorPagina, totalRegistros);

      // Dibujar Filas de la página actual
      for (var i = inicio; i < fin; i++) {
        var g = guiasFiltradas[i];
        var tr = document.createElement("tr");

        tr.innerHTML = 
          '<td style="font-weight: bold;">' + g.id_guia + '</td>' +
          '<td>' + g.fecha_carga + '</td>' +
          '<td>' + g.direccion + '</td>' +
          '<td>' + g.destinatario + '</td>' +
          '<td>' + g.estado + '</td>' +
          '<td>' +
            '<a href="detalle.asp?id=' + g.id + '" class="btn btn-primary" style="padding: 4px 10px; font-size: 0.8rem;">Ver detalle</a>' +
          '</td>';

        tbody.appendChild(tr);
      }

      // Leyenda de información
      document.getElementById("infoPaginacion").textContent = "Mostrando " + (inicio + 1) + " al " + fin + " de " + totalRegistros + " registros";

      // Renderizar Botones del Paginador
      renderizarControlesPaginador(totalPaginas);
    }

    // Generar botones de paginación
    function renderizarControlesPaginador(totalPaginas) {
      var contenedor = document.getElementById("paginadorBotones");
      contenedor.innerHTML = "";

      // Botón Anterior
      var btnAnt = document.createElement("button");
      btnAnt.className = "btn-page";
      btnAnt.innerHTML = "« Anterior";
      btnAnt.disabled = (paginaActual === 1);
      btnAnt.onclick = function() { irAPagina(paginaActual - 1); };
      contenedor.appendChild(btnAnt);

      // Números de Página
      for (var p = 1; p <= totalPaginas; p++) {
        // Mostrar sólo páginas cercanas a la actual para no saturar si hay muchas
        if (p === 1 || p === totalPaginas || (p >= paginaActual - 2 && p <= paginaActual + 2)) {
          var btnNum = document.createElement("button");
          btnNum.className = "btn-page" + (p === paginaActual ? " active" : "");
          btnNum.textContent = p;
          (function(page) {
            btnNum.onclick = function() { irAPagina(page); };
          })(p);
          contenedor.appendChild(btnNum);
        } else if (p === paginaActual - 3 || p === paginaActual + 3) {
          var span = document.createElement("span");
          span.textContent = "...";
          span.style.padding = "0 4px";
          contenedor.appendChild(span);
        }
      }

      // Botón Siguiente
      var btnSig = document.createElement("button");
      btnSig.className = "btn-page";
      btnSig.innerHTML = "Siguiente »";
      btnSig.disabled = (paginaActual === totalPaginas);
      btnSig.onclick = function() { irAPagina(paginaActual + 1); };
      contenedor.appendChild(btnSig);
    }
  </script>

</body>
</html>