<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0

conn.execute("delete from enviosbase where NroGuia='ï»¿Nro Guia'")

' Valor escaneado, saneado para las consultas SQL armadas como texto
paqueteSQL = Replace(Trim("" & request("sol_Paquete")), "'", "''")

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	 
		if request("EmpresaID") = 7 then
		
			if request("ModoPost")="TEST" then
				 
				MensajeError = "Guia " & request("sol_Paquete")  
				 
			end if
			
			if request("ModoPost")="FILE" then
				if request("ModoGuia") = "GUIA" then
					set rE = conn.execute("select NroGuia,remito as codSeg_Empresar ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))   as FechaControlAPI from Enviosbase where NroGuia='" &  paqueteSQL & "' and Historico=0")
				else
					set rE = conn.execute("select NroGuia,remito as codSeg_Empresar ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))   as FechaControlAPI from Enviosbase where Remito='" &  paqueteSQL & "' and Historico=0")
				end if
				if not rE.eof then
					Set Cmd = Server.CreateObject("ADODB.Command")
					Cmd.Activeconnection = conn
					Cmd.CommandText = "Solicitudes_Asignacion_Rapida"
					Cmd.CommandType = 4
											
					Cmd.parameters.refresh			
					Cmd(1) = request("UsuarioAsignado")
					Cmd(2) = rE("NroGuia")'request("sol_Paquete")
					Cmd(3) = request("EmpresaID")
											
					Cmd.execute,,adexecutenorecords	
					msj = "Guia " & request("sol_Paquete") & " asignada."					
					 
				else
					MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada, no existe o ya fue asignada a otro usuario."
				end if		
				set rE = nothing
			end if
			
			if request("ModoPost")="API" then
				set rE = conn.execute("select * from Solicitudes_API where Guia_Numero+ Guia_Codigo='" &  paqueteSQL & "' and exportado=0")
				if not rE.eof then 
					sucursal = rE("campo21")
					if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4) 
			
					conn.execute("exec Solicitudes_TarjetaNaranja_API " & rE("id") & "," & session("UsuarioID"))
					
					set rE = conn.execute("select id,codSeg_Empresar , isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127)) as FechaControlAPI,codSeg from Solicitudes where Guia_Numero+ Guia_Codigo='" &  paqueteSQL & "' and Historico=0")
					if not rE.eof then
						codSeg = rE("codSeg")
						apiRes = Servicio_Alta(rE("codSeg_Empresar"),rE("FechaControlAPI"))
						if apiRes = "OK" then
								
							Set Cmd = Server.CreateObject("ADODB.Command")
							Cmd.Activeconnection = conn
							Cmd.CommandText = "Solicitudes_Asignacion_Rapida"
							Cmd.CommandType = 4
													
							Cmd.parameters.refresh			
							Cmd(1) = request("UsuarioAsignado")
							Cmd(2) = request("sol_Paquete")
							Cmd(3) = request("EmpresaID")
													
							Cmd.execute,,adexecutenorecords	
							msj = "Guia " & request("sol_Paquete") & " asignada. Comunicacion API ok"
							
							'ZONA NO ATENDIDA'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
							if request("UsuarioAsignado")=1067 then
								
								msj = "Guia " & request("sol_Paquete") & " zona no atendida. Comunicacion API ERROR"
								
								Set Cmd = Server.CreateObject("ADODB.Command")
								Cmd.Activeconnection = conn
								Cmd.CommandText = "Solicitudes_Modi"
								Cmd.CommandType = 4
														
								Cmd.parameters.refresh				
								Cmd(1) = rE("ID")
								Cmd(2) = 5
								Cmd(3) = "ZONA NO ATENDIDA"
								Cmd(4) = 5
								Cmd(5) = 2
								Cmd(6) = "ZONA NO ATENDIDA"
								Cmd(7) = ""
								Cmd(8) = ""
								Cmd.execute,,adexecutenorecords
								
								Set Cmd = Server.CreateObject("ADODB.Command")
								Cmd.Activeconnection = conn
								Cmd.CommandText = "Solicitudes_Recepcion_Rapida"
								Cmd.CommandType = 4
														
								Cmd.parameters.refresh			
								Cmd(1) = 5
								Cmd(2) = codSeg
								Cmd(3) = 1
														
								Cmd.execute,,adexecutenorecords	
								
								set rEz = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127))  as FechaAPI,NoEntregaMotivo from Solicitudes where ID=" & rE("ID") & " and codSeg_Empresar<>''")
								if not rEz.eof then
									apiRes = Servicio_NO_Entrega(rEz("codSeg_Empresar"),rEz("Comentarios"),rEz("FechaAPI"),rEz("NoEntregaMotivo")) 
									apiRes = apiRes & "-NO"
									
									msj = "Guia " & request("sol_Paquete") & " zona no atendida. Comunicacion API ok " & apiRes  & " - " & sucursal
								end if
								set rEz = nothing
								 
							end if
							'ZONA NO ATENDIDA'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
							
							
						else
							MensajeError = "Error. Guia " & request("sol_Paquete") & " error en comunicacion con API."
						end if	
						 
					else
						MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada, no existe o ya fue asignada a otro usuario."
					end if	
				else	
					MensajeError = "Error. Guia " & request("sol_Paquete") & " no existe."
				end if
				 
				
					
				set rE = nothing
			end if
			
			
		else
			'set rE = conn.execute("select * from Solicitudes where codSeg='" &  paqueteSQL & "' and Historico=0")
			'if not rE.eof then
			'	Set Cmd = Server.CreateObject("ADODB.Command")
			'	Cmd.Activeconnection = conn
			'	Cmd.CommandText = "Solicitudes_Asignacion_Rapida"
			'	Cmd.CommandType = 4
										
			'	Cmd.parameters.refresh			
			'	Cmd(1) = request("UsuarioAsignado")
			'	Cmd(2) = request("sol_Paquete")
			'	Cmd(3) = request("EmpresaID")
			'							
			'	Cmd.execute,,adexecutenorecords	
			'	msj = "Guia " & request("sol_Paquete") & " asignada."
			'else
			'	MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada o no existe."
			'end if		
			'set rE = nothing
		end if
	end if
	
	usuarioID = request("UsuarioAsignado")
