<%
'------------------------------------------------------------------
' Reporte de hoja de ruta: elegir repartidor y fecha de asignacion.
' El reporte (RPT_Reporte_Hoja_Imprimir.asp) se abre en otra pestana.
'------------------------------------------------------------------
fechaHoyISO = Year(Date) & "-" & Right("0" & Month(Date), 2) & "-" & Right("0" & Day(Date), 2)
fechaAyerISO = Year(Date - 1) & "-" & Right("0" & Month(Date - 1), 2) & "-" & Right("0" & Day(Date - 1), 2)
%>
<style>
	/* overflow visible: la lista de repartidores se despliega por fuera de la tarjeta */
	.rh-card { max-width:860px; overflow:visible; }
	.rh-form { display:grid; grid-template-columns:minmax(0,1fr) 230px; gap:18px; align-items:start; }
	.rh-form label { display:block; margin:0 0 6px; font-size:13px; font-weight:600; color:#334155; }
	.rh-form .form-control { width:100%; height:46px; margin:0; border-radius:10px; font-size:15px; line-height:normal; }
	.rh-combo { position:relative; }
	.rh-combo > .fa { position:absolute; left:15px; top:16px; color:#94a3b8; pointer-events:none; }
	.rh-combo input.form-control { padding-left:40px; }
	.rh-lista { display:none; position:absolute; left:0; right:0; top:52px; z-index:50; max-height:290px; overflow-y:auto; margin:0; padding:6px; list-style:none; background:#fff; border:1px solid #d7dde6; border-radius:12px; box-shadow:var(--shadow-lg); }
	.rh-lista.is-open { display:block; }
	.rh-lista li { padding:9px 12px; border-radius:8px; font-size:14px; cursor:pointer; }
	.rh-lista li.is-act { background:#eef2f7; }
	.rh-lista li.is-sel { font-weight:700; }
	.rh-lista li.rh-vacio { color:#64748b; cursor:default; }
	.rh-dias { display:flex; gap:8px; margin-top:8px; }
	.rh-dias button { height:34px; padding:0 14px; border:1px solid #d7dde6; border-radius:8px; background:#fff; color:#475569; font-size:13px; font-weight:600; }
	.rh-dias button:hover { background:#f8fafc; }
	.rh-dias button.is-on { background:#fff8eb; border-color:#fde3a7; color:#b45309; }
	.rh-error { display:none; margin-top:6px; font-size:13px; font-weight:600; color:#b91c1c; }
	.rh-pie { display:flex; align-items:center; justify-content:space-between; gap:16px; margin-top:22px; padding-top:18px; border-top:1px solid #e5e9f0; }
	.rh-pie p { margin:0; font-size:13px; color:#64748b; }
	@media (max-width:767px) {
		.rh-form { grid-template-columns:minmax(0,1fr); }
		.rh-pie { flex-direction:column; align-items:stretch; }
	}
</style>

<div class="content-wrapper ci-dash">

	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Reportes &middot; Hoja de ruta</div>
			<h1 class="ci-page-title">Reporte de hoja de ruta</h1>
			<p class="ci-page-sub">Eleg&iacute; un repartidor y la fecha de asignaci&oacute;n para ver e imprimir su hoja.</p>
		</div>
	</section>

	<section class="content ci-content">
		<div class="ci-card rh-card">
			<div class="ci-card__head">
				<h3><i class="fa fa-print"></i> Datos de la hoja</h3>
			</div>

			<form method="post" id="formABM" target="_blank" action="RPT_Reporte_Hoja_Imprimir.asp" autocomplete="off">
				<input type="hidden" name="boton" value="ACEPTAR">

				<div class="rh-form">
					<div>
						<label for="usuarioID" id="rh-label">Repartidor</label>
						<div class="rh-combo" id="rh-combo">
							<select name="usuarioID" id="usuarioID" class="form-control">
								<option value="">Eleg&iacute; un repartidor</option>
								<%set pa = conn.execute("select usuarioID, apellido, nombre from usuarios order by apellido, nombre")
								while not pa.eof%>
								<option value="<%=pa("usuarioID")%>"><%=Server.HTMLEncode(Trim(Trim("" & pa("apellido")) & " " & Trim("" & pa("nombre"))))%></option>
								<%pa.movenext
								wend
								pa.close
								set pa = nothing%>
							</select>
						</div>
						<div class="rh-error" id="rh-error" role="alert">Eleg&iacute; un repartidor de la lista.</div>
					</div>

					<div>
						<label for="fechaDesde">Fecha de asignaci&oacute;n</label>
						<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" value="<%=fechaHoyISO%>" required>
						<div class="rh-dias" id="rh-dias">
							<button type="button" data-fecha="<%=fechaHoyISO%>">Hoy</button>
							<button type="button" data-fecha="<%=fechaAyerISO%>">Ayer</button>
						</div>
					</div>
				</div>

				<div class="rh-pie">
					<p>Se abre en otra pesta&ntilde;a. Desde ah&iacute; la imprim&iacute;s con o sin car&aacute;tula.</p>
					<button type="submit" class="ci-btn-asignar"><i class="fa fa-file-text-o"></i> Ver hoja</button>
				</div>
			</form>
		</div>
	</section>
</div>
<!-- /.content-wrapper -->

<script>
(function () {
	var form = document.getElementById('formABM');
	var select = document.getElementById('usuarioID');
	var fecha = document.getElementById('fechaDesde');
	var error = document.getElementById('rh-error');
	var combo = document.getElementById('rh-combo');
	var opciones = [], visibles = [], activo = -1;

	// Hoy / Ayer
	var dias = document.querySelectorAll('#rh-dias button');
	function marcarDia() { for (var i = 0; i < dias.length; i++) dias[i].classList.toggle('is-on', dias[i].getAttribute('data-fecha') === fecha.value); }
	for (var d = 0; d < dias.length; d++) dias[d].addEventListener('click', function () { fecha.value = this.getAttribute('data-fecha'); marcarDia(); });
	fecha.addEventListener('input', marcarDia);
	marcarDia();

	// Buscador de repartidor sobre el select (sin importar acentos ni mayusculas)
	function clave(t) { return t.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase(); }
	for (var i = 0; i < select.options.length; i++) {
		var o = select.options[i];
		if (o.value) opciones.push({ id: o.value, texto: o.text, clave: clave(o.text + ' ' + o.value) });
	}

	var input = document.createElement('input');
	input.type = 'text'; input.id = 'rh-buscar'; input.className = 'form-control';
	input.placeholder = 'Escrib\u00ED el nombre del repartidor';
	input.setAttribute('role', 'combobox');
	input.setAttribute('aria-autocomplete', 'list');
	input.setAttribute('aria-controls', 'rh-lista');
	input.setAttribute('aria-expanded', 'false');
	var icono = document.createElement('i');
	icono.className = 'fa fa-search';
	var lista = document.createElement('ul');
	lista.id = 'rh-lista'; lista.className = 'rh-lista';
	lista.setAttribute('role', 'listbox');
	combo.appendChild(icono); combo.appendChild(input); combo.appendChild(lista);
	select.style.display = 'none';
	document.getElementById('rh-label').htmlFor = 'rh-buscar';

	function textoElegido() { return select.value ? select.options[select.selectedIndex].text : ''; }
	function marcar(n) {
		activo = n;
		var li = lista.querySelectorAll('li[data-n]');
		for (var i = 0; i < li.length; i++) li[i].classList.toggle('is-act', i === n);
		if (li[n]) { li[n].scrollIntoView({ block: 'nearest' }); input.setAttribute('aria-activedescendant', li[n].id); }
		else input.removeAttribute('aria-activedescendant');
	}
	function abrir(filtro) {
		var partes = clave(filtro || '').split(/\s+/);
		visibles = opciones.filter(function (o) { return partes.every(function (p) { return o.clave.indexOf(p) > -1; }); });
		lista.innerHTML = '';
		visibles.forEach(function (o, n) {
			var li = document.createElement('li');
			li.id = 'rh-op-' + n; li.setAttribute('data-n', n); li.setAttribute('role', 'option');
			li.setAttribute('aria-selected', o.id === select.value ? 'true' : 'false');
			li.textContent = o.texto;
			if (o.id === select.value) li.className = 'is-sel';
			lista.appendChild(li);
		});
		if (!visibles.length) {
			var v = document.createElement('li');
			v.className = 'rh-vacio'; v.textContent = 'No hay repartidores con ese nombre';
			lista.appendChild(v);
		}
		lista.classList.add('is-open');
		input.setAttribute('aria-expanded', 'true');
		marcar(filtro && visibles.length ? 0 : -1);
	}
	function cerrar() { lista.classList.remove('is-open'); input.setAttribute('aria-expanded', 'false'); input.removeAttribute('aria-activedescendant'); }
	function abierta() { return lista.classList.contains('is-open'); }
	function elegir(o) { select.value = o.id; input.value = o.texto; error.style.display = 'none'; cerrar(); }

	input.addEventListener('focus', function () { input.select(); abrir(''); });
	input.addEventListener('click', function () { if (!abierta()) abrir(''); });
	input.addEventListener('input', function () { select.value = ''; error.style.display = 'none'; abrir(input.value.trim()); });
	input.addEventListener('blur', function () {
		cerrar();
		// Si escribio el nombre completo y es uno solo, se toma como elegido
		var iguales = opciones.filter(function (o) { return clave(o.texto) === clave(input.value.trim()); });
		if (!select.value && iguales.length === 1) elegir(iguales[0]);
	});
	input.addEventListener('keydown', function (e) {
		if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
			e.preventDefault();
			if (!abierta()) { abrir(''); return; }
			if (visibles.length) marcar((activo + (e.key === 'ArrowDown' ? 1 : (activo < 0 ? 0 : -1)) + visibles.length) % visibles.length);
		} else if (e.key === 'Enter' && abierta() && visibles[activo]) {
			e.preventDefault();
			elegir(visibles[activo]);
		} else if (e.key === 'Escape') cerrar();
	});
	// mousedown y no click: se elige antes de que el campo pierda el foco
	lista.addEventListener('mousedown', function (e) {
		e.preventDefault();
		var li = e.target.closest('li[data-n]');
		if (li) elegir(visibles[li.getAttribute('data-n')]);
	});

	form.addEventListener('submit', function (e) {
		if (select.value) return;
		e.preventDefault();
		error.style.display = 'block';
		input.focus();
	});
	// Al volver con "atras" el navegador puede conservar el repartidor elegido
	window.addEventListener('pageshow', function () { input.value = textoElegido(); marcarDia(); });
})();
</script>
