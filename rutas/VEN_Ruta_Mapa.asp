<%
 

  
  usuarioID =   request("usuarioID")
fecha =  request("fecha")


set rs = conn.execute("select * from Lista_Envios_Ruta_Detalle where    usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")

if rs.eof then response.end


%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="initial-scale=1.0, user-scalable=no">
    <meta charset="utf-8">
    <title>Rutas</title>
    <style>
      #right-panel {
        font-family: 'Roboto','sans-serif';
        line-height: 30px;
        padding-left: 10px;
      }

      #right-panel select, #right-panel input {
        font-size: 15px;
      }

      #right-panel select {
        width: 100%;
      }

      #right-panel i {
        font-size: 12px;
      }
      html, body {
        height: 100%;
        margin: 0;
        padding: 0;
      }
      #map {
        height: 100%;
        float: left;
        width: 100%;
        height: 100%;
      }
      #right-panel {
        margin: 0;
        border-width: 0;
        width: 98%;
        height: 400px;
        float: bottom;
        text-align: left;
        padding-top: 0;
      }
      #directions-panel {
        margin-top: 10px;
        background-color: #FFEE77;
        padding: 10px;
        overflow: scroll;
        height: 174px;
      }
    </style>
	
	<style type="text/css">
   .map-label {
     color: white;
     background-color: #ffe033 ;
     font-family: "Lucida Grande", "Arial", sans-serif;
     font-size: 20px;
     text-align: center;
     width: 150px 
   }
 </style>
  </head>
  <body>
    <div id="map"></div>
	
    <div id="right-panel">     
      <input type="submit" id="submit" value="Refrescar" onclick="initMap()">	   
    </div>
   
    <script>
 
 
		// Array con tus 5 direcciones
		const direcciones = [
		  'Irala 1250, Buenos Aires, Argentina',
		  'Irala 1950, Buenos Aires, Argentina',
		  'Irala 950, Buenos Aires, Argentina' 
		];

		let map;
		const marcadores = [];
		const geocoder = new google.maps.Geocoder();

		// Función para inicializar el mapa
		function initMap() {
		  // Instancia del mapa centrada en un lugar por defecto
		  map = new google.maps.Map(document.getElementById('map'), {
			zoom: 10,
			center: {lat: -34.651253, lng: -58.61756219999999} // Por ahora, centro en coordenadas 0,0
		  });
		  
		  // Procesar cada dirección
		  direcciones.forEach((direccion, index) => {
			geocodeDireccion(direccion, index);
		  });
		}

		// Función para geocodificar una dirección y colocar marcador
		function geocodeDireccion(direccion, index) {
		  geocoder.geocode({ address: direccion }, function(results, status) {
			if (status === 'OK') {
			  const ubicacion = results[0].geometry.location;
			  
			  // Crear marcador en la posición geocodificada
			  const marker = new google.maps.Marker({
				map: map,
				position: ubicacion,
				title: `Dirección ${index + 1}`
			  });
			  
			  marcadores.push(marker);
			  
			  // Opcional: ajustar el centro y el zoom para incluir todos los marcadores
			  ajustarVista();
			} else {
			  alert('Geocodificación falló para: ' + direccion + ' debido a: ' + status);
			}
		  });
		}

		// Función para ajustar vista del mapa a todos los marcadores
		function ajustarVista() {
		  const bounds = new google.maps.LatLngBounds();
		  marcadores.forEach(marker => bounds.extend(marker.getPosition()));
		  map.fitBounds(bounds);
		}
			  
		
    </script>
     
  </body>
</html>
<%
 
%>