if ('serviceWorker' in navigator) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('./sw.js')
      .then((reg) => console.log('Service Worker registrado con éxito:', reg.scope))
      .catch((err) => console.log('Error al registrar Service Worker:', err));
  });
}

// Inyección dinámica del script de rastreo de ubicación
(function() {
  const script = document.createElement('script');
  script.src = './geo-tracker.js?v=1.0.0';
  document.head.appendChild(script);
})();