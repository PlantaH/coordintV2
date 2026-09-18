<%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open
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
 

    function initMap() {
		var directionsService = new google.maps.DirectionsService;
		var directionsDisplay = new google.maps.DirectionsRenderer;
		var map = new google.maps.Map(document.getElementById('map'), {
		  zoom: 11,
		  center: {lat: -34.603749, lng: -58.384900} , 
		});
		directionsDisplay.setMap(map);

		var place = new Array();
		<%m=0
		set rs = conn.execute("select p.*, u.nombre + ' ' + u.apellido as usuario from PosicionUsuario p inner join Usuarios u on p.UsuarioID=u.UsuarioID")
		while not rs.eof
			m=m + 1%>
			place['moto<%=rs("usuarioID")%>'] = new google.maps.LatLng( <%=rs("latitud")%>, <%=rs("longitud")%>);			
			//place['moto2'] = new google.maps.LatLng( -34.6088375, -58.3988933);
			<%rs.movenext
		wend
	 
	    m = 0
		set rs = conn.execute("select p.*, u.nombre + ' ' + u.apellido as usuario from PosicionUsuario p inner join Usuarios u on p.UsuarioID=u.UsuarioID")
		while not rs.eof
			m=m + 1%>
			var marker = new google.maps.Marker({
					position: place['moto<%=rs("usuarioID")%>']
					, map: map
					, title: '<%=rs("usuario")%>' 					 
					, label: {
							text:  '<%=rs("usuario")%>',
							  
							className: 'map-label' 
					  }
				});
			/*var marker = new google.maps.Marker({
					position: place['moto2']
					, map: map
					, title: 'moto 2'
				});*/
			<%rs.movenext
		wend%>
      }
		
    </script>
    <script async defer  src="https://maps.googleapis.com/maps/api/js?key=<%=Application("GmapKey")%>&callback=initMap">
    </script>
  </body>
</html>
<%
conn.close
set conn = nothing
%>