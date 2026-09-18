
<!DOCTYPE html>
<html>

<body >
    <div style="width:40%">
        <center>            
            <div id="div_gioloc" style="color:yellow; background-color: green; border-radius: 18px;"></div>
        </center>
    </div>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>

    <script>		
        var x = document.getElementById("div_gioloc");
        x.innerHTML = "Latitud: 0 <br>Longitud: 0";

        var apiGeolocationSuccess = function (position) {
            x.innerHTML = "1 - Latitud: '" + position.coords.latitude + "' <br>Longitud: '" + position.coords.longitude + "'";
			GrabarPosicion(position.coords.latitude,position.coords.longitude);
        };

		var GrabarPosicion = function (lat,lon) {
			jQuery.post(
                    "https://admin.estilosalud.com.ar/map/xhr.asp?lat=" + lat + "&lon=" + lon,
                    function (success) {
                        console.log('ok');                        
                    })
                .fail(function (err) {
                    console.log(err);
                });
        };
		
       var tryAPIGeolocation = function () {
            jQuery.post(
                    "https://www.googleapis.com/geolocation/v1/geolocate?key=<%=Application("GmapKey")%>",
                    function (success) {
                        apiGeolocationSuccess({
                            coords: {
                                latitude: success.location.lat,
                                longitude: success.location.lng
                            }
                        });
                    })
                .fail(function (err) {				
                    x.innerHTML = "API Geolocation error! <br><br>" + err;
                });
        };

        var browserGeolocationSuccess = function (position) {
            x.innerHTML = "Browser geolocation success!<br><br>Latitude = " + position.coords.latitude + "<br>Longitude = " + position.coords.longitude;
			GrabarPosicion(position.coords.latitude,position.coords.longitude);
        }; 

         var browserGeolocationFail = function (error) {
            switch (error.code) {
                case error.TIMEOUT:
                    x.innerHTML = "Browser geolocation error !<br><br>Timeout.";
                    break;
                case error.PERMISSION_DENIED:
                    if (error.message.indexOf("Only secure origins are allowed") == 0) {
                        tryAPIGeolocation();
                    }
                    break;
                case error.POSITION_UNAVAILABLE:
                    // dirty hack for safari
                    if (error.message.indexOf("Origin does not have permission to use Geolocation service") == 0) {
                        tryAPIGeolocation();
                    } else {
                        x.innerHTML = "Browser geolocation error !<br><br>Position unavailable.";
                    }
                    break;
            }
        }; 

        var tryGeolocation = function () {		 
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(
                    browserGeolocationSuccess,
                    browserGeolocationFail, {
                        maximumAge: 50000,
                        timeout: 20000,
                        enableHighAccuracy: true
                    });
            }
        };
		
		tryGeolocation();

    </script>
</body>

</html>