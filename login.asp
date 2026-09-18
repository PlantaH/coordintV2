<%
versionNoCache = "0.0.6"
pageName = "login"

dim socket
if Request.ServerVariables("HTTPS") = "on" then 
	socket = "https"
	UsarHttps = true
else
	socket = "http"
	UsarHttps = False
end if

'if socket = "http" then response.redirect "https://backend.coordint.com.ar"

 
session("empresa_logo") = "logo.gif"
if request("em")="teco" then session("empresa_logo") = "telecom.png"
if request("em")="santander" then session("empresa_logo") = "santander.png"
if request("em")="newpga" then session("empresa_logo") = ""
 
%>
<!DOCTYPE html>
<html lang="es">

    <head>
        
		<!-- head -->
        <!-- #include file="includes/head_login.asp" -->

        <link rel="stylesheet" href="plugins/bootstrapValidator/css/bootstrapValidator.css"/>
        
    </head>

    <body class="login-page">
        
        <!-- header -->
        <!-- #include file="includes/header_login.asp" -->

        <!-- home -->
        <!-- #include file="includes/login.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer_login.asp" -->
    
        <!-- jQuery 2.1.3 -->
        <script src="plugins/jQuery/jQuery-2.1.3.min.js"></script>
        <!-- Bootstrap 3.3.2 JS -->
        <script src="bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
        <!-- iCheck -->
        <script src="plugins/iCheck/icheck.min.js" type="text/javascript"></script>
        <!-- Validator -->
        <script src="plugins/bootstrapValidator/js/bootstrapValidator.js" type="text/javascript"></script>
        
        <script src="plugins/mainNew.js?v=<%=versionNoCache%>"></script>
         
	
		<script>
			$(document).ready(function() {
				
				loginAjax.init('C');
                showPasword();
 
                //ADD REMOVE PADDING CLASS ON SCROLL
                $(window).scroll(function () {
                    if ($(".navbar").offset().top >40) {
                        $(".navbar-fixed-top").addClass("navbar-pad-original");
                    } else {
                        $(".navbar-fixed-top").removeClass("navbar-pad-original");
                    }
                });
			
			});
			
			/*********************************************************/
			 
			$( document ).ready(function() {
			//showPosition();
			})

			function showPosition() {
				 
				if(navigator.geolocation) {
					navigator.geolocation.getCurrentPosition(function(position) {												
						//GrabarPosicion(position.coords.latitude,position.coords.longitude);
						$("#usr_lat").val(position.coords.latitude);
						$("#usr_lon").val(position.coords.longitude);
					});
				} else {
					alert("Sorry, your browser does not support HTML5 geolocation.");
				}
			}

			var GrabarPosicion = function (lat,lon) {
					/*jQuery.post(
							"https://nhz.com.ar/si/map/xhr.asp?lat=" + lat + "&lon=" + lon,
							function (success) {
								console.log('ok');                        
							})
						.fail(function (err) {
							console.log(err);
						});*/
				};
 
			/*********************************************************/
			
        </script>

    </body>

</html>
