// servicios.js
document.addEventListener("DOMContentLoaded", () => {
  // map init
  const map = L.map('map').setView([10.4, -75.5], 9);
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

  let routeLayer = null;

  // GPX upload (uses L.GPX from CDN)
  const gpxFile = document.getElementById("gpxFile");
  if (gpxFile) {
    gpxFile.addEventListener("change", (ev) => {
      const f = ev.target.files[0];
      if (!f) return;
      const reader = new FileReader();
      reader.onload = function(e) {
        if (routeLayer) { map.removeLayer(routeLayer); routeLayer = null; }
        // create GPX layer from text
        routeLayer = new L.GPX(e.target.result, { async: true }).on('loaded', (lg) => {
          map.fitBounds(lg.target.getBounds());
        }).addTo(map);
      };
      reader.readAsText(f);
    });
  }

  // Draw route from coords (start & end)
  const drawBtn = document.getElementById("drawRouteBtn");
  if (drawBtn) {
    drawBtn.addEventListener("click", () => {
      const s = document.getElementById("startCoord").value.trim();
      const e = document.getElementById("endCoord").value.trim();
      if (!s || !e) { alert("Ingrese coordenadas start y end en formato lat,lon"); return; }
      const sParts = s.split(",").map(x => parseFloat(x.trim()));
      const eParts = e.split(",").map(x => parseFloat(x.trim()));
      if (sParts.length !== 2 || eParts.length !== 2 || sParts.some(isNaN) || eParts.some(isNaN)) {
        alert("Formato inválido: lat,lon");
        return;
      }
      if (routeLayer) { map.removeLayer(routeLayer); routeLayer = null; }
      routeLayer = L.polyline([sParts, eParts], { color: 'red' }).addTo(map);
      map.fitBounds(routeLayer.getBounds());
    });
  }

  const calcBtn = document.getElementById("calcBudget");
const budgetResult = document.getElementById("budgetResult");
const current = JSON.parse(localStorage.getItem("currentUser"));

// Verificar si el usuario es administrador
const isAdmin = current && current.role === "admin";

// Mostrar u ocultar el botón según el rol
if (calcBtn) {
  calcBtn.style.display = isAdmin ? "inline-block" : "none";

  calcBtn.addEventListener("click", () => {
    // Seguridad extra: impedir acción si no es admin
    if (!isAdmin) {
      alert("Solo los administradores pueden calcular presupuestos.");
      return;
    }

    if (!routeLayer) {
      alert("Primero dibuja o carga una ruta.");
      return;
    }

    let total = 0;

    if (typeof routeLayer.get_distance === "function") {
      total = routeLayer.get_distance(); 
    } else {
      const latlngs = routeLayer.getLatLngs();
      for (let i = 1; i < latlngs.length; i++) total += latlngs[i - 1].distanceTo(latlngs[i]);
    }

    const km = total / 1000;
    const pricePerKm = 900000; 
    const estimate = Math.round(km * pricePerKm);

    budgetResult.innerHTML = `<strong>Distancia:</strong> ${km.toFixed(2)} km — <strong>Presupuesto estimado:</strong> $${estimate.toLocaleString()}`;
  });
}
});