end if
%>
<%
'------------------------------------------------------------------
' Asignación de guías - diseño nuevo (misma lógica)
'------------------------------------------------------------------
Function aH(v)
	aH = Server.HTMLEncode("" & v)
End Function
Function aIniciales(ap, nom)
	aIniciales = UCase(Left(Trim("" & ap), 1) & Left(Trim("" & nom), 1))
End Function

modoGuiaSel = "" & request("ModoGuia")
if modoGuiaSel <> "REMITO" then modoGuiaSel = "GUIA"

' Mensajeros activos con lo asignado hoy (misma consulta que antes)
set pa = conn.execute("select us.usuarioID,us.apellido,us.nombre, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from Solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112))  as cantidadAsignadas  from usuarios us where us.estado=1 and us.master=0 order  by us.apellido,us.nombre ")
opcionesMensajero = ""
nombreMensajeroSel = ""
while not pa.eof
	sel = ""
	if cLng("0" & usuarioID) = cLng(pa("usuarioID")) then
		sel = " selected"
		nombreMensajeroSel = Trim(pa("apellido") & " " & pa("nombre"))
	end if
	opcionesMensajero = opcionesMensajero & "<option value=""" & pa("usuarioID") & """" & sel & ">" & aH(pa("apellido") & " " & pa("Nombre")) & " &mdash; " & pa("cantidadAsignadas") & " hoy</option>"
	pa.movenext
wend
set pa = nothing

' Asignaciones de hoy por mensajero
totalAsignadasHoy = 0 : cantMensajeros = 0 : maxAsignadas = 0
filasRank = ""
set rAs = conn.execute("select * from(select us.usuarioID, us.nombre,us.apellido, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112)) as cantidadAsignadas from usuarios us where us.estado=1 and us.master=0 ) as t where cantidadAsignadas>0 order  by cantidadAsignadas desc , apellido,nombre ")
while not rAs.eof
	c = CLng(rAs("cantidadAsignadas"))
	if maxAsignadas = 0 then maxAsignadas = c   ' viene ordenado de mayor a menor
	totalAsignadasHoy = totalAsignadasHoy + c
	cantMensajeros = cantMensajeros + 1
	ancho = 0
	if maxAsignadas > 0 then ancho = Round(c * 100 / maxAsignadas)
	clsSel = ""
	if cLng("0" & usuarioID) = cLng(rAs("usuarioID")) then clsSel = " class=""is-sel"""
	extra = ""
	if rAs("apellido")="ZONA" and rAs("nombre")="NO ATENDIDA" then extra = " <a href=""RPT_ZonaNoAtendida.asp"" target=""_blank"" class=""ci-rank__link"">ver sucursales</a>"
	filasRank = filasRank & "<li" & clsSel & "><div class=""ci-avatar"">" & aH(aIniciales(rAs("apellido"), rAs("nombre"))) & "</div><div><div class=""ci-rank__name"">" & aH(rAs("apellido") & " " & rAs("nombre")) & extra & "</div><div class=""ci-rank__bar""><span style=""width:" & ancho & "%""></span></div></div><div class=""ci-rank__num"">" & c & "</div></li>"
	rAs.movenext
