<%@ Language=VBScript CodePage=65001 %>
<%
Response.CharSet = "UTF-8"

' 1. Opcional: Validar que el usuario esté logueado
If Session("UsuarioID") = "" Then
    Response.Redirect("login.asp")
    Response.End
End If
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monitoreo de Dispositivos en Tiempo Real</title>
    <!-- Leaflet CSS -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" integrity="sha256-p4NxAoJBhIIN+hmNHrzRCf9tD/miZyoHS5obTRR9BMY=" crossorigin=""/>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: Arial, sans-serif;
        }
        #header-monitoreo {
            height: 50px;
            background-color: #0052cc;
            color: white;
            display: flex;
            align-items: center;
            padding: 0 20px;
            font-weight: bold;
        }
        #map {
            height: calc(100vh - 50px);
            width: 100%;
        }
    </style>
</head>
<body>

    <div id="header-monitoreo">
        <span>Coordint S.R.L. - Monitoreo de Ubicaciones en Vivo</span>
    </div>
    
    <div id="map"></div>

    <!-- Leaflet JS -->
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js" integrity="sha256-20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=" crossorigin=""></script>
    
    <script>
        // 1. Inicializar el mapa centrado inicialmente en Buenos Aires (o ajusta tus coordenadas por defecto)
        var map = L.map('map').setView([-34.6037, -58.3816], 13);

        // 2. Cargar la capa de OpenStreetMap
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 19,
            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
        }).addTo(map);

        // Almacén de marcadores activos en el mapa para evitar duplicados
        var marcadores = {};

        // 3. Función que consulta al servidor las posiciones actuales
        function actualizarUbicaciones() {
            fetch('./obtener_ubicaciones_json.asp', {
                method: 'GET',
                credentials: 'include'
            })
            .then(response => response.json())
            .then(data => {
                if (!data || data.length === 0) return;

                data.forEach(item => {
                    var id = item.UsuarioID;
                    var lat = parseFloat(item.Latitud);
                    var lng = parseFloat(item.Longitud);
                    var fecha = item.UltimaActualizacion;

                    if (marcadores[id]) {
                        // Si el marcador ya existe, animamos o actualizamos su posición suavemente
                        marcadores[id].setLatLng([lat, lng]);
                        marcadores[id].getPopup().setContent(`<b>Usuario ID: ${id}</b><br>Última actualización: ${fecha}`);
                    } else {
                        // Si no existe, creamos un nuevo marcador en el mapa
                        var marker = L.marker([lat, lng]).addTo(map)
                            .bindPopup(`<b>Usuario ID: ${id}</b><br>Última actualización: ${fecha}`);
                        
                        marcadores[id] = marker;
                    }
                });
            })
            .catch(err => console.error('Error al obtener posiciones:', err));
        }

        // Ejecutar al cargar la página
        actualizarUbicaciones();

        // Actualizar el mapa automáticamente cada 5 segundos
        setInterval(actualizarUbicaciones, 5000);
    </script>
</body>
</html>