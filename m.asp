<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Optimización de Rutas de Entrega - OSM</title>
  
  <!-- CSS de Leaflet -->
  <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
  
  <style>
    * { 
      box-sizing: border-box; 
      margin: 0; 
      padding: 0; 
      font-family: system-ui, -apple-system, sans-serif; 
    }
    
    html, body {
      width: 100%;
      height: 100%;
      overflow: hidden;
    }

    body { 
      display: flex; 
      background-color: #f1f5f9; 
    }
    
    #sidebar {
      width: 380px;
      height: 100%;
      padding: 20px;
      background: #ffffff;
      box-shadow: 2px 0 10px rgba(0,0,0,0.1);
      display: flex;
      flex-direction: column;
      gap: 15px;
      z-index: 1000;
      overflow-y: auto;
    }

    textarea {
      width: 100%;
      height: 180px;
      padding: 10px;
      border: 1px solid #cbd5e1;
      border-radius: 6px;
      font-family: monospace;
      font-size: 0.85rem;
      resize: vertical;
    }

    button {
      background-color: #0052cc;
      color: white;
      border: none;
      padding: 12px;
      border-radius: 6px;
      font-weight: bold;
      cursor: pointer;
      transition: background 0.2s;
    }

    button:hover { background-color: #003d99; }
    button:disabled { background-color: #94a3b8; cursor: not-allowed; }

    #info { font-size: 0.9rem; color: #334155; }
    
    .stop-list {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 8px;
      margin-top: 10px;
    }

    .stop-item {
      padding: 10px;
      background: #f8fafc;
      border-left: 4px solid #0052cc;
      border-radius: 4px;
      font-size: 0.85rem;
      cursor: pointer;
      transition: background 0.2s, transform 0.1s;
    }

    .stop-item:hover {
      background: #e2e8f0;
    }

    .stop-item.selected {
      background: #e0e7ff;
      border-left-color: #4338ca;
    }

    .stop-item.depot { border-left-color: #16a34a; }

    #map { 
      flex: 1; 
      height: 100vh;
      width: 100%;
      position: relative;
    }

    /* Estilos para los pines personalizados numerados */
    .custom-marker {
      background-color: #0052cc;
      color: white;
      border: 2px solid white;
      border-radius: 50%;
      width: 30px;
      height: 30px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: bold;
      font-size: 0.85rem;
      box-shadow: 0 2px 5px rgba(0,0,0,0.4);
    }

    .custom-marker.depot {
      background-color: #16a34a; /* Verde para el depósito de inicio */
    }
  </style>
</head>
<body>

  <div id="sidebar">
    <h2>Optimizar Ruta</h2>
    <p style="font-size: 0.8rem; color: #64748b;">Si un punto no incluye <code>lat</code> y <code>lng</code>, se geocodificará la <code>direccion</code> automáticamente.</p>

    <textarea id="jsonInput">[
  { "id": "depot", "nombre": "Depósito Central", "direccion": "Dean Funes 1057, ciudad autonoma de Buenos Aires" },
  { "id": "pkg_1", "nombre": "Cliente A (Palermo)", "direccion": "Av. Santa Fe 3200, Buenos Aires" },
  { "id": "pkg_2", "nombre": "Cliente B (San Telmo)", "direccion": "Defensa 800, Buenos Aires", "lat": -34.6212, "lng": -58.3731 },
  { "id": "pkg_3", "nombre": "Cliente C (Belgrano)", "direccion": "Juramento 2000, Buenos Aires", "lat": -34.6037, "lng": -58.3816 },
  { "id": "pkg_4", "nombre": "Cliente D (Caballito)", "direccion": "Av. Rivadavia 5000, Buenos Aires" }
]</textarea>

    <button id="btnCalcular" onclick="procesarRuta()">Calcular Mejor Ruta</button>

    <div id="info"></div>
    <ul id="rutaLista" class="stop-list"></ul>
  </div>

  <div id="map"></div>

  <!-- JS de Leaflet -->
  <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

  <script>
    const map = L.map('map').setView([-34.6037, -58.3816], 12);

    L.tileLayer('https://server.arcgisonline.com/ArcGIS/rest/services/World_Street_Map/MapServer/tile/{z}/{y}/{x}', {
      maxZoom: 19,
      attribution: 'Tiles &copy; Esri &mdash; Source: Esri'
    }).addTo(map);

    setTimeout(() => { map.invalidateSize(); }, 200);

    let markersGroup = L.layerGroup().addTo(map);
    let routePolyline = null;
    let mapMarkers = {};

    async function geocodificarDireccion(direccion) {
      const url = `https://nominatim.openstreetmap.org/search?format=json&q=${encodeURIComponent(direccion)}`;
      const res = await fetch(url);
      const data = await res.json();
      if (data && data.length > 0) {
        return {
          lat: parseFloat(data[0].lat),
          lng: parseFloat(data[0].lon)
        };
      }
      throw new Error(`No se pudo obtener coordenadas para la dirección: "${direccion}"`);
    }

    async function procesarRuta() {
      const btn = document.getElementById('btnCalcular');
      const infoDiv = document.getElementById('info');
      const listaUI = document.getElementById('rutaLista');
      
      btn.disabled = true;
      infoDiv.innerHTML = "Procesando puntos y geocodificando...";
      listaUI.innerHTML = "";
      markersGroup.clearLayers();
      if (routePolyline) map.removeLayer(routePolyline);
      mapMarkers = {};

      try {
        const puntos = JSON.parse(document.getElementById('jsonInput').value);

        if (!Array.isArray(puntos) || puntos.length < 2) {
          alert("Ingresá un JSON válido con al menos 2 puntos.");
          btn.disabled = false;
          return;
        }

        // 1. Geocodificar faltantes
        for (let p of puntos) {
          if (!p.lat || !p.lng) {
            if (!p.direccion) {
              throw new Error(`El punto "${p.nombre || p.id}" no tiene ni coordenadas ni dirección.`);
            }
            infoDiv.innerHTML = `Buscando ubicación de: ${p.direccion}...`;
            const coords = await geocodificarDireccion(p.direccion);
            p.lat = coords.lat;
            p.lng = coords.lng;
            await new Promise(r => setTimeout(r, 800));
          }
        }

        infoDiv.innerHTML = "Calculando matriz de distancias...";

        // 2. Matriz OSRM
        const coordsStr = puntos.map(p => `${p.lng},${p.lat}`).join(';');
        const matrixUrl = `https://router.project-osrm.org/table/v1/driving/${coordsStr}?annotations=duration,distance`;
        
        const matrixResp = await fetch(matrixUrl);
        const matrixData = await matrixResp.json();

        if (matrixData.code !== 'Ok') throw new Error("Error al consultar OSRM Matrix");

        const duraciones = matrixData.durations;

        // 3. Algoritmo TSP
        const ordenOptimo = resolverTSPNearestNeighbor(duraciones);

        // 4. Geometría de la ruta
        const puntosOrdenados = ordenOptimo.map(idx => puntos[idx]);
        const coordsOrdenadasStr = puntosOrdenados.map(p => `${p.lng},${p.lat}`).join(';');
        const routeUrl = `https://router.project-osrm.org/route/v1/driving/${coordsOrdenadasStr}?overview=full&geometries=geojson`;

        const routeResp = await fetch(routeUrl);
        const routeData = await routeResp.json();

        if (routeData.code !== 'Ok') throw new Error("Error al obtener la geometría de la ruta");

        const routeGeometry = routeData.routes[0].geometry;
        const totalDistanciaKm = (routeData.routes[0].distance / 1000).toFixed(2);
        const totalTiempoMin = Math.round(routeData.routes[0].duration / 60);

        // 5. Dibujar Ruta
        routePolyline = L.geoJSON(routeGeometry, {
          style: { color: '#0052cc', weight: 5, opacity: 0.8 }
        }).addTo(map);

        // 6. Renderizar Marcadores Numerados e Lista UI
        const bounds = [];
        puntosOrdenados.forEach((punto, orden) => {
          bounds.push([punto.lat, punto.lng]);

          const esDeposito = orden === 0;
          const label = esDeposito ? "Inicio/Origen" : `Parada ${orden}`;
          const dirTexto = punto.direccion ? `<br><small>${punto.direccion}</small>` : '';

          // Icono circular personalizado con el nro. de orden
          const iconNumerado = L.divIcon({
            className: 'custom-div-icon',
            html: `<div class="custom-marker ${esDeposito ? 'depot' : ''}">${orden}</div>`,
            iconSize: [30, 30],
            iconAnchor: [15, 15],
            popupAnchor: [0, -15]
          });

          // Crear marcador con icono numerado
          const marker = L.marker([punto.lat, punto.lng], { icon: iconNumerado })
            .bindPopup(`<b>${label}</b><br>${punto.nombre}${dirTexto}`)
            .addTo(markersGroup);

          mapMarkers[orden] = marker;

          // Item en la lista
          const li = document.createElement('li');
          li.className = `stop-item ${esDeposito ? 'depot' : ''}`;
          li.dataset.index = orden;
          li.innerHTML = `
            <strong>${orden}. ${punto.nombre}</strong>
            ${punto.direccion ? `<br><span style="color:#64748b">${punto.direccion}</span>` : ''}
          `;

          li.addEventListener('click', function() {
            document.querySelectorAll('.stop-item').forEach(el => el.classList.remove('selected'));
            this.classList.add('selected');

            const targetMarker = mapMarkers[orden];
            map.flyTo([punto.lat, punto.lng], 15, { duration: 1 });
            targetMarker.openPopup();
          });

          listaUI.appendChild(li);
        });

        map.fitBounds(bounds, { padding: [50, 50] });

        infoDiv.innerHTML = `<strong>Ruta optimizada:</strong><br> Distancia: ${totalDistanciaKm} km | Tiempo est.: ${totalTiempoMin} min`;

      } catch (err) {
        alert("Error: " + err.message);
        infoDiv.innerHTML = "Ocurrió un error.";
      } finally {
        btn.disabled = false;
      }
    }

    function resolverTSPNearestNeighbor(matrix) {
      const n = matrix.length;
      const visitados = new Array(n).fill(false);
      const ruta = [0];
      visitados[0] = true;

      for (let i = 0; i < n - 1; i++) {
        const ultimoPunto = ruta[ruta.length - 1];
        let vecinoMasCercano = -1;
        let menorTiempo = Infinity;

        for (let j = 0; j < n; j++) {
          if (!visitados[j] && matrix[ultimoPunto][j] < menorTiempo) {
            menorTiempo = matrix[ultimoPunto][j];
            vecinoMasCercano = j;
          }
        }

        if (vecinoMasCercano !== -1) {
          visitados[vecinoMasCercano] = true;
          ruta.push(vecinoMasCercano);
        }
      }

      return ruta;
    }
  </script>
</body>
</html>