wend
set rAs = nothing

' Guías pendientes de asignar: acá sólo se cuentan; la tabla se carga
' paginada desde ASIG_Pendientes_XHR.asp para que la pantalla abra rápido
totalPendientes = 0
set rAs = conn.execute("select count(*) as cant from enviosbase where historico=0 and isnull(NroGuia,'') not like '%Nro Guia'")
if not rAs.eof then totalPendientes = CLng(rAs("cant"))
rAs.close
set rAs = nothing
%>

<div class="content-wrapper ci-dash">
	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Env&iacute;os &middot; Asignaci&oacute;n</div>
			<h1 class="ci-page-title">Asignaci&oacute;n de gu&iacute;as</h1>
			<p class="ci-page-sub">Eleg&iacute; el mensajero y escane&aacute; o escrib&iacute; cada gu&iacute;a.</p>
		</div>
	</section>

	<section class="content ci-content">

		<div class="ci-card ci-asig-card">
			<form role="form" method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true;">
				<input type="hidden" name="boton" value="ACEPTAR">
				<input type="hidden" name="EmpresaID" id="EmpresaID" value="7">
				<input type="hidden" name="ModoPost" id="ModoPost" value="FILE">

				<div class="ci-asig-form">
					<div>
						<label>Buscar por</label>
						<div class="ci-seg">
							<label><input type="radio" name="ModoGuia" value="GUIA"<%if modoGuiaSel="GUIA" then%> checked<%end if%>><span><i class="fa fa-barcode"></i> Gu&iacute;a</span></label>
							<label><input type="radio" name="ModoGuia" value="REMITO"<%if modoGuiaSel="REMITO" then%> checked<%end if%>><span><i class="fa fa-file-text-o"></i> Remito</span></label>
						</div>
					</div>
					<div>
						<label for="UsuarioAsignado">Mensajero</label>
						<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required>
							<option value="">Seleccione mensajero</option>
							<%=opcionesMensajero%>
						</select>
					</div>
					<div class="ci-scan-wrap">
						<label for="sol_Paquete" id="ci-lbl-paquete">N&uacute;mero de <%if modoGuiaSel="REMITO" then%>remito<%else%>gu&iacute;a<%end if%></label>
						<div class="ci-scan">
							<i class="fa fa-barcode"></i>
							<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" required autocomplete="off" autofocus placeholder="Escane&aacute; o escrib&iacute; el n&uacute;mero"/>
						</div>
					</div>
					<div><button type="submit" class="ci-btn-asignar"><i class="fa fa-check"></i> Asignar</button></div>
				</div>
				<p class="ci-hint"><i class="fa fa-info-circle"></i>El mensajero queda seleccionado; con el lector de c&oacute;digos cada lectura se asigna sola al recibir el <kbd>Enter</kbd>.</p>
			</form>

			<%if MensajeError <> "" then%>
			<div class="ci-result ci-result--error">
				<div class="ci-result__icon"><i class="fa fa-exclamation"></i></div>
				<div><%=aH(MensajeError)%></div>
			</div>
			<%elseif msj <> "" then%>
			<div class="ci-result ci-result--ok">
				<div class="ci-result__icon"><i class="fa fa-check"></i></div>
				<div><%=aH(msj)%><%if nombreMensajeroSel <> "" then%> Mensajero: <b><%=aH(nombreMensajeroSel)%></b>.<%end if%></div>
			</div>
			<%end if%>
		</div>

		<div class="ci-grid ci-grid--3">
			<div class="ci-kpi ci-kpi--warning"><div class="ci-kpi__icon"><i class="fa fa-truck"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Asignadas hoy</div><div class="ci-kpi__value"><%=totalAsignadasHoy%></div><div class="ci-kpi__pct">entre todos los mensajeros</div></div></div>
			<div class="ci-kpi ci-kpi--info"><div class="ci-kpi__icon"><i class="fa fa-users"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Mensajeros con gu&iacute;as</div><div class="ci-kpi__value"><%=cantMensajeros%></div><div class="ci-kpi__pct">con asignaciones hoy</div></div></div>
			<div class="ci-kpi ci-kpi--danger"><div class="ci-kpi__icon"><i class="fa fa-inbox"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Pendientes de asignar</div><div class="ci-kpi__value"><%=totalPendientes%></div><div class="ci-kpi__pct">gu&iacute;as cargadas sin mensajero</div></div></div>
		</div>

		<div class="ci-asig-cols">
			<div class="ci-card">
				<div class="ci-card__head"><h3><i class="fa fa-list-ol"></i> Asignaciones de hoy</h3><span class="ci-chip">por mensajero</span></div>
				<%if filasRank = "" then%>
					<div class="ci-empty ci-empty--block">Todav&iacute;a no hay asignaciones hoy.</div>
				<%else%>
					<ul class="ci-rank"><%=filasRank%></ul>
					<div class="ci-rank__foot"><span>Total</span><%=totalAsignadasHoy%></div>
				<%end if%>
			</div>

			<div class="ci-card">
				<div class="ci-card__head">
					<h3><i class="fa fa-map-signs"></i> Gu&iacute;as pendientes de asignar <span class="ci-chip ci-chip--danger" style="margin-left:6px"><%=totalPendientes%></span></h3>
					<%if totalPendientes > 0 then%><div class="ci-search"><i class="fa fa-search"></i><input type="text" id="ci-buscar-pend" placeholder="Buscar gu&iacute;a o direcci&oacute;n"></div><%end if%>
				</div>
				<%if totalPendientes = 0 then%>
					<div class="ci-empty ci-empty--block"><i class="fa fa-check-circle"></i> No hay gu&iacute;as pendientes de asignar.</div>
				<%else%>
				<div class="table-responsive">
					<table class="table ci-table ci-pend" id="ci-tbl-pend">
						<thead><tr><th>Gu&iacute;a</th><th>Domicilio</th><th>Localidad</th><th>Provincia</th><th></th></tr></thead>
						<tbody><tr><td colspan="5" class="ci-pend-msg"><i class="fa fa-circle-o-notch fa-spin"></i> Cargando gu&iacute;as&hellip;</td></tr></tbody>
					</table>
				</div>
				<div class="ci-pager" id="ci-pend-pager"></div>
				<%end if%>
			</div>
		</div>

	</section>
</div>

<script>
(function () {
	var inp = document.getElementById('sol_Paquete');
	if (inp) { setTimeout(function () { inp.focus(); }, 50); }

	// Etiqueta según Guía / Remito
	var radios = document.querySelectorAll('input[name="ModoGuia"]');
	for (var i = 0; i < radios.length; i++) {
		radios[i].addEventListener('change', function () {
			document.getElementById('ci-lbl-paquete').innerHTML = this.value === 'REMITO' ? 'N&uacute;mero de remito' : 'N&uacute;mero de gu&iacute;a';
			inp.focus();
		});
	}

	// Clic en una guía pendiente: la pasa al campo
	var tbl = document.getElementById('ci-tbl-pend');
	if (tbl) {
		tbl.addEventListener('click', function (e) {
			var tr = e.target.closest ? e.target.closest('tr[data-guia]') : null;
			if (!tr) return;
			var g = document.querySelector('input[name="ModoGuia"][value="GUIA"]');
			if (g && !g.checked) { g.checked = true; g.dispatchEvent(new Event('change')); }
			inp.value = tr.getAttribute('data-guia');
			inp.focus();
		});
	}

	// Guías pendientes: paginadas y buscadas en el servidor
	var q = document.getElementById('ci-buscar-pend'), pager = document.getElementById('ci-pend-pager');
	var chip = document.querySelector('.ci-asig-cols .ci-chip--danger');
	var pagina = 1, timer = null, pedido = 0;

	function esc(t) {
		return String(t == null ? '' : t).replace(/[&<>"']/g, function (c) {
			return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
		});
	}
	function miles(n) { return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '.'); }

	function cargar(p) {
		if (!tbl) return;
		var nro = ++pedido;
		pagina = p || 1;
		tbl.tBodies[0].style.opacity = '.5';
		var url = 'ASIG_Pendientes_XHR.asp?p=' + pagina + '&q=' + encodeURIComponent(q ? q.value : '') + '&_=' + Date.now();
		fetch(url, { credentials: 'same-origin' })
			.then(function (r) { return r.json(); })
			.then(function (d) {
				if (nro !== pedido) return; // llegó una respuesta vieja
				var h = '';
				if (!d.filas || !d.filas.length) {
					h = '<tr><td colspan="5" class="ci-pend-msg">No hay gu&iacute;as que coincidan con la b&uacute;squeda.</td></tr>';
				} else {
					for (var i = 0; i < d.filas.length; i++) {
						var f = d.filas[i];
						h += '<tr data-guia="' + esc(f[0]) + '"><td class="ci-mono">' + esc(f[0]) + '</td><td>' + esc(f[1]) + '</td><td>' + esc(f[2]) +
							'</td><td>' + esc(f[3]) + '</td><td class="text-right"><span class="ci-usar"><i class="fa fa-level-up"></i> Usar</span></td></tr>';
					}
				}
				tbl.tBodies[0].innerHTML = h;
				tbl.tBodies[0].style.opacity = '';
				if (q && q.value && chip) chip.textContent = miles(d.total);
				dibujarPager(d);
			})
			.catch(function () {
				tbl.tBodies[0].innerHTML = '<tr><td colspan="5" class="ci-pend-msg">No se pudieron cargar las gu&iacute;as. <a href="javascript:void(0)" class="js-reintentar">Reintentar</a></td></tr>';
				tbl.tBodies[0].style.opacity = '';
			});
	}

	function dibujarPager(d) {
		if (!pager) return;
		var desde = d.total ? (d.pagina - 1) * d.porPagina + 1 : 0, hasta = Math.min(d.pagina * d.porPagina, d.total);
		var h = '<span>Mostrando ' + miles(desde) + ' a ' + miles(hasta) + ' de ' + miles(d.total) + ' gu&iacute;as</span><div class="ci-pager__btns">';
		function btn(p, txt, on, dis) {
			return '<button type="button" class="ci-pg' + (on ? ' is-on' : '') + '"' + (dis ? ' disabled' : ' data-p="' + p + '"') + '>' + txt + '</button>';
		}
		h += btn(d.pagina - 1, '<i class="fa fa-angle-left"></i>', false, d.pagina <= 1);
		var ini = Math.max(1, d.pagina - 2), fin = Math.min(d.paginas, ini + 4);
		ini = Math.max(1, fin - 4);
		if (ini > 1) { h += btn(1, '1'); if (ini > 2) h += '<span class="ci-pg-dots">&hellip;</span>'; }
		for (var p = ini; p <= fin; p++) h += btn(p, p, p === d.pagina);
		if (fin < d.paginas) { if (fin < d.paginas - 1) h += '<span class="ci-pg-dots">&hellip;</span>'; h += btn(d.paginas, miles(d.paginas)); }
		h += btn(d.pagina + 1, '<i class="fa fa-angle-right"></i>', false, d.pagina >= d.paginas);
		pager.innerHTML = h + '</div>';
	}

	if (pager) {
		pager.addEventListener('click', function (e) {
			var b = e.target.closest ? e.target.closest('button[data-p]') : null;
			if (b) cargar(parseInt(b.getAttribute('data-p'), 10));
		});
	}
	if (tbl) {
		tbl.addEventListener('click', function (e) {
			if (e.target.className === 'js-reintentar') cargar(pagina);
		});
	}
	if (q) {
		q.addEventListener('input', function () {
			clearTimeout(timer);
			timer = setTimeout(function () { cargar(1); }, 350);
		});
		q.addEventListener('keydown', function (e) { if (e.which === 13) e.preventDefault(); });
	}
	cargar(1);
})();
</script>
