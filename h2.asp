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
  </head>
  <body>
    <div id="map"></div>
    <div id="right-panel">
    <div>
    <b>Desde:</b>
    <select id="start">
      <option value="Rep. O. del Uruguay 265 Morón, argentina">Rep. O. del Uruguay 265 Morón, argentina</option>      
    </select>
    <br>
    <b>Entregas:</b> <br>
    <i>(Ctrl+Click or Cmd+Click para selecccion multiple )</i> <br>
    <select multiple id="waypoints" style="height:250px">
      <option value="Almagro 2743, B1714JBA Ituzaingó, Buenos Aires, Argentina" selected="selected">Almagro 2743, B1714JBA Ituzaingó, Buenos Aires, Argentina</option>
      <option value="Centenario 1580, B1718FFB San Antonio de Padua, Buenos Aires, Argentina " selected="selected">Centenario 1580, B1718FFB San Antonio de Padua, Buenos Aires, Argentina </option>
	  <option value="Av. Julián M. Castro 1414, B1722 Libertad, Buenos Aires, Argentina " selected="selected">Av. Julián M. Castro 1414, B1722 Libertad, Buenos Aires, Argentina </option>
	 
    </select>
    <br>
    <b>Hasta:</b>
    <select id="end">
	  <option value="Rep. O. del Uruguay 265 Morón, argentina">Rep. O. del Uruguay 265 Morón, argentina</option>
       </select>
    <br>
      <input type="submit" id="submit">
	  Ir en:
	   <select id="modo"  style="width:90px">
		  <option value="DRIVING">Moto</option> 
		  <option value="WALKING">Caminando</option>
		</select>
    </div>
    <div id="directions-panel"></div>
    </div>
    <script>
      function initMap() {
        var directionsService = new google.maps.DirectionsService;
        var directionsDisplay = new google.maps.DirectionsRenderer;
        var map = new google.maps.Map(document.getElementById('map'), {
          zoom: 14,
          center: {lat: -34.603749, lng: -58.384900} , 
        });
        directionsDisplay.setMap(map);

        document.getElementById('submit').addEventListener('click', function() {
          calculateAndDisplayRoute(directionsService, directionsDisplay);
        });
      }

      function calculateAndDisplayRoute(directionsService, directionsDisplay) {
        var waypts = [];
        var checkboxArray = document.getElementById('waypoints');
        for (var i = 0; i < checkboxArray.length; i++) {
          if (checkboxArray.options[i].selected) {
            waypts.push({
              location: checkboxArray[i].value,
              stopover: true
            });
          }
        }

        directionsService.route({
          origin: document.getElementById('start').value,
          destination: document.getElementById('end').value,
          waypoints: waypts,
          optimizeWaypoints: true,
          travelMode: document.getElementById('modo').value
        }, function(response, status) {
          if (status === 'OK') {
            directionsDisplay.setDirections(response);
            var route = response.routes[0];
            var summaryPanel = document.getElementById('directions-panel');
            summaryPanel.innerHTML = '';
            // For each route, display summary information.
            for (var i = 0; i < route.legs.length; i++) {
              var routeSegment = i + 1;
              summaryPanel.innerHTML += '<b>Recorrido: ' + routeSegment +
                  '</b><br>';
              summaryPanel.innerHTML += route.legs[i].start_address + ' to ';
              summaryPanel.innerHTML += route.legs[i].end_address + '<br>';
              summaryPanel.innerHTML += route.legs[i].distance.text + '<br><br>';
            }
          } else {
            window.alert('Directions request failed due to ' + status);
          }
        });
      }
    </script>
    <script async defer
    src="https://maps.googleapis.com/maps/api/js?key=<%=Application("GmapKey")%>&callback=initMap">
    </script>
  </body>
</html>