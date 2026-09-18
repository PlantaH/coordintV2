<%
response.ContentType = "charset=iso-8859-1"
response.buffer = true

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

fecha =  request("fecha")
usuarioID =  request("usuarioID")
 

set rs = conn.execute("select *  from Lista_Envios_Ruta_Detalle where    usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")

if rs.eof then response.end

%>
<!DOCTYPE html>
<html>
<head>
    <title>Ruta</title>
    <style>
        #map {
            height: 100%;
            width: 100%;
        }
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
        }
    </style>
</head>
<body>
    <div id="map"></div>

    <script>
        function initMap() {
            // Coordenadas iniciales del mapa (Buenos Aires, Argentina)
            const initialLatLng = { lat: -34.6037, lng: -58.3816 };
            const map = new google.maps.Map(document.getElementById('map'), {
                zoom: 12,
                center: initialLatLng
            });

            // Definimos las ubicaciones con dirección, texto descriptivo y número de referencia
            const locations = [
			
				<%while not rs.eof%>
					{
						address: '<%=rs("d_map_ad_address")%>',
						text: '<%=rs("d_nombre")%>',
						refNumber: '<%=rs("guia")%>'
					}
					<%rs.movenext
					
					if not rs.eof then%>
					,
					<%end if
				wend%>
                 
            ];

            const geocoder = new google.maps.Geocoder();
            const infoWindow = new google.maps.InfoWindow(); // Una única instancia de InfoWindow

            // Iteramos sobre cada ubicación para geocodificarla y añadir el marcador
            locations.forEach((location, index) => {
                geocoder.geocode({ 'address': location.address }, (results, status) => {
                    if (status === 'OK') {
                        const marker = new google.maps.Marker({
                            map: map,
                            position: results[0].geometry.location,
                            title: location.text // El título aparecerá al pasar el mouse
                        });

                        // Centra el mapa en la primera dirección al cargar
                        if (index === 0) {
                            map.setCenter(results[0].geometry.location);
                        }

                        // Añade un evento de clic al marcador para mostrar la InfoWindow con el texto y la referencia
                        marker.addListener('click', () => {
                            infoWindow.setContent(`
                                <strong>${location.address}</strong><br>
                                ${location.text}<br>
                                **Guia:** ${location.refNumber}
                            `);
                            infoWindow.open(map, marker);
                        });
                    } else {
                        console.error('Geocodificación fallida para ' + location.address + ' debido a: ' + status);
                    }
                });
            });
        }
    </script>
    <script async defer src="https://maps.googleapis.com/maps/api/js?key=<%=Application("GmapKey")%>&callback=initMap"></script>
</body>
</html>

<%
set rs = nothing
conn.close
set conn = nothing%>