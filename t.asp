<%

    Set connFunc = Server.CreateObject("ADODB.Connection")
	connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	connFunc.open		
	set rsFunc = connFunc.execute("select 1 as t")
	if not rsFunc.eof then
		tipoEnvio = rsFunc("t") 
		 
	end if
	rsFunc.close
	set rsFunc = nothing	
	connFunc.close
	set connFunc = nothing
	
	response.end
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Captura de Foto para SQL Server</title>
    <style>
        body { font-family: sans-serif; text-align: center; padding: 20px; }
        #container { max-width: 500px; margin: auto; }
        video { width: 100%; border-radius: 8px; background: #333; }
        button { 
            padding: 15px 25px; font-size: 16px; cursor: pointer;
            background-color: #007bff; color: white; border: none; border-radius: 5px;
            margin-top: 10px;
        }
        button:disabled { background-color: #ccc; }
        #status { margin-top: 15px; font-weight: bold; color: #555; }
    </style>
</head>
<body>

    <div id="container">
        <h2>Cámara a SQL Server</h2>
        <video id="video" autoplay playsinline></video>
        <button id="btnCapture">Tomar y Guardar Foto</button>
        <div id="status">Esperando cámara...</div>
    </div>

    <script>
        const video = document.getElementById('video');
        const btnCapture = document.getElementById('btnCapture');
        const status = document.getElementById('status');

        // Acceso a la cámara
        navigator.mediaDevices.getUserMedia({ 
            video: { facingMode: "environment" }, // Intenta usar cámara trasera
            audio: false 
        })
        .then(stream => {
            video.srcObject = stream;
            status.innerText = "Cámara lista.";
        })
        .catch(err => {
            status.innerText = "Error: No se pudo acceder a la cámara.";
            console.error(err);
        });

        btnCapture.addEventListener('click', async () => {
            btnCapture.disabled = true;
            status.innerText = "Procesando...";

            // Crear canvas para capturar el frame
            const canvas = document.createElement('canvas');
            canvas.width = video.videoWidth;
            canvas.height = video.videoHeight;
            const context = canvas.getContext('2d');
            context.drawImage(video, 0, 0, canvas.width, canvas.height);

            // Convertir a Base64 (JPEG al 80% de calidad)
            const base64Data = canvas.toDataURL('image/jpeg', 0.8);
            // Quitamos el prefijo para enviar solo el string Base64
            const cleanBase64 = base64Data.split(',')[1];

            try {
                status.innerText = "Enviando al servidor...";
                const response = await fetch('grabarFoto.asp', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: 'foto=' + encodeURIComponent(cleanBase64)
                });

                if (response.ok) {
                    status.innerText = "¡Imagen guardada en SQL con éxito!";
                } else {
                    status.innerText = "Error en el servidor: " + response.status;
                }
            } catch (error) {
                status.innerText = "Error de conexión con el servidor.";
            } finally {
                btnCapture.disabled = false;
            }
        });
    </script>
</body>
</html>