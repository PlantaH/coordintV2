<!DOCTYPE html>
<html>
<head>
    <title>Google Maps con Múltiples Direcciones, Texto y Referencia</title>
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
                {
                    address: 'Av. Corrientes 1000, C1043AAU CABA',
                    text: 'Teatro Gran Rex - Centro de Buenos Aires',
                    refNumber: 1
                },
                {
                    address: 'Florida 500, C1005AAL CABA',
                    text: 'Galerías Pacífico - Shopping en la calle Florida',
                    refNumber: 2
                },
                {
                    address: 'Diagonal Norte 600, C1035AAN CABA',
                    text: 'Edificio del Banco Central de la República Argentina',
                    refNumber: 3
                },
                {
                    address: 'Puerto Madero, C1107AAB CABA',
                    text: 'Puente de la Mujer - Moderno barrio porteño',
                    refNumber: 4
                },
                {
                    address: 'Obelisco, Av. 9 de Julio s/n, C1043ABW CABA',
                    text: 'Obelisco de Buenos Aires - Monumento icónico',
                    refNumber: 5
                }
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
                                **Referencia:** ${location.refNumber}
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