/* ==========================================================================
   CoordInt - Login con autenticador (TOTP)
   Reemplaza loginAjax.login (plugins/mainNew.js) sólo en la página de login.
   ========================================================================== */
var login2FA = (function ($) {

	var DESTINOS = {
		ok:      'principal/NARANJA/',
		okteco:  'CONTROL_TELECOM/',
		oksanta: 'bancagestion/',
		okpga:   'clientegestion/'
	};

	function esc(s) {
		return String(s).replace(/[&<>"']/g, function (c) {
			return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
		});
	}

	function mensaje(sel, tipo, texto) {
		var icon = tipo === 'ok' ? 'fa-check-circle' : (tipo === 'info' ? 'fa-info-circle' : 'fa-exclamation-circle');
		$(sel).html('<div class="ci-alert ci-alert--' + tipo + '"><i class="fa ' + icon + '"></i><span>' + esc(texto) + '</span></div>');
	}

	function ocupado($btn, si) {
		$btn.prop('disabled', si).toggleClass('is-loading', si);
	}

	function liberarValidador() {
		var bv = $('#loginForm').data('bootstrapValidator');
		if (bv) bv.disableSubmitButtons(false);
	}

	function ir(codigo, sel) {
		mensaje(sel, 'ok', 'Acceso verificado. Ingresando al sistema…');
		setTimeout(function () {
			window.location.href = DESTINOS[codigo] || DESTINOS.ok;
		}, 600);
	}

	function mostrarPaso(id) {
		$('.ci-step').removeClass('is-active');
		$('#' + id).addClass('is-active');
	}

	function sacudir() {
		var $c = $('.ci-card');
		$c.removeClass('is-shake');
		setTimeout(function () { $c.addClass('is-shake'); }, 10);
	}

	function volverAlInicio(texto) {
		mensaje('#ci-2fa-msg', 'error', texto);
		setTimeout(function () { window.location.reload(); }, 2200);
	}

	/* ---------- Paso 1 ---------- */
	function login(data) {
		var $btn = $('.js--send-login');
		ocupado($btn, true);
		$('#responseAjax').empty();

		$.ajax({ url: 'login_ajax.asp', type: 'post', data: data, dataType: 'text', cache: false })
			.done(function (r) {
				r = $.trim(r);
				if (DESTINOS[r]) { ir(r, '#responseAjax'); return; }
				if (r === '2fa' || r === '2fa_setup') { abrir2FA(r === '2fa_setup'); return; }

				ocupado($btn, false);
				liberarValidador();
				mensaje('#responseAjax', 'error', 'E-mail o contraseña incorrectos. Volvé a intentarlo.');
				sacudir();
				$('#password').val('').focus();
			})
			.fail(function () {
				ocupado($btn, false);
				liberarValidador();
				mensaje('#responseAjax', 'error', 'No pudimos conectar con el servidor. Intentá nuevamente.');
			});
	}

	/* ---------- Paso 2 ---------- */
	function abrir2FA(esAlta) {
		mostrarPaso('ci-step-2fa');
		$('#ci-code').val('');

		if (!esAlta) {
			$('#ci-setup').attr('hidden', true);
			setTimeout(function () { $('#ci-code').focus(); }, 250);
			return;
		}

		$('#ci-title-2fa').text('Vinculá tu autenticador');
		$('#ci-2fa-sub').text('Por seguridad, la primera vez tenés que asociar una app de autenticación a tu cuenta.');
		$('#ci-2fa-btn .ci-btn__label').text('Activar y ingresar');
		$('#ci-qr').html('<span class="ci-spinner ci-spinner--dark"></span>');
		$('#ci-setup').removeAttr('hidden');

		$.ajax({ url: 'login_2fa_ajax.asp', type: 'post', data: { accion: 'setup' }, dataType: 'json', cache: false })
			.done(function (r) {
				if (r.estado === 'setup') {
					var qr = qrcode(0, 'M');
					qr.addData(r.uri);
					qr.make();
					$('#ci-qr').html(qr.createSvgTag({ cellSize: 5, margin: 2, alt: 'Código QR del autenticador' }));
					$('#ci-secret').text(r.secreto);
					$('#ci-otpauth').attr('href', r.uri);
					setTimeout(function () { $('#ci-code').focus(); }, 250);
				} else if (r.estado === 'ya_activo') {
					abrir2FA(false);
				} else {
					volverAlInicio('La sesión de ingreso venció. Volvé a ingresar tus datos.');
				}
			})
			.fail(function () {
				volverAlInicio('No pudimos generar el código QR. Volvé a intentarlo.');
			});
	}

	function verificar() {
		var codigo = $('#ci-code').val().replace(/\D/g, '');
		if (codigo.length !== 6) {
			mensaje('#ci-2fa-msg', 'error', 'El código tiene 6 dígitos.');
			$('#ci-code').focus();
			return;
		}
		var $btn = $('#ci-2fa-btn');
		ocupado($btn, true);
		$('#ci-2fa-msg').empty();

		$.ajax({ url: 'login_2fa_ajax.asp', type: 'post', data: { accion: 'verificar', codigo: codigo }, dataType: 'json', cache: false })
			.done(function (r) {
				switch (r.estado) {
					case 'ok':
						if (r.recordar && r.recordar !== 'creado' && r.recordar !== 'no-pedido' && window.console) console.warn('Mantener sesión: ' + r.recordar);
						ir(r.destino, '#ci-2fa-msg');
						break;
					case 'codigo_invalido':
						ocupado($btn, false);
						sacudir();
						mensaje('#ci-2fa-msg', 'error', 'Código incorrecto o vencido.' +
							(r.restantes > 0 ? ' Te quedan ' + r.restantes + (r.restantes === 1 ? ' intento.' : ' intentos.') : ''));
						$('#ci-code').val('').focus();
						break;
					case 'bloqueado':
						volverAlInicio('Demasiados intentos. Volvé a ingresar tu contraseña.');
						break;
					default:
						volverAlInicio('La sesión de ingreso venció. Volvé a ingresar tus datos.');
				}
			})
			.fail(function () {
				ocupado($btn, false);
				mensaje('#ci-2fa-msg', 'error', 'No pudimos conectar con el servidor. Intentá nuevamente.');
			});
	}

	function init() {
		// Reemplaza el login original de mainNew.js
		if (window.loginAjax) loginAjax.login = login;

		$('#ci-2fa-form').on('submit', function (e) { e.preventDefault(); verificar(); });

		$('#ci-code').on('input', function () {
			var v = this.value.replace(/\D/g, '').slice(0, 6);
			if (this.value !== v) this.value = v;
			if (v.length === 6 && !$('#ci-2fa-btn').prop('disabled')) verificar();
		});

		$('.ci-back').on('click', function (e) { e.preventDefault(); window.location.reload(); });

		$('#ci-copy').on('click', function () {
			var txt = $('#ci-secret').text().replace(/\s/g, ''), $b = $(this);
			var ok = function () { $b.find('i').attr('class', 'fa fa-check'); setTimeout(function () { $b.find('i').attr('class', 'fa fa-clone'); }, 1500); };
			if (navigator.clipboard) { navigator.clipboard.writeText(txt).then(ok); }
		});

		// Accesibilidad: mostrar contraseña con teclado
		$('.show-password-btn').on('keydown', function (e) {
			if (e.which === 13 || e.which === 32) { e.preventDefault(); $(this).trigger('click'); }
		});
	}

	return { init: init, login: login };

})(jQuery);
