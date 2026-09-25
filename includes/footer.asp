    <footer class="main-footer">
    
        <%'=Application("SITE_NAME")%>
        
         
    </footer>
	
	<!-- Modal -->
	<div class="modal fade" id="myModalDB" role="dialog">
		<div class="modal-dialog">
			<!-- Modal content-->
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal">×</button>
					<h4 class="modal-title">Datos bancarios</h4>
				</div>
				<div class="modal-body body-modal-DB">

				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Cerrar</button>
				</div>
			</div>
		</div>
	</div>

<%if session("Cliente_Master")  then%>
<script>
function llamarArchivoYEmitirSonido(url, rutaSonido) {
    // Crea un nuevo objeto de audio
    const audio = new Audio(rutaSonido);
	audio.autoplay = false;
	audio.muted = false;

    // Función que realiza la llamada AJAX y reproduce el sonido
    function hacerLlamadaYReproducirSonido() {
        fetch(url)
            .then(response => {
                if (!response.ok) {
                    throw new Error('Error en la red: ' + response.status);
                }
                return response.json(); // o response.text() si no es un JSON
            })
            .then(data => {
				let span_Text = document.getElementById("cantidadSantander").innerText
				 
				if (data != 0) {
				 
					 //console.log(data); // Procesa los datos recibidos 
				 
				 
				
					audio.play().catch(error => {
						console.error('Error al intentar reproducir el sonido:', error);
					});
				}
				
            })
            .catch(error => {
                console.error('Hubo un problema con la solicitud AJAX:', error);
            });
    }

    // Llama a la función inmediatamente al principio
    hacerLlamadaYReproducirSonido();

    // Configura el intervalo para llamar a la función cada 5 minutos (300000 ms)
    setInterval(hacerLlamadaYReproducirSonido, 20000);
}

// Llama a la función con la URL del archivo que deseas cargar y la ruta del sonido
llamarArchivoYEmitirSonido('saldo_ajax.asp?m=1', 'ping4.mp3');

llamarArchivoYEmitirSonido('saldo_ajax.asp?m=4', 'ping4.mp3');

llamarArchivoYEmitirSonido('saldo_ajax.asp?m=5', 'ping4.mp3');

function llamarArchivoYCantidadPendientes(url, rutaSonido, modo) {
    

    // Función que realiza la llamada AJAX y reproduce el sonido
    function hacerLlamadaYCantidadPendientes() {
        fetch(url)
            .then(response => {
                if (!response.ok) {
                    throw new Error('Error en la red: ' + response.status);
                }
                return response.json(); // o response.text() si no es un JSON
            })
            .then(data => {
				 
				if (modo == 'Santander') document.getElementById("cantidadSantander").innerHTML = data
				if (modo == 'NewPga') document.getElementById("cantidadNewPga").innerHTML = data
				if (modo == 'Canceladas') document.getElementById("cantidadCanceladas").innerHTML = data
				
            })
            .catch(error => {
                console.error('Hubo un problema con la solicitud AJAX:', error);
            });
    }

    // Llama a la función inmediatamente al principio
    hacerLlamadaYCantidadPendientes();

    // Configura el intervalo para llamar a la función cada 5 minutos (300000 ms)
    setInterval(hacerLlamadaYCantidadPendientes, 200000);
}

// Llama a la función con la URL del archivo que deseas cargar y la ruta del sonido
llamarArchivoYCantidadPendientes('saldo_ajax.asp?m=2', 'ping4.mp3','Santander');
 
llamarArchivoYCantidadPendientes('saldo_ajax.asp?m=3', 'ping4.mp3','NewPga');

llamarArchivoYCantidadPendientes('saldo_ajax.asp?m=5', 'ping4.mp3','Canceladas');
////////////////////////////////////////





 
</script>
<%end if%>