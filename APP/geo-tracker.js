// geo-tracker.js (Actualizado para envío cada 1 minuto)
(function () {
  const INTERVALO_MINUTOS = 1; // 1 minuto
  const INTERVALO_TIEMPO = INTERVALO_MINUTOS * 60 * 1000;
  const ENDPOINT_URL = './guardar_ubicacion.asp';
  
  let ultimoEnvio = 0;

  function enviarUbicacion(lat, lng) {
    const ahora = Date.now();
    // Permitir el envío si ya han pasado al menos 50 segundos para respetar el ciclo de 1 min
    if (ahora - ultimoEnvio < 50 * 1000) return; 
    ultimoEnvio = ahora;

    console.log('[GEO-BG] Enviando ubicación (1 min):', { lat, lng, hora: new Date().toLocaleTimeString() });

    const data = JSON.stringify({
      latitud: lat,
      longitud: lng,
      timestamp: new Date().toISOString()
    });

    if (navigator.sendBeacon && document.visibilityState === 'hidden') {
      const blob = new Blob([data], { type: 'json' });
      navigator.sendBeacon(ENDPOINT_URL, blob);
    } else {
      fetch(ENDPOINT_URL, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: data,
        credentials: 'include',
        keepalive: true
      }).catch(err => console.error('[GEO-BG] Error enviando:', err));
    }
  }

  function iniciarRastreoContinuo() {
    if (!navigator.geolocation) {
      console.warn('[GEO-BG] Geolocalización no soportada.');
      return;
    }

    console.log('[GEO-BG] Activando watchPosition con intervalo de 1 minuto...');

    navigator.geolocation.watchPosition(
      (position) => {
        const lat = position.coords.latitude;
        const lng = position.coords.longitude;
        
        const ahora = Date.now();
        const ultimoRegistro = parseInt(localStorage.getItem('coordint_ultimo_envio') || '0');

        if (ahora - ultimoRegistro >= INTERVALO_TIEMPO) {
          localStorage.setItem('coordint_ultimo_envio', ahora.toString());
          enviarUbicacion(lat, lng);
        }
      },
      (error) => {
        console.warn('[GEO-BG] Error en watchPosition:', error.code, error.message);
      },
      {
        enableHighAccuracy: true,
        maximumAge: 5000,
        timeout: 27000
      }
    );
  }

  window.addEventListener('load', () => {
    iniciarRastreoContinuo();
  });
})();