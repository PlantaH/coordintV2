<%
response.ContentType = "charset=iso-8859-1"
response.buffer = true

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

 
Encontro = false
if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then 
		Guia_Numero =  request("sol_Paquete")
		set rs = conn.execute("select    *   from Lista_Envios_Ruta_Detalle_Open where   Guia_Numero='" & Guia_Numero & "'")
		if not rs.eof then Encontro = true
	end if
end if

%><!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guia -> <%=Guia_Numero%></title>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <link rel="stylesheet" href="https://unpkg.com/leaflet-control-geocoder/dist/Control.Geocoder.css" />
    <style>
        #mapa {
            height: 600px;
            width: 100%;
        }
        #estado-proceso {
            font-size: 1.2em;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }
        #listado-fallos {
            margin-top: 20px;
        }
        .fallo {
            color: red;
            cursor: pointer;
            text-decoration: underline;
        }
        .fallo:hover {
            color: darkred;
        }
        .instrucciones-manual {
            color: #007BFF;
            font-weight: bold;
        }
    </style>
</head>
<body>
	<div>
		<form role="form"  method="post" id="formABM" >
			<input type="hidden" name="boton" value="ACEPTAR"> 
			<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1"  required   />
			 <button type="submit" class="btn btn-primary">Buscar</button>
		</form>
	</div>
	<hr />
	<%if Encontro then%>
    <h1>Guia -> <%=Guia_Numero%></h1>
	 
	<hr />
	<div>
		<table>	
			<tr>
				<td>Destinatario</td>
				<td><%=rs("d_nombre")%></td>
			</tr>
			<tr>
				<td>Direccion</td>
				<td><%=rs("rutaMapa")%> - (<%=rs("campo8")%>)</td>
			</tr>
			<tr>
				<td>Telefono</td>
				<td><%=rs("Telefono")%></td>
			</tr>
		</table>
	</div>
    <div id="estado-proceso"></div>
    <div id="contador-puntos"></div>
    <div id="mapa"></div>
    <div id="listado-fallos"></div>

    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <script src="https://unpkg.com/leaflet-control-geocoder/dist/Control.Geocoder.js"></script>
    <script>
        const estadoDiv = document.getElementById('estado-proceso');
        const contadorDiv = document.getElementById('contador-puntos');
        const fallosDiv = document.getElementById('listado-fallos');

        let mapa;
        let puntosFallidos = [];
        let modoManualActivo = false;
        let puntoManualActual = null;

        const URL_API_SERVIDOR = 'https://nhz.com.ar/si/VEN_Ruta_Mapa_Open_XHR.asp';

        async function geocodificarDireccion(direccion) {
            estadoDiv.textContent = `Procesando dirección: "${direccion}"...`;
            const url = `https://nominatim.openstreetmap.org/search?q=${encodeURIComponent(direccion)}&format=json&limit=1`;
            try {
                const respuesta = await fetch(url);
                const datos = await respuesta.json();
                if (datos && datos.length > 0) {
                    return { lat: parseFloat(datos[0].lat), lng: parseFloat(datos[0].lon) };
                }
            } catch (error) {
                console.error('Error al geocodificar la dirección:', error);
            } finally {
                estadoDiv.textContent = '';
            }
            return null;
        }

        async function enviarDatosAlServidor(id, lat, lng) {
            try {
                const respuesta = await fetch(URL_API_SERVIDOR + '?id=' + id +'&lat=' + lat + '&lng=' + lng, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        id: id,
                        latitud: lat,
                        longitud: lng
                    }),
                });
 
                if (respuesta.ok) {
                    estadoDiv.textContent = `Datos del punto ID ${id} enviados correctamente.`;
                    return true;
                } else {
                    estadoDiv.textContent = `Error al enviar datos: ${respuesta.statusText}`;
                    return false;
                }
            } catch (error) {
                console.error('Error de red al enviar datos:', error);
                return false;
            }
        }

        async function inicializarMapa() {
            mapa = L.map('mapa').setView([-34.6037, -58.3816], 11);

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
            }).addTo(mapa);

            // **Integración del buscador de direcciones**
            L.Control.geocoder({
                defaultMarkGeocodedResult: true,
                placeholder: 'Buscar dirección...'
            }).addTo(mapa);

            mapa.on('click', onMapClick);

            const puntosMixtos = [
               <%while not rs.eof%>
				
					
                
					
				
					<%if rs("longitud")<>"" then%>
					
						{ id: '<%=rs("id")%>', 
							lat: <%=rs("latitud")%>, 
							lng: <%=rs("longitud")%>, 
							descripcion: { 
								nombre: '[<%=rs("guia")%>]<%=rs("d_nombre")%>', 
								pais: 'Argentina', 
								info: '<%=rs("rutaMapa")%>' 
							} 
						}
					
					 
					 <%else%>
					 
						{ id: '<%=rs("id")%>', 
							direccion: '<%=rs("rutaMapa")%>', 
							descripcion: { 
								nombre: '[<%=rs("guia")%>]<%=rs("d_nombre")%>', 
								pais: 'Argentina', 
								info: '<%=rs("rutaMapa")%>' 
							} 
						}
					
						 
					 
					<%end if%>	
					
					<%rs.movenext
					
					if not rs.eof then%>
					,
					<%end if
				wend%>
            ];

            const marcadores = [];
            let puntosLocalizados = 0;
            
            for (const punto of puntosMixtos) {
                let coordenadas = null;
                let fueLocalizado = false;

                if (punto.direccion) {
                    coordenadas = await geocodificarDireccion(punto.direccion);
                    if (coordenadas) {
                        fueLocalizado = true;
                    }
                } else {
                    coordenadas = { lat: punto.lat, lng: punto.lng };
                    fueLocalizado = true;
                }

                if (coordenadas && fueLocalizado) {
                    const popupContenido = `
                        <b>${punto.descripcion.nombre}</b><br>
                        País: ${punto.descripcion.pais}<br>
                        Info: ${punto.descripcion.info}
                    `;
                    const marcador = L.marker([coordenadas.lat, coordenadas.lng], { 
                            draggable: true
                        })
                        .addTo(mapa)
                        .bindPopup(popupContenido)
                        .openPopup();
                    
                    marcador.on('dragend', function(e) {
                        const nuevoPunto = e.target.getLatLng();
                        const idMarcador = punto.id;
                        estadoDiv.textContent = `Marcador ID ${idMarcador} arrastrado. Enviando nueva ubicación...`;
                        enviarDatosAlServidor(idMarcador, nuevoPunto.lat, nuevoPunto.lng);
                    });

                    marcadores.push(marcador);
                    puntosLocalizados++;
                } else if (punto.direccion) {
                    puntosFallidos.push(punto);
                }
            }
            
            if (marcadores.length > 0) {
                const grupoMarcadores = L.featureGroup(marcadores);
                mapa.fitBounds(grupoMarcadores.getBounds());
            }

            contadorDiv.textContent = `Puntos localizados: ${puntosLocalizados} de ${puntosMixtos.length}`;
            
            if (puntosFallidos.length > 0) {
                mostrarFallos();
            } else {
                fallosDiv.textContent = '';
            }
        }
        
        function mostrarFallos() {
            fallosDiv.innerHTML = `<h3>No se pudieron localizar ${puntosFallidos.length} dirección(es):</h3><p>Haz clic en una para colocarla manualmente en el mapa.</p><ul></ul>`;
            const ul = fallosDiv.querySelector('ul');
            puntosFallidos.forEach(punto => {
                const li = document.createElement('li');
                li.textContent = punto.descripcion.nombre + ' - ' + punto.descripcion.info;
                li.classList.add('fallo');
                li.onclick = () => activarModoManual(punto);
                ul.appendChild(li);
            });
        }
        
        function activarModoManual(punto) {
            modoManualActivo = true;
            puntoManualActual = punto;
            estadoDiv.textContent = `Modo manual activado: Haz clic en el mapa para colocar el marcador para "${punto.descripcion.nombre}".`;
            fallosDiv.innerHTML = `<p class="instrucciones-manual">Haz clic en el mapa para colocar el punto. Para cancelar, haz clic en otro punto fallido.</p>`;
        }
        
        async function onMapClick(e) {
            if (modoManualActivo && puntoManualActual) {
                const { lat, lng } = e.latlng;
                
                const popupContenido = `
                    <b>${puntoManualActual.descripcion.nombre}</b><br>
                    País: ${puntoManualActual.descripcion.pais}<br>
                    Info: ${puntoManualActual.descripcion.info}<br>
                    <small>Colocado manualmente</small>
                `;
                
                const marcadorManual = L.marker([lat, lng], {
                        draggable: true
                    })
                    .addTo(mapa)
                    .bindPopup(popupContenido)
                    .openPopup();
                
                marcadorManual.on('dragend', function(ev) {
                    const nuevoPunto = ev.target.getLatLng();
                    const idMarcador = puntoManualActual.id;
                    estadoDiv.textContent = `Marcador ID ${idMarcador} arrastrado. Enviando nueva ubicación...`;
                    enviarDatosAlServidor(idMarcador, nuevoPunto.lat, nuevoPunto.lng);
                });
                
                const envioExitoso = await enviarDatosAlServidor(puntoManualActual.id, lat, lng);
                
                if (envioExitoso) {
                    modoManualActivo = false;
                    estadoDiv.textContent = 'Punto guardado exitosamente y enviado al servidor.';
                    
                    puntosFallidos = puntosFallidos.filter(p => p.id !== puntoManualActual.id);
                    mostrarFallos();
                } else {
                    estadoDiv.textContent = 'Error al enviar el punto al servidor. Inténtalo de nuevo.';
                }
                puntoManualActual = null;
            }
        }
        
        inicializarMapa();
    </script>
	<%else%>
		 <h1>Guia -> <%=Guia_Numero%> -> No se encontro</h1>
	<%end if%>
</body>
</html>

<%
set rs = nothing
conn.close
set conn = nothing%>
<script>
		 	
			document.getElementById("sol_Paquete").focus() 
		
       
		</script>