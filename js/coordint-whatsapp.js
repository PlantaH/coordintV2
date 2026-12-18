/* ============================================================================
   CoordInt - Modulo WhatsApp (pantalla)
   Habla con WSP_Mensajes_XHR.asp; hoy en modo simulacion.
   ============================================================================ */
(function () {
	'use strict';

	var URL_XHR = 'WSP_Mensajes_XHR.asp';
	var POLL_MS = 2500;

	var el = function (id) { return document.getElementById(id); };
	var raiz = el('wsp');
	if (!raiz) return;

	var puedeEnviar = raiz.getAttribute('data-enviar') === '1';
	var st = { cur: 0, ult: 0, contactos: [], noLeidos: -1, ocupado: false, escribiendo: false };
	var sonido = null;
	try { sonido = new Audio('ping4.mp3'); } catch (e) { sonido = null; }

	function iniciales(n) {
		var p = String(n || '').trim().split(/\s+/), r = '';
		for (var i = 0; i < p.length && r.length < 2; i++) if (p[i]) r += p[i].charAt(0).toUpperCase();
		return r || '?';
	}

	function api(datos) {
		var body = new URLSearchParams();
		Object.keys(datos).forEach(function (k) { body.append(k, datos[k]); });
		return fetch(URL_XHR, {
			method: 'POST',
			body: body,
			credentials: 'same-origin',
			headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' }
		}).then(function (r) {
			if (r.status === 401) { window.location.href = 'login/'; throw new Error('sesion'); }
			return r.json().then(function (j) {
				if (!r.ok) throw new Error(j && j.error ? j.error : 'Error ' + r.status);
				return j;
			});
		});
	}

	/* ---------- Lista de contactos ---------- */
	function pintarLista() {
		var q = el('wspBuscar').value.trim().toLowerCase();
		var lista = el('wspLista');
		lista.innerHTML = '';
		var n = 0;
		st.contactos.forEach(function (c) {
			var id = c[0], nombre = c[1], tel = c[2], nl = c[3], txt = c[4], hora = c[5], dir = c[6];
			if (q && nombre.toLowerCase().indexOf(q) < 0 && tel.indexOf(q) < 0) return;
			n++;
			var it = document.createElement('div');
			it.className = 'wsp-item' + (id === st.cur ? ' is-active' : '');

			var av = document.createElement('div');
			av.className = 'wsp-av';
			av.textContent = iniciales(nombre);

			var body = document.createElement('div');
			body.className = 'wsp-item-body';
			var top = document.createElement('div');
			top.className = 'wsp-item-top';
			var nm = document.createElement('span');
			nm.className = 'wsp-item-name';
			nm.textContent = nombre;
			var hr = document.createElement('span');
			hr.className = 'wsp-item-time';
			hr.textContent = hora;
			top.appendChild(nm); top.appendChild(hr);

			var bot = document.createElement('div');
			bot.className = 'wsp-item-bot';
			var pv = document.createElement('span');
			pv.className = 'wsp-item-prev';
			if (dir === 'out') { var ck = document.createElement('i'); ck.className = 'fa fa-check'; pv.appendChild(ck); }
			pv.appendChild(document.createTextNode(txt || tel));
			bot.appendChild(pv);
			if (nl > 0 && id !== st.cur) {
				var cn = document.createElement('span');
				cn.className = 'wsp-count';
				cn.textContent = nl;
				bot.appendChild(cn);
			}
			body.appendChild(top); body.appendChild(bot);
			it.appendChild(av); it.appendChild(body);
			it.addEventListener('click', function () { abrir(id); });
			lista.appendChild(it);
		});
		if (!n) {
			var v = document.createElement('div');
			v.className = 'wsp-empty';
			v.textContent = q ? 'Sin resultados' : 'Sin conversaciones';
			lista.appendChild(v);
		}
	}

	/* ---------- Encabezado del chat ---------- */
	function contacto(id) {
		for (var i = 0; i < st.contactos.length; i++) if (st.contactos[i][0] === id) return st.contactos[i];
		return null;
	}

	function pintarEncabezado() {
		var c = contacto(st.cur);
		var est = el('wspEstado');
		if (!c) {
			el('wspAvatar').textContent = '-';
			el('wspNombre').textContent = 'Seleccion\u00e1 un contacto';
			est.textContent = '\u00a0';
			return;
		}
		el('wspAvatar').textContent = iniciales(c[1]);
		el('wspNombre').textContent = c[1];
		est.textContent = st.escribiendo ? 'escribiendo\u2026' : c[2] + ' \u00b7 en l\u00ednea';
		est.className = 'wsp-head-stat' + (st.escribiendo ? ' is-typing' : '');
	}

	/* ---------- Mensajes ---------- */
	function quitarTyping() {
		var t = el('wspTyping');
		if (t) t.parentNode.removeChild(t);
	}

	function agregarMensajes(msgs) {
		var cont = el('wspMsgs');
		var abajo = cont.scrollHeight - cont.scrollTop - cont.clientHeight < 60;
		quitarTyping();
		msgs.forEach(function (m) {
			var id = m[0], dir = m[1], txt = m[2], hora = m[3];
			if (id <= st.ult) return;
			var b = document.createElement('div');
			b.className = 'wsp-b ' + (dir === 'out' ? 'wsp-b-out' : 'wsp-b-in');
			b.appendChild(document.createTextNode(txt));
			var meta = document.createElement('span');
			meta.className = 'wsp-b-meta';
			meta.appendChild(document.createTextNode(hora));
			if (dir === 'out') { var ck = document.createElement('i'); ck.className = 'fa fa-check'; meta.appendChild(ck); var ck2 = document.createElement('i'); ck2.className = 'fa fa-check'; ck2.style.marginLeft = '-6px'; meta.appendChild(ck2); }
			b.appendChild(meta);
			cont.appendChild(b);
			st.ult = id;
			abajo = abajo || dir === 'out';
		});
		if (st.escribiendo) {
			var t = document.createElement('div');
			t.className = 'wsp-typing';
			t.id = 'wspTyping';
			t.innerHTML = '<span></span><span></span><span></span>';
			cont.appendChild(t);
		}
		if (abajo || msgs.length) cont.scrollTop = cont.scrollHeight;
	}

	/* ---------- Badge del menu ---------- */
	function badgeMenu(n) {
		var a = document.querySelector('.main-sidebar a[href^="whatsapp/"]');
		if (!a) return;
		var b = a.querySelector('.wsp-menu-badge');
		if (!b) { b = document.createElement('span'); b.className = 'wsp-menu-badge'; a.appendChild(b); }
		b.textContent = n;
		b.style.display = n > 0 ? '' : 'none';
	}

	function aplicar(d, reset) {
		if (d.actual !== st.cur) return;
		st.contactos = d.contactos || [];
		st.escribiendo = !!d.escribiendo;
		if (reset) { el('wspMsgs').innerHTML = ''; st.ult = 0; }
		agregarMensajes(d.mensajes || []);
		pintarLista();
		pintarEncabezado();
		if (st.noLeidos >= 0 && d.noLeidos > st.noLeidos && sonido) {
			sonido.play().catch(function () {});
		}
		st.noLeidos = d.noLeidos;
		badgeMenu(d.noLeidos);
		document.title = (d.noLeidos > 0 ? '(' + d.noLeidos + ') ' : '') + document.title.replace(/^\(\d+\)\s/, '');
	}

	function abrir(id) {
		st.cur = id;
		st.ult = 0;
		st.escribiendo = false;
		raiz.classList.add('wsp--chat');
		el('wspError').textContent = '';
		pintarLista();
		pintarEncabezado();
		el('wspMsgs').innerHTML = '';
		return api({ a: 'chat', c: id }).then(function (d) { aplicar(d, true); }).catch(mostrarError);
	}

	function mostrarError(e) {
		if (e && e.message === 'sesion') return;
		el('wspError').textContent = (e && e.message) ? e.message : 'No se pudo conectar. Reintentando\u2026';
	}

	function poll() {
		if (st.ocupado || document.hidden) return;
		st.ocupado = true;
		api({ a: 'poll', c: st.cur, u: st.ult })
			.then(function (d) { aplicar(d, false); if (el('wspError').textContent.indexOf('conectar') >= 0) el('wspError').textContent = ''; })
			.catch(mostrarError)
			.then(function () { st.ocupado = false; });
	}

	function enviar(texto) {
		st.ocupado = true;
		return api({ a: 'enviar', c: st.cur, u: st.ult, t: texto })
			.then(function (d) { aplicar(d, false); })
			.catch(mostrarError)
			.then(function () { st.ocupado = false; });
	}

	/* ---------- Eventos ---------- */
	el('wspForm').addEventListener('submit', function (ev) {
		ev.preventDefault();
		var inp = el('wspTexto');
		var t = inp.value.trim();
		if (!st.cur) { el('wspError').textContent = 'Eleg\u00ed un contacto primero'; return; }
		if (!t) { el('wspError').textContent = 'Escrib\u00ed un mensaje primero'; inp.focus(); return; }
		el('wspError').textContent = '';
		inp.value = '';
		enviar(t);
		inp.focus();
	});
	el('wspTexto').addEventListener('input', function () { el('wspError').textContent = ''; });
	el('wspBuscar').addEventListener('input', pintarLista);
	el('wspVolver').addEventListener('click', function () { raiz.classList.remove('wsp--chat'); });
	el('wspAdjuntar').addEventListener('click', function () { el('wspError').textContent = 'Adjuntar archivos estar\u00e1 disponible con la API real.'; });

	el('wspNuevoBtn').addEventListener('click', function () {
		el('wspNuevoNombre').value = '';
		el('wspNuevoTel').value = '';
		el('wspNuevoMsg').value = '';
		el('wspNuevoError').textContent = '';
		$('#wspModalNuevo').modal('show');
		setTimeout(function () { el('wspNuevoNombre').focus(); }, 300);
	});

	el('wspNuevoOk').addEventListener('click', function () {
		var n = el('wspNuevoNombre').value.trim();
		var t = el('wspNuevoTel').value.trim();
		var m = el('wspNuevoMsg').value.trim();
		var err = el('wspNuevoError');
		if (!n) { err.textContent = 'Ingres\u00e1 el nombre'; return; }
		if (!/^\+?[0-9 \-]{6,25}$/.test(t)) { err.textContent = 'Ingres\u00e1 un tel\u00e9fono v\u00e1lido'; return; }
		if (!m) { err.textContent = 'Escrib\u00ed el mensaje'; return; }
		err.textContent = '';
		st.ocupado = true;
		api({ a: 'nuevo', n: n, t: t })
			.then(function (d) {
				$('#wspModalNuevo').modal('hide');
				st.cur = d.actual;
				st.ult = 0;
				aplicar(d, true);
				raiz.classList.add('wsp--chat');
				return enviar(m);
			})
			.catch(function (e) { err.textContent = e.message; st.ocupado = false; });
	});

	if (!puedeEnviar) {
		el('wspForm').style.display = 'none';
		el('wspNuevoBtn').style.display = 'none';
		var aviso = document.createElement('div');
		aviso.className = 'wsp-solo-lectura';
		aviso.textContent = 'Ten\u00e9s permiso de consulta. Para enviar mensajes necesit\u00e1s permiso de alta o modificaci\u00f3n.';
		el('wspForm').parentNode.insertBefore(aviso, el('wspForm'));
	}

	/* ---------- Inicio ---------- */
	api({ a: 'lista' })
		.then(function (d) {
			aplicar(d, true);
			if (st.contactos.length && window.matchMedia('(min-width: 768px)').matches) abrir(st.contactos[0][0]);
		})
		.catch(mostrarError)
		.then(function () { setInterval(poll, POLL_MS); });
})();
