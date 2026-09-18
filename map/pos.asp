<!DOCTYPE html>
<html lang="en">
<head>

 <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
<meta charset="utf-8">
<title>Get Visitor's Location Using HTML5 Geolocation</title>
<script>
	$( document ).ready(function() {
    showPosition();
})

    function showPosition() {
		 
        if(navigator.geolocation) {
            navigator.geolocation.getCurrentPosition(function(position) {
                var positionInfo = "Your current position is (" + "Latitude: " + position.coords.latitude + ", " + "Longitude: " + position.coords.longitude + ")";
                document.getElementById("result").innerHTML = positionInfo;
				GrabarPosicion(position.coords.latitude,position.coords.longitude);
            });
        } else {
            alert("Sorry, your browser does not support HTML5 geolocation.");
        }
    }
	
	var GrabarPosicion = function (lat,lon) {
			jQuery.post(
                    "https://enviosdonevi.com.ar/admin/map/xhr.asp?lat=" + lat + "&lon=" + lon,
                    function (success) {
                        console.log('ok');                        
                    })
                .fail(function (err) {
                    console.log(err);
                });
        };
	
</script>
</head>
<body>
    <div id="result">
        <!--Position information will be inserted here-->
    </div>
    <button type="button" onclick="showPosition();">Show Position</button>
</body>
</html>