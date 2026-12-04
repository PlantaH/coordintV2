<div class="ci-auth">

	<!-- Panel de marca -->
	<aside class="ci-auth__hero" style="background-image:url('<%=Application("Dominio")%>dist/img/bg-login.jpg')">
		<div class="ci-auth__hero-inner">
			<span class="ci-auth__badge"><i class="fa fa-truck"></i> Correo &amp; log&iacute;stica</span>
			<h1>Coordinaci&oacute;n de env&iacute;os,<br><span>en tiempo real.</span></h1>
			<p>Asign&aacute; gu&iacute;as, segu&iacute; cada recorrido y control&aacute; las entregas desde un solo lugar.</p>
			<ul class="ci-auth__features">
				<li><i class="fa fa-map-marker"></i> Hojas de ruta y seguimiento</li>
				<li><i class="fa fa-bar-chart"></i> Tablero con el estado de cada servicio</li>
				<li><i class="fa fa-shield"></i> Acceso protegido con autenticador</li>
			</ul>
			<div class="ci-auth__legal">COORDINT S.R.L. &middot; RNPSP N&deg; 990</div>
		</div>
	</aside>

	<!-- Panel de acceso -->
	<main class="ci-auth__panel">
		<div class="ci-card">

			<div class="ci-card__brand">
				<%if session("empresa_logo") <> "" then%>
				<img src="<%=Application("Dominio")%>dist/img/<%=session("empresa_logo")%>?v=<%=versionNoCache%>" alt="<%=Application("SITE_NAME")%>">
				<%else%>
				<strong><%=Application("SITE_NAME")%></strong>
				<%end if%>
			</div>

			<!-- Paso 1: usuario y contraseña -->
			<section id="ci-step-login" class="ci-step is-active" aria-labelledby="ci-title-login">
				<h2 id="ci-title-login">Ingres&aacute; a tu cuenta</h2>
				<p class="ci-muted">Us&aacute; tu e-mail y contrase&ntilde;a de CoordInt.</p>

				<form id="loginForm" method="post" novalidate>
					<input type="hidden" name="urs_lat" id="usr_lat" value=""/>
					<input type="hidden" name="urs_lon" id="usr_lon" value=""/>

					<div class="form-group ci-field">
						<label for="email">E-mail</label>
						<div class="ci-input">
							<i class="fa fa-envelope-o ci-input__icon" aria-hidden="true"></i>
							<input type="email" class="form-control" name="email" id="email" placeholder="usuario@coordint.com.ar" autocomplete="username" autofocus/>
						</div>
					</div>

					<div class="form-group ci-field">
						<label for="password">Contrase&ntilde;a</label>
						<div class="ci-input show-password">
							<i class="fa fa-lock ci-input__icon" aria-hidden="true"></i>
							<input type="password" class="form-control" name="password" id="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" autocomplete="current-password"/>
							<span class="show-password-btn fa fa-eye" role="button" tabindex="0" title="Mostrar contrase&ntilde;a" data-title-on="Mostrar contrase&ntilde;a" data-title-off="Ocultar contrase&ntilde;a"></span>
						</div>
					</div>

					<label class="ci-check" for="recordar">
						<input type="checkbox" name="recordar" id="recordar" value="1"/>
						<span class="ci-check__box" aria-hidden="true"><i class="fa fa-check"></i></span>
						<span class="ci-check__text">
							Mantener la sesi&oacute;n iniciada por 7 d&iacute;as
							<small>No lo actives en computadoras compartidas.</small>
						</span>
					</label>

					<button type="submit" class="ci-btn ci-btn--primary ci-btn--block js--send-login">
						<span class="ci-btn__label">Ingresar</span>
						<span class="ci-spinner" aria-hidden="true"></span>
					</button>

					<div id="responseAjax" class="ci-msg" role="alert" aria-live="polite"></div>
				</form>
			</section>

			<!-- Paso 2: autenticador -->
			<section id="ci-step-2fa" class="ci-step" aria-labelledby="ci-title-2fa">
				<div class="ci-step__icon"><i class="fa fa-shield"></i></div>
				<h2 id="ci-title-2fa">Verificaci&oacute;n en dos pasos</h2>
				<p class="ci-muted" id="ci-2fa-sub">Ingres&aacute; el c&oacute;digo de 6 d&iacute;gitos que muestra tu app de autenticaci&oacute;n.</p>

				<!-- Alta del autenticador (primer ingreso) -->
				<div id="ci-setup" class="ci-setup" hidden>
					<ol class="ci-setup__steps">
						<li>Instal&aacute; <strong>Google Authenticator</strong> o <strong>Microsoft Authenticator</strong> en tu celular.</li>
						<li>Toc&aacute; <em>Agregar cuenta</em> y escane&aacute; este c&oacute;digo QR.</li>
						<li>Escrib&iacute; abajo el c&oacute;digo de 6 d&iacute;gitos que te muestra la app.</li>
					</ol>
					<div class="ci-setup__qr" id="ci-qr" aria-label="C&oacute;digo QR para vincular el autenticador"></div>
					<details class="ci-setup__manual">
						<summary>&iquest;No pod&eacute;s escanear? Cargalo a mano</summary>
						<div class="ci-setup__secret">
							<span class="ci-muted">Clave</span>
							<code id="ci-secret"></code>
							<button type="button" class="ci-copy" id="ci-copy" title="Copiar clave"><i class="fa fa-clone"></i></button>
						</div>
						<a href="#" id="ci-otpauth" class="ci-link">Abrir en la app del celular</a>
					</details>
				</div>

				<form id="ci-2fa-form" autocomplete="off">
					<div class="form-group ci-field">
						<label for="ci-code" class="sr-only">C&oacute;digo de verificaci&oacute;n</label>
						<input type="text" id="ci-code" name="codigo" class="ci-otp" inputmode="numeric" pattern="[0-9]*" maxlength="6" autocomplete="one-time-code" placeholder="000000"/>
					</div>
					<button type="submit" class="ci-btn ci-btn--primary ci-btn--block" id="ci-2fa-btn">
						<span class="ci-btn__label">Verificar</span>
						<span class="ci-spinner" aria-hidden="true"></span>
					</button>
					<div id="ci-2fa-msg" class="ci-msg" role="alert" aria-live="polite"></div>
				</form>

				<a href="login/" class="ci-link ci-back"><i class="fa fa-arrow-left"></i> Volver a ingresar</a>
			</section>

		</div>

		<p class="ci-auth__foot">&copy; <%=Year(Now())%> <%=Application("SITE_NAME")%> &middot; Acceso restringido a personal autorizado</p>
	</main>
</div>
