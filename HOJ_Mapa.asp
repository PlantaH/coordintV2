<%
'==============================================================================
' Hoja de ruta en el mapa (OpenStreetMap + Leaflet), en el orden de recorrido
' GET usuarioID, fecha (aaaammdd)
'==============================================================================
Response.CodePage = 65001
Response.Charset = "utf-8"
Response.AddHeader "Cache-Control", "no-store"

if session("log") <> true then
	Response.Write "La sesi&oacute;n venci&oacute;. Volv&eacute; a ingresar al sistema."
	Response.End
end if

usuarioID = "" & request("usuarioID")
fecha = "" & request("fecha")
if not IsNumeric(usuarioID) or usuarioID = "" or not IsNumeric(fecha) or fecha = "" then Response.End
usuarioID = CLng(usuarioID)
fecha = CLng(fecha)

Function jEsc(v)
	Dim r
	r = "" & v
	r = Replace(r, "\", "\\")
	r = Replace(r, """", "\""")
	r = Replace(r, vbCr, " ")
	r = Replace(r, vbLf, " ")
	r = Replace(r, "<", "<")
	jEsc = """" & r & """"
End Function

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

' Mismo orden que la hoja impresa (orden guardado arrastrando filas)
On Error Resume Next
set rs = conn.execute("select d.*, o.orden as ordenRecorrido from Lista_Envios_Ruta_Detalle d " & _
	"left join HojaRutaOrden o on o.usuarioID = d.usuarioID and o.fecha = d.FechaFiltro and o.guia = d.guia " & _
	"where d.usuarioID=" & usuarioID & " and d.FechaFiltro=" & fecha & " " & _
	"order by case when o.orden is null then 1 else 0 end, o.orden, d.d_nombre")
if Err.Number <> 0 then
	Err.Clear
	set rs = conn.execute("select * from Lista_Envios_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")
end if
On Error Goto 0

if rs.eof then
	Response.Write "No hay gu&iacute;as en esta hoja."
	Response.End
end if

entrega = "" & rs("entrega")
puntos = ""
n = 0
while not rs.eof
	n = n + 1
	if puntos <> "" then puntos = puntos & ","
	puntos = puntos & "{""n"":" & n & ",""id"":" & jEsc(rs("id")) & ",""guia"":" & jEsc(rs("guia")) & ",""nombre"":" & jEsc(UCase("" & rs("d_nombre"))) & _
		",""dir"":" & jEsc(rs("d_map_ad_address")) & ",""barrio"":" & jEsc(rs("dir_barrio")) & ",""acl"":" & jEsc(rs("aclaraciones")) & _
		",""tel"":" & jEsc(rs("d_telefono")) & ",""buscar"":" & jEsc(rs("rutaMapa")) & _
		",""calle"":" & jEsc(rs("d_map_ad_address")) & ",""barrioG"":" & jEsc(rs("campo12")) & _
		",""ciudad"":" & jEsc(rs("campo15")) & ",""cp"":" & jEsc(rs("d_codigoPostal")) & _
		",""lat"":" & jEsc(rs("latitud")) & ",""lng"":" & jEsc(rs("longitud")) & "}"
	rs.movenext
wend
rs.close : set rs = nothing
conn.close : set conn = nothing

fechaTxt = Right(fecha, 2) & "/" & Mid(fecha, 5, 2) & "/" & Left(fecha, 4)
%><!DOCTYPE html>
<html lang="es">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Mapa &middot; Hoja <%=usuarioID%> &middot; <%=Server.HTMLEncode(entrega)%></title>
	<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
	<style>
		* { box-sizing: border-box; }
		html, body { height: 100%; margin: 0; font-family: 'Inter', -apple-system, 'Segoe UI', Arial, sans-serif; color: #0f172a; }
		.app { display: flex; height: 100%; }
		.side { width: 340px; flex: 0 0 340px; display: flex; flex-direction: column; border-right: 1px solid #e5e9f0; background: #fff; }
		.side__head { padding: 16px 18px; background: #13233a; color: #fff; }
		.side__head small { display: block; color: #f2a516; font-size: 11px; font-weight: 700; letter-spacing: .08em; text-transform: uppercase; }
		.side__head h1 { margin: 4px 0 2px; font-size: 18px; }
		.side__head p { margin: 0; font-size: 13px; color: #cbd5e1; }
		.side__list { flex: 1; overflow-y: auto; padding: 8px; }
		.item { display: flex; gap: 10px; padding: 10px; border-radius: 10px; cursor: pointer; }
		.item:hover, .item.is-sel { background: #f1f5f9; }
		.item.is-off { opacity: .6; cursor: default; }
		.num { flex: 0 0 26px; height: 26px; border-radius: 50%; background: #13233a; color: #fff; font-size: 12px; font-weight: 700; display: flex; align-items: center; justify-content: center; }
		.item.is-approx .num { background: #d97706; }
		.item.is-cp .num { background: #7c3aed; }
		.item.is-off .num { background: #94a3b8; }
		.item__body { min-width: 0; font-size: 13px; }
		.item__body strong { display: block; font-size: 13px; }
		.item__body span { display: block; color: #475569; }
		.item__body em { display: block; color: #b45309; font-style: normal; font-size: 12px; margin-top: 2px; }
		.item__body em.is-cp { color: #7c3aed; }
		.item__body em.is-ok { color: #047857; }
		.item__body em.is-err { color: #b91c1c; }
		.item__body { flex: 1; }
		.fix__open { margin-top: 6px; height: 26px; padding: 0 10px; border: 1px solid #c4b5fd; background: #f5f3ff; color: #6d28d9; border-radius: 7px; font: 600 12px Inter, Arial, sans-serif; cursor: pointer; }
		.fix__open:hover { background: #ede9fe; }
		.fix { margin-top: 8px; padding: 10px; border: 1px solid #e5e9f0; border-radius: 10px; background: #fff; display: grid; gap: 8px; cursor: default; }
		.fix label { display: block; font-size: 11px; font-weight: 600; color: #475569; }
		.fix input { display: block; width: 100%; height: 32px; margin-top: 3px; padding: 0 9px; border: 1px solid #d7dde6; border-radius: 7px; font: 13px Inter, Arial, sans-serif; color: #0f172a; }
		.fix input:focus { outline: 0; border-color: #13233a; box-shadow: 0 0 0 3px rgba(29,50,82,.12); }
		.fix__row { display: grid; grid-template-columns: 1fr 90px; gap: 8px; }
		.fix__btns { display: flex; gap: 6px; }
		.fix__btns button { height: 30px; padding: 0 12px; border-radius: 7px; font: 600 12px Inter, Arial, sans-serif; cursor: pointer; border: 1px solid #d7dde6; background: #fff; color: #334155; }
		.fix__btns .fix__ok { background: #13233a; border-color: #13233a; color: #fff; }
		.fix__btns .fix__ok[disabled] { opacity: .6; }
		.side__foot { padding: 10px 14px; border-top: 1px solid #e5e9f0; font-size: 12px; color: #64748b; display: grid; gap: 4px; }
		.leg { display: inline-flex; align-items: center; gap: 6px; }
		.leg i { width: 10px; height: 10px; border-radius: 50%; display: inline-block; }
		#map { flex: 1; }
		.pin { width: 30px; height: 30px; border-radius: 50% 50% 50% 0; transform: rotate(-45deg); background: #13233a; border: 2px solid #fff; box-shadow: 0 2px 6px rgba(0,0,0,.35); display: flex; align-items: center; justify-content: center; }
		.pin span { transform: rotate(45deg); color: #fff; font: 700 12px Inter, Arial, sans-serif; }
		.pin.is-approx { background: #d97706; }
		.pin.is-cp { background: #7c3aed; }
		.pin.is-sel { background: #f2a516; }
		.pin.is-sel span { color: #13233a; }
		.leaflet-popup-content { font-size: 13px; line-height: 1.4; }
		.leaflet-popup-content b { font-size: 14px; }
		.btn-print { margin-top: 10px; height: 32px; padding: 0 12px; border: 1px solid rgba(255,255,255,.3); background: transparent; color: #fff; border-radius: 8px; font: 600 12px Inter, Arial, sans-serif; cursor: pointer; }
		@media (max-width: 760px) { .app { flex-direction: column-reverse; } .side { width: 100%; flex: 0 0 42%; } }
		@media print { .side { display: none; } }
	</style>
</head>
<body>
<div class="app">
	<aside class="side">
		<div class="side__head">
			<small>Hoja de ruta &middot; <%=fechaTxt%></small>
			<h1><%=Server.HTMLEncode(entrega)%></h1>
			<p id="resumen"><%=n%> gu&iacute;as</p>
			<button class="btn-print" onclick="window.print()">Imprimir mapa</button>
		</div>
		<div class="side__list" id="lista"></div>
		<div class="side__foot">
			<span class="leg"><i style="background:#13233a"></i> Ubicaci&oacute;n cargada</span>
			<span class="leg"><i style="background:#d97706"></i> Buscada por direcci&oacute;n (calle, n&uacute;mero, localidad y CP)</span>
			<span class="leg"><i style="background:#7c3aed"></i> Zona aproximada por c&oacute;digo postal (se puede corregir la direcci&oacute;n)</span>
			<span class="leg"><i style="background:#94a3b8"></i> Sin ubicaci&oacute;n</span>
		</div>
	</aside>
	<div id="map"></div>
</div>

<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
(function () {
	var puntos = [<%=puntos%>];
	var URL_GUARDAR = '<%=Application("Dominio")%>HOJ_Direccion_Guardar.asp';
	var map = L.map('map', { zoomControl: true }).setView([-34.61, -58.44], 11);
	L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
		maxZoom: 19, attribution: '&copy; OpenStreetMap'
	}).addTo(map);

	var lista = document.getElementById('lista'), linea = null, sel = null;
	var cola = [], buscandoAhora = false;

	function esc(t) {
		return String(t == null ? '' : t).replace(/[&<>"']/g, function (c) {
			return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
		});
	}
	function num(v) { var x = parseFloat(String(v || '').replace(',', '.')); return isNaN(x) ? null : x; }
	function valida(lat, lng) { return lat !== null && lng !== null && Math.abs(lat) > 1 && Math.abs(lng) > 1; }
	function clase(p) {
		if (!p.marker) return 'is-off';
		if (p.prec === 'cp') return 'is-cp';
		return p.aprox ? 'is-approx' : '';
	}
	function editable(p) { return p.id && !p.buscando && (!p.marker || p.prec === 'cp'); }

	function icono(p, seleccionado) {
		return L.divIcon({
			className: '', iconSize: [30, 30], iconAnchor: [15, 30], popupAnchor: [0, -28],
			html: '<div class="pin ' + clase(p) + (seleccionado ? ' is-sel' : '') + '"><span>' + p.n + '</span></div>'
		});
	}

	function popup(p) {
		return '<b>' + p.n + '. ' + esc(p.nombre) + '</b><br>' + esc(p.calle || p.dir) + (p.barrioG || p.barrio ? ' (' + esc(p.barrioG || p.barrio) + ')' : '') +
			(p.acl ? '<br><i>' + esc(p.acl) + '</i>' : '') + '<br>Gu&iacute;a ' + esc(p.guia) + (p.tel ? ' &middot; Tel. ' + esc(p.tel) : '') +
			(p.prec === 'cp' ? '<br><span style="color:#7c3aed">Zona aproximada por c&oacute;digo postal ' + esc(p.cp) + '</span>' :
			(p.aprox ? '<br><span style="color:#b45309">Ubicaci&oacute;n buscada por direcci&oacute;n</span>' : ''));
	}

	// ---------- lista ----------
	function htmlItem(p, i) {
		var h = '<div class="item ' + clase(p) + (sel === i ? ' is-sel' : '') + '" data-i="' + i + '"><div class="num">' + p.n + '</div><div class="item__body"><strong>' + esc(p.nombre) +
			'</strong><span>' + esc(p.calle || p.dir) + (p.barrioG || p.barrio ? ' (' + esc(p.barrioG || p.barrio) + ')' : '') + '</span>';
		if (p.buscando) h += '<em>Buscando ubicaci&oacute;n&hellip;</em>';
		else if (p.prec === 'cp') h += '<em class="is-cp">Zona por CP ' + esc(p.cp) + '</em>';
		else if (!p.marker) h += '<em>Sin ubicaci&oacute;n en el mapa</em>';
		if (p.aviso) h += '<em class="' + (p.avisoOk ? 'is-ok' : 'is-err') + '">' + esc(p.aviso) + '</em>';

		if (p.editando) {
			h += '<form class="fix" data-i="' + i + '">' +
				'<label>Direcci&oacute;n<input name="direccion" maxlength="200" value="' + esc(p.calle) + '" placeholder="Calle y n&uacute;mero"></label>' +
				'<div class="fix__row"><label>Barrio<input name="barrio" maxlength="100" value="' + esc(p.barrioG) + '"></label>' +
				'<label class="fix__cp">CP<input name="cp" maxlength="20" value="' + esc(p.cp) + '"></label></div>' +
				'<label>Ciudad<input name="ciudad" maxlength="100" value="' + esc(p.ciudad) + '"></label>' +
				'<div class="fix__btns"><button type="submit" class="fix__ok">Guardar y ubicar</button><button type="button" class="fix__cancel">Cancelar</button></div>' +
				'</form>';
		} else if (editable(p)) {
			h += '<button type="button" class="fix__open">Corregir direcci&oacute;n</button>';
		}
		return h + '</div></div>';
	}

	function dibujarLista() {
		var h = '';
		puntos.forEach(function (p, i) { h += htmlItem(p, i); });
		lista.innerHTML = h;
	}
	function actualizarItem(i) {
		var viejo = lista.querySelector('.item[data-i="' + i + '"]');
		if (!viejo) return;
		var tmp = document.createElement('div');
		tmp.innerHTML = htmlItem(puntos[i], i);
		lista.replaceChild(tmp.firstChild, viejo);
	}

	function seleccionar(i) {
		var p = puntos[i];
		if (!p || !p.marker) return;
		var ant = sel;
		if (ant !== null && puntos[ant].marker) puntos[ant].marker.setIcon(icono(puntos[ant], false));
		sel = i;
		p.marker.setIcon(icono(p, true));
		map.setView(p.marker.getLatLng(), Math.max(map.getZoom(), 16));
		p.marker.openPopup();
		if (ant !== null) actualizarItem(ant);
		actualizarItem(i);
	}

	function ponerMarcador(p, i) {
		if (p.marker) map.removeLayer(p.marker);
		p.marker = L.marker([p.la, p.lo], { icon: icono(p, sel === i) }).addTo(map).bindPopup(popup(p));
		p.marker.on('click', function () { seleccionar(i); });
	}

	function trazar(ajustar) {
		var ll = puntos.filter(function (p) { return p.marker; }).map(function (p) { return p.marker.getLatLng(); });
		if (linea) map.removeLayer(linea);
		if (ll.length > 1) linea = L.polyline(ll, { color: '#13233a', weight: 3, opacity: .55, dashArray: '6 8' }).addTo(map);
		if (ajustar && ll.length) map.fitBounds(L.latLngBounds(ll).pad(0.15));
		var sinUb = puntos.filter(function (p) { return !p.marker; }).length;
		var porCp = puntos.filter(function (p) { return p.prec === 'cp'; }).length;
		document.getElementById('resumen').textContent = puntos.length + ' gu\u00edas' +
			(sinUb ? ' \u00b7 ' + sinUb + ' sin ubicaci\u00f3n' : '') + (porCp ? ' \u00b7 ' + porCp + ' por CP' : '');
	}

	// ---------- clics en la lista ----------
	lista.addEventListener('click', function (e) {
		var it = e.target.closest('.item');
		if (!it) return;
		var i = parseInt(it.getAttribute('data-i'), 10), p = puntos[i];
		if (e.target.closest('.fix__open')) { p.editando = true; p.aviso = ''; actualizarItem(i); var f = lista.querySelector('.fix[data-i="' + i + '"] input'); if (f) f.focus(); return; }
		if (e.target.closest('.fix__cancel')) { p.editando = false; actualizarItem(i); return; }
		if (e.target.closest('.fix')) return;
		seleccionar(i);
	});

	lista.addEventListener('submit', function (e) {
		e.preventDefault();
		var f = e.target, i = parseInt(f.getAttribute('data-i'), 10), p = puntos[i];
		var datos = {
			direccion: f.direccion.value.trim(), barrio: f.barrio.value.trim(),
			ciudad: f.ciudad.value.trim(), cp: f.cp.value.trim()
		};
		if (!datos.direccion) { f.direccion.focus(); return; }
		var btn = f.querySelector('.fix__ok');
		btn.disabled = true; btn.textContent = 'Guardando\u2026';

		var body = 'accion=direccion&id=' + encodeURIComponent(p.id) +
			'&direccion=' + encodeURIComponent(datos.direccion) + '&barrio=' + encodeURIComponent(datos.barrio) +
			'&ciudad=' + encodeURIComponent(datos.ciudad) + '&cp=' + encodeURIComponent(datos.cp);
		fetch(URL_GUARDAR, { method: 'POST', credentials: 'same-origin', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: body })
			.then(function (r) { if (!r.ok) throw ('error ' + r.status); return r.text(); })
			.then(function (t) {
				if (t.trim() !== 'ok') throw ('respuesta: ' + t.trim().slice(0, 40));
				p.calle = datos.direccion; p.dir = datos.direccion; p.barrioG = datos.barrio; p.barrio = datos.barrio;
				p.ciudad = datos.ciudad; p.cp = datos.cp;
				p.editando = false; p.corregida = true; p.aviso = '';
				if (p.marker) { map.removeLayer(p.marker); p.marker = null; }
				p.prec = null; p.aprox = false; p.buscando = true;
				actualizarItem(i);
				trazar(false);
				cola.unshift(i);       // se busca antes que las dem\u00e1s
				arrancar();
			})
			.catch(function (err) {
				btn.disabled = false; btn.textContent = 'Guardar y ubicar';
				p.aviso = 'No se pudo guardar (' + err + ')'; p.avisoOk = false;
				var em = f.parentNode.querySelector('em.is-err');
				if (!em) { em = document.createElement('em'); em.className = 'is-err'; f.parentNode.insertBefore(em, f); }
				em.textContent = p.aviso;
			});
	});

	// ---------- b\u00fasqueda en OpenStreetMap (Nominatim): m\u00e1ximo 1 consulta por segundo ----------
	function limpiarCalle(c) {
		c = String(c || '').replace(/\s+/g, ' ').trim();
		var m = c.match(/^(.*?\d+)/);          // "Av. nazca 580 7" -> "Av. nazca 580" (saca piso/depto)
		return m ? m[1] : c;
	}
	function normCiudad(c) {
		c = String(c || '').trim();
		if (/^(c\.?a\.?b\.?a\.?|capital( federal)?|ciudad aut(o|\u00f3)noma( de buenos aires)?)$/i.test(c)) return 'Ciudad Aut\u00f3noma de Buenos Aires';
		return c;
	}
	function cp4(c) { var m = String(c || '').match(/\d{4}/); return m ? m[0] : ''; }

	function pasos(p) {
		var calle = limpiarCalle(p.calle || p.dir), ciudad = normCiudad(p.ciudad), barrio = String(p.barrioG || p.barrio || '').trim(), cp = cp4(p.cp);
		var base = 'https://nominatim.openstreetmap.org/search?format=json&limit=1&countrycodes=ar&addressdetails=0';
		var l = [];
		var loc = ciudad || barrio;
		if (calle && loc && cp) l.push({ url: base + '&street=' + encodeURIComponent(calle) + '&city=' + encodeURIComponent(loc) + '&postalcode=' + cp, prec: 'dir' });
		if (calle && barrio && ciudad && barrio.toLowerCase() !== ciudad.toLowerCase())
			l.push({ url: base + '&q=' + encodeURIComponent(calle + ', ' + barrio + ', ' + ciudad + ', Argentina'), prec: 'dir' });
		if (calle && loc) l.push({ url: base + '&street=' + encodeURIComponent(calle) + '&city=' + encodeURIComponent(loc), prec: 'dir' });
		if (calle) l.push({ url: base + '&q=' + encodeURIComponent([calle, barrio, ciudad].filter(Boolean).join(', ') + ', Argentina'), prec: 'dir' });
		else if (p.buscar) l.push({ url: base + '&q=' + encodeURIComponent(p.buscar + ', Argentina'), prec: 'dir' });
		if (cp) l.push({ url: base + '&postalcode=' + cp + (loc ? '&city=' + encodeURIComponent(loc) : ''), prec: 'cp' });
		if (cp && loc) l.push({ url: base + '&postalcode=' + cp, prec: 'cp' });
		var vistos = {};
		return l.filter(function (x) { if (vistos[x.url]) return false; vistos[x.url] = 1; return true; });
	}

	function guardarCoordenadas(p) {
		// s\u00f3lo cuando la direcci\u00f3n fue corregida a mano y se ubic\u00f3 por direcci\u00f3n (no por CP)
		var body = 'accion=coords&id=' + encodeURIComponent(p.id) + '&lat=' + p.la + '&lng=' + p.lo;
		return fetch(URL_GUARDAR, { method: 'POST', credentials: 'same-origin', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: body })
			.then(function (r) { return r.text(); })
			.then(function (t) { return t.trim() === 'ok'; })
			.catch(function () { return false; });
	}

	function terminar(i, p, encontrado) {
		p.buscando = false;
		if (p.corregida) {
			p.avisoOk = encontrado && p.prec !== 'cp';
			p.aviso = !encontrado ? 'Direcci\u00f3n guardada, pero no se encontr\u00f3 en el mapa' :
				(p.prec === 'cp' ? 'Direcci\u00f3n guardada; sigue ubicada s\u00f3lo por CP' : '\u2713 Direcci\u00f3n guardada y ubicada');
			if (p.avisoOk) {
				guardarCoordenadas(p).then(function (ok) { if (ok) { p.aviso = '\u2713 Direcci\u00f3n y ubicaci\u00f3n guardadas'; actualizarItem(i); } });
			}
			p.corregida = false;
			if (encontrado) setTimeout(function () { seleccionar(i); }, 50);
		}
		actualizarItem(i);
		trazar(!cola.length && !buscandoAhora);
		setTimeout(function () { buscandoAhora = false; arrancar(); }, 1100);
	}

	function intentar(i, p, l, k) {
		if (k >= l.length) { terminar(i, p, false); return; }
		fetch(l[k].url)
			.then(function (r) { return r.json(); })
			.then(function (d) {
				if (d && d.length) {
					p.la = parseFloat(d[0].lat); p.lo = parseFloat(d[0].lon); p.aprox = true; p.prec = l[k].prec;
					ponerMarcador(p, i);
					terminar(i, p, true);
				} else {
					setTimeout(function () { intentar(i, p, l, k + 1); }, 1100);
				}
			})
			.catch(function () { setTimeout(function () { intentar(i, p, l, k + 1); }, 1100); });
	}

	function arrancar() {
		if (buscandoAhora || !cola.length) return;
		buscandoAhora = true;
		var i = cola.shift();
		intentar(i, puntos[i], pasos(puntos[i]), 0);
	}

	// 1) puntos con coordenadas cargadas; 2) el resto a la cola de b\u00fasqueda
	puntos.forEach(function (p, i) {
		p.la = num(p.lat); p.lo = num(p.lng);
		if (valida(p.la, p.lo)) ponerMarcador(p, i);
		else if (p.buscar || p.dir || p.calle || p.cp) { p.buscando = true; cola.push(i); }
	});
	dibujarLista();
	trazar(true);
	arrancar();
})();
</script>
</body>
</html>
