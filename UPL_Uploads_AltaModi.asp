<!DOCTYPE html>
<html lang="es">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Importar archivo de gu&iacute;as &middot; CoordInt</title>
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
	<style>
		* { box-sizing: border-box; }
		body { margin: 0; font-family: 'Inter', -apple-system, 'Segoe UI', Roboto, Arial, sans-serif; background: #f4f6f9; color: #0f172a; -webkit-font-smoothing: antialiased; }
		.wrap { max-width: 560px; margin: 0 auto; padding: 24px 20px; }
		.head { display: flex; align-items: center; gap: 14px; margin-bottom: 20px; }
		.head__ic { width: 46px; height: 46px; border-radius: 12px; background: #13233a; color: #f2a516; display: flex; align-items: center; justify-content: center; flex: 0 0 46px; }
		.head h1 { margin: 0; font-size: 20px; font-weight: 700; letter-spacing: -.01em; }
		.head p { margin: 2px 0 0; color: #64748b; font-size: 13px; }
		.card { background: #fff; border: 1px solid #e5e9f0; border-radius: 16px; padding: 20px; box-shadow: 0 1px 3px rgba(15,23,42,.05); }

		.drop { position: relative; display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; gap: 8px; padding: 30px 20px; border: 2px dashed #cbd5e1; border-radius: 14px; background: #f8fafc; cursor: pointer; transition: border-color .15s, background .15s; }
		.drop:hover, .drop.is-over { border-color: #13233a; background: #eef2f8; }
		.drop input { position: absolute; inset: 0; opacity: 0; cursor: pointer; }
		.drop__ic { width: 52px; height: 52px; border-radius: 50%; background: #fff; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; color: #13233a; margin-bottom: 4px; }
		.drop strong { font-size: 15px; }
		.drop span { font-size: 13px; color: #64748b; }
		.drop span u { color: #1d3252; font-weight: 600; text-decoration: none; }

		.file { display: none; align-items: center; gap: 12px; margin-top: 14px; padding: 12px 14px; border: 1px solid #a7f3d0; background: #ecfdf5; border-radius: 12px; }
		.file.is-on { display: flex; }
		.file__ic { width: 38px; height: 38px; border-radius: 10px; background: #059669; color: #fff; display: flex; align-items: center; justify-content: center; flex: 0 0 38px; }
		.file__name { font-weight: 600; font-size: 14px; word-break: break-all; }
		.file__size { font-size: 12px; color: #047857; }
		.file__x { margin-left: auto; border: 0; background: transparent; color: #64748b; cursor: pointer; font-size: 20px; line-height: 1; padding: 4px 8px; border-radius: 8px; }
		.file__x:hover { background: #d1fae5; color: #0f172a; }
		.err { display: none; margin-top: 12px; padding: 10px 12px; border-radius: 10px; background: #fef2f2; border: 1px solid #fecaca; color: #991b1b; font-size: 13px; }
		.err.is-on { display: block; }

		.reqs { list-style: none; margin: 18px 0 0; padding: 0; display: grid; gap: 8px; font-size: 13px; color: #475569; }
		.reqs li { display: flex; gap: 8px; align-items: flex-start; }
		.reqs li::before { content: ""; flex: 0 0 6px; height: 6px; margin-top: 7px; border-radius: 50%; background: #f2a516; }

		.actions { display: flex; gap: 10px; justify-content: flex-end; margin-top: 20px; }
		.btn { display: inline-flex; align-items: center; justify-content: center; gap: 8px; height: 44px; padding: 0 20px; border-radius: 10px; font-family: inherit; font-size: 14px; font-weight: 600; cursor: pointer; border: 1px solid transparent; }
		.btn--ghost { background: #fff; border-color: #d7dde6; color: #334155; }
		.btn--ghost:hover { background: #f8fafc; }
		.btn--primary { background: #13233a; color: #fff; box-shadow: 0 8px 18px -10px rgba(19,35,58,.7); }
		.btn--primary:hover { background: #1d3252; }
		.btn--primary[disabled] { background: #94a3b8; box-shadow: none; cursor: default; }

		.busy { display: none; position: fixed; inset: 0; background: rgba(244,246,249,.94); z-index: 10; align-items: center; justify-content: center; flex-direction: column; text-align: center; padding: 24px; }
		.busy.is-on { display: flex; }
		.spin { width: 44px; height: 44px; border: 4px solid #e2e8f0; border-top-color: #13233a; border-radius: 50%; animation: s .8s linear infinite; margin-bottom: 16px; }
		@keyframes s { to { transform: rotate(360deg); } }
		.busy strong { font-size: 17px; }
		.busy p { margin: 6px 0 0; color: #64748b; font-size: 14px; max-width: 360px; }
	</style>
</head>
<body>
	<div class="wrap">
		<div class="head">
			<div class="head__ic">
				<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg>
			</div>
			<div>
				<h1>Importar archivo de gu&iacute;as</h1>
				<p>Tarjeta Naranja &middot; se crea un lote nuevo con las gu&iacute;as del archivo</p>
			</div>
		</div>

		<form class="card" id="frm" action="UPL_Uploads_AltaModi_Upload.asp" method="post" enctype="multipart/form-data">
			<label class="drop" id="drop">
				<input type="file" name="fileCSV" id="fileCSV" accept=".csv" required>
				<div class="drop__ic">
					<svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="12" y1="18" x2="12" y2="12"/><polyline points="9 15 12 12 15 15"/></svg>
				</div>
				<strong>Arrastr&aacute; el archivo ac&aacute;</strong>
				<span>o <u>hac&eacute; clic para elegirlo</u> &middot; s&oacute;lo archivos .csv</span>
			</label>

			<div class="file" id="file">
				<div class="file__ic">
					<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
				</div>
				<div>
					<div class="file__name" id="fileName"></div>
					<div class="file__size" id="fileSize"></div>
				</div>
				<button type="button" class="file__x" id="fileX" title="Quitar archivo">&times;</button>
			</div>
			<div class="err" id="err"></div>

			<ul class="reqs">
				<li>Archivo .csv con los campos separados por punto y coma (;).</li>
				<li>La primera fila tiene los t&iacute;tulos de las columnas y no se importa.</li>
				<li>Archivos grandes pueden tardar unos minutos: no cierres la ventana mientras se procesa.</li>
			</ul>

			<div class="actions">
				<button type="button" class="btn btn--ghost" onclick="window.close()">Cancelar</button>
				<button type="submit" class="btn btn--primary" id="btn" disabled>
					<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg>
					Importar
				</button>
			</div>
		</form>
	</div>

	<div class="busy" id="busy">
		<div class="spin"></div>
		<strong>Procesando el archivo&hellip;</strong>
		<p>Estamos cargando las gu&iacute;as en el sistema. No cierres esta ventana.</p>
	</div>

	<script>
	(function () {
		var inp = document.getElementById('fileCSV'), drop = document.getElementById('drop'),
			box = document.getElementById('file'), btn = document.getElementById('btn'), err = document.getElementById('err');

		function tam(b) {
			if (b < 1024) return b + ' bytes';
			if (b < 1048576) return (b / 1024).toFixed(1).replace('.', ',') + ' KB';
			return (b / 1048576).toFixed(1).replace('.', ',') + ' MB';
		}
		function mostrar() {
			var f = inp.files && inp.files[0];
			err.className = 'err';
			if (!f) { box.className = 'file'; btn.disabled = true; drop.style.display = ''; return; }
			if (!/\.csv$/i.test(f.name)) {
				err.textContent = 'El archivo "' + f.name + '" no es .csv. Elegí un archivo .csv.';
				err.className = 'err is-on';
				inp.value = ''; box.className = 'file'; btn.disabled = true; return;
			}
			document.getElementById('fileName').textContent = f.name;
			document.getElementById('fileSize').textContent = tam(f.size);
			box.className = 'file is-on';
			drop.style.display = 'none';
			btn.disabled = false;
		}

		inp.addEventListener('change', mostrar);
		document.getElementById('fileX').addEventListener('click', function () { inp.value = ''; mostrar(); });

		['dragenter', 'dragover'].forEach(function (ev) {
			drop.addEventListener(ev, function (e) { e.preventDefault(); drop.classList.add('is-over'); });
		});
		['dragleave', 'drop'].forEach(function (ev) {
			drop.addEventListener(ev, function () { drop.classList.remove('is-over'); });
		});
		drop.addEventListener('drop', function (e) {
			e.preventDefault();
			if (e.dataTransfer && e.dataTransfer.files.length) { inp.files = e.dataTransfer.files; mostrar(); }
		});

		document.getElementById('frm').addEventListener('submit', function () {
			btn.disabled = true;
			document.getElementById('busy').className = 'busy is-on';
		});
	})();
	</script>
</body>
</html>
