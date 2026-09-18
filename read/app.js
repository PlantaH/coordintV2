// Configuración de Quagga
const config = {
    inputStream: {
        name: "Live",
        type: "LiveStream",
        target: document.querySelector('#scanner-container'),
        constraints: {
            width: { min: 202 },
            height: { min: 100 },
            facingMode: "environment", // Usar cámara trasera
            aspectRatio: { min: 1, max: 2 }
        },
    },
    locator: {
        patchSize: "medium",
        halfSample: true
    },
    decoder: {
        // Formatos comunes: EAN (productos) y Code 128 (logística)
        readers: ["ean_reader", "code_128_reader"] 
    },
    locate: true
};

// Iniciar el escáner
Quagga.init(config, function(err) {
    if (err) {
        console.error("Error al iniciar Quagga:", err);
        document.getElementById('resultado').innerText = "Error: No se pudo acceder a la cámara.";
        return;
    }
    console.log("Cámara iniciada correctamente.");
    Quagga.start();
});

// Lógica de validación para evitar falsos positivos
let lastResult = null;
let consecutiveMatches = 0;
const REQUIRED_MATCHES = 3; // El código debe leerse igual 3 veces para ser válido

Quagga.onDetected((data) => {
    const code = data.codeResult.code;

    if (lastResult === code) {
        consecutiveMatches++;
    } else {
        lastResult = code;
        consecutiveMatches = 0;
    }

    // Si confirmamos la lectura
    if (consecutiveMatches >= REQUIRED_MATCHES) {
        document.getElementById('resultado').innerText = code;
        document.getElementById('resultado').style.color = "green";
        document.getElementById('resultado').style.fontWeight = "bold";
        
        // Detener cámara para ahorrar batería y recursos
        Quagga.stop();
        
        // Opcional: Sonido de éxito
        console.log("Lectura exitosa: " + code);
    }
});