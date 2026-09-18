<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>Scanner Pro Web</title>
    <style>
        body { font-family: sans-serif; margin: 0; padding: 20px; text-align: center; }
        
        /* Contenedor de la cámara */
        #scanner-container {
            position: relative;
            width: 100%;
            max-width: 500px;
            height: 350px;
            margin: 0 auto;
            border: 2px solid #333;
            background-color: #000;
            overflow: hidden;
        }

        /* Video de la cámara */
        #scanner-container video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Guía visual (Mira) */
        .viewport-overlay {
            position: absolute;
            top: 50%; left: 50%;
            width: 80%; height: 120px;
            border: 2px solid #00ff00;
            transform: translate(-50%, -50%);
            pointer-events: none;
            box-shadow: 0 0 0 500px rgba(0, 0, 0, 0.3);
        }

        #resultado-card {
            margin-top: 20px;
            padding: 15px;
            border-radius: 8px;
            background: #f4f4f4;
        }

        .btn-reiniciar {
            margin-top: 15px;
            padding: 10px 20px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>

    <h2>Escáner de Código de Barras</h2>
    
    <div id="scanner-container">
        <div class="viewport-overlay"></div>
    </div>

    <div id="resultado-card">
        <strong>Resultado:</strong> 
        <span id="resultado">Esperando lectura...</span>
    </div>

    <button class="btn-reiniciar" onclick="location.reload()">Reiniciar Cámara</button>

    <!-- Librería Quagga2 -->
    <script src="https://cdn.jsdelivr.net/npm/@ericblade/quagga2/dist/quagga.min.js"></script>
    <script src="read/app.js"></script>
</body>
</html>