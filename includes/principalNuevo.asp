<%
'==============================================================================
' CoordInt - Tablero principal
'==============================================================================
cliente = UCase("" & request("cliente"))
if cliente = "" then cliente = "NARANJA"

if cliente = "NARANJA" then
	solapa_activa="NARANJA"
	table = " Solicitudes "
	img = "tnaranja.png"
	linkPendientes = "enviosnaranja/100/"
	linkEntrasito = "enviosnaranja/200/"
end if

if cliente = "TELECOM" then
	solapa_activa="TELECOM"
	table = " Lista_Envios_Teco "
	img = "telecom.png"
	linkPendientes = "enviosteco/100/"
	linkEntrasito = "enviosteco/200/"
end if

if cliente = "SANTANDER" then
	solapa_activa="SANTANDER"
	table = " Lista_Envios_SANTANDER "
	img = "santander.png"
	linkPendientes = "enviossantander/100/"
	linkEntramite = "enviossantander/1200/"
	linkEntrasito = "enviossantander/200/"
	linksinfin = "enviossantander/300/"
end if

if cliente = "RECUPERO" then
	solapa_activa="RECUPERO"
	table = " Lista_Envios_Recupero "
	img = "conectta.png"
	linkPendientes = "enviosrecupero/100/"
	linkEntrasito = "enviosrecupero/200/"
end if

if cliente = "NEWPGA" then
	solapa_activa="NEWPGA"
	table = " Lista_Envios_Cliente "
	img = "pga.jpg"
	linkPendientes = "envioscliente/100/"
	linkEntramite = "envioscliente/1200/"
	linkEntrasito = "envioscliente/200/"
	linksinfin = "envioscliente/300/"
end if

if cliente = "EVENTUALES" then
	solapa_activa="EVENTUALES"
	table = " Lista_Envios_eventuales "
	img = ""
	linkPendientes = "envioseventuales/100/"
	linkEntramite = "envioseventuales/1200/"
	linkEntrasito = "envioseventuales/200/"
	linksinfin = "envioseventuales/300/"
end if

' Cliente desconocido: se usa el tablero de guías
if table = "" then
	cliente = "NARANJA"
	solapa_activa = "NARANJA"
	table = " Solicitudes "
	linkPendientes = "enviosnaranja/100/"
	linkEntrasito = "enviosnaranja/200/"
end if

' ---------- Helpers ----------
Function ciN(v)
	' número con separador de miles "."
	if IsNull(v) or "" & v = "" then v = 0
	ciN = Replace(FormatNumber(CDbl(v), 0, -1, 0, -1), ",", ".")
End Function

Function ciPct(parte, total)
	if CDbl(total) <= 0 then
		ciPct = 0
	else
		ciPct = Round(CDbl(parte) * 100 / CDbl(total), 1)
	end if
End Function

Function ciPctTxt(parte, total)
	ciPctTxt = Replace(FormatNumber(ciPct(parte, total), 1, -1, 0, 0), ".", ",") & "%"
End Function

Function ciH(v)
	ciH = Server.HTMLEncode("" & v)
End Function

' Cuenta por estado en una sola consulta
Function ciContarPorEstado(filtro)
	Dim d, r
	Set d = Server.CreateObject("Scripting.Dictionary")
	Set r = conn.execute("select estadoID, count(*) as cantidad from " & table & " where " & filtro & " group by estadoID")
	while not r.eof
		d("" & r("estadoID")) = CLng(r("cantidad"))
		r.movenext
	wend
	r.close : Set r = Nothing
	Set ciContarPorEstado = d
End Function

Function ciVal(d, k)
	if d.Exists("" & k) then ciVal = d("" & k) else ciVal = 0
End Function

' ---------- Antigüedad de guías en calle ----------
Function trBucket(d)
	if d < 0 then
		trBucket = 5
	elseif d <= 1 then
		trBucket = 0
	elseif d <= 3 then
		trBucket = 1
	elseif d <= 7 then
		trBucket = 2
	elseif d <= 15 then
		trBucket = 3
	else
		trBucket = 4
	end if
End Function

Function trEtiqueta(k)
	select case k
		case 0 : trEtiqueta = "0&ndash;1 d&iacute;a"
		case 1 : trEtiqueta = "2&ndash;3 d&iacute;as"
		case 2 : trEtiqueta = "4&ndash;7 d&iacute;as"
		case 3 : trEtiqueta = "8&ndash;15 d&iacute;as"
		case 4 : trEtiqueta = "M&aacute;s de 15 d&iacute;as"
		case else : trEtiqueta = "Sin fecha"
	end select
End Function

Function trPill(d)
	if d < 0 then
		trPill = "<span class=""ci-age-pill ci-age-b5"">sin fecha</span>"
	else
		trPill = "<span class=""ci-age-pill ci-age-b" & trBucket(d) & """>" & d & IIfTxt(d = 1, " d&iacute;a", " d&iacute;as") & "</span>"
	end if
End Function

Function IIfTxt(c, a, b)
	if c then IIfTxt = a else IIfTxt = b
End Function

Function trDiasTxt(suma, n)
	if n <= 0 then
		trDiasTxt = "&mdash;"
	else
		trDiasTxt = Replace(FormatNumber(suma / n, 1, -1, 0, 0), ".", ",") & " d&iacute;as"
	end if
End Function

Function trCelda(n, k)
	if n = 0 then
		trCelda = "<td class=""text-right ci-age-zero"">&ndash;</td>"
	else
		trCelda = "<td class=""text-right""><span class=""ci-age-num ci-age-b" & k & """>" & n & "</span></td>"
	end if
End Function

' Arma la fila del mensajero + su detalle desplegable (usa las variables trU*, trDet)
Function trFilaUsuario()
	Dim h, k
	trIdx = trIdx + 1
	h = "<tr class=""ci-age-row"" onclick=""ciAgeToggle(this)"" data-target=""ci-age-d" & trIdx & """>"
	h = h & "<td><div class=""ci-age-user""><span class=""ci-avatar ci-avatar--sm"">" & ciH(UCase(Left(trUsrNombre, 1))) & "</span>" & ciH(trUsrNombre) & "</div></td>"
	h = h & "<td class=""text-right""><strong>" & trUCant & "</strong></td>"
	for k = 0 to 4
		h = h & trCelda(trU(k), k)
	next
	h = h & "<td class=""text-right"">" & trDiasTxt(trUSuma, trUConDias) & "</td>"
	h = h & "<td class=""text-right"">" & trPill(IIf0(trUConDias > 0, trUMax, -1)) & "</td>"
	h = h & "<td class=""text-right ci-age-chev""><i class=""fa fa-chevron-down""></i></td></tr>"
	h = h & "<tr class=""ci-age-det"" id=""ci-age-d" & trIdx & """ hidden><td colspan=""10""><table class=""ci-age-sub""><thead><tr><th>Gu&iacute;a</th><th>Domicilio</th><th class=""text-right"">En calle</th></tr></thead><tbody>" & trDet & "</tbody></table></td></tr>"
	trFilaUsuario = h
End Function

Function IIf0(c, a, b)
	if c then IIf0 = a else IIf0 = b
End Function

nombreSolapa = "Gu&iacute;as"
if solapa_activa <> "NARANJA" then nombreSolapa = ciH(solapa_activa)
%>
<!-- Content Wrapper -->
<div class="content-wrapper ci-dash">

	<!-- Encabezado -->
	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Tablero &middot; <%=nombreSolapa%></div>
			<h1 class="ci-page-title">Estado de servicios</h1>
			<p class="ci-page-sub">Actualizado <%=Right("0" & Day(Now()),2) & "/" & Right("0" & Month(Now()),2) & "/" & Year(Now()) & " " & Right("0" & Hour(Now()),2) & ":" & Right("0" & Minute(Now()),2)%> hs</p>
		</div>
		<div class="ci-page-actions">
			<%if session("Cliente_Master") and solapa_activa <> "RECUPERO" then%>
			<a href="principal_desglosado/<%=ciH(cliente)%>/" class="ci-btn-ghost"><i class="fa fa-list-ul"></i> Ver desglose</a>
			<%end if%>
			<a href="principal/<%=ciH(cliente)%>/" class="ci-btn-solid"><i class="fa fa-refresh"></i> Actualizar</a>
		</div>
	</section>

	<!-- Solapas -->
	<nav class="ci-tabs">
		<a href="principal/NARANJA/" class="<%if solapa_activa="NARANJA" then%>is-active<%end if%>">Gu&iacute;as</a>
		<%if session("Habilitado_Santander") then%>
		<a href="principal/SANTANDER/" class="<%if solapa_activa="SANTANDER" then%>is-active<%end if%>">Santander</a>
		<%end if%>
		<%if session("Habilitado_OperaClientePGA") then%>
		<a href="principal/NEWPGA/" class="<%if solapa_activa="NEWPGA" then%>is-active<%end if%>">Cliente PGA</a>
		<%end if%>
		<%if session("Habilitado_OperaClienteEventual") then%>
		<a href="principal/EVENTUALES/" class="<%if solapa_activa="EVENTUALES" then%>is-active<%end if%>">Eventuales</a>
		<%end if%>
	</nav>

	<section class="content ci-content">
<%if solapa_activa <> "RECUPERO" then %>

	<%if session("Cliente_Master") then
		' ---------- Servicios abiertos ----------
		Set dAb = ciContarPorEstado("cierreID=0 and historico=0 and estadoID in (1,2,3,4,5,7)")
		t_SinAsig             = ciVal(dAb, 1)
		' En la solapa de guías también son "sin asignar" las guías importadas
		' (enviosbase) que todavía esperan mensajero y aún no son un servicio
		t_SinAsigImportadas = 0
		if Trim(table) = "Solicitudes" then
			set rImp = conn.execute("select count(*) as cantidad from enviosbase where historico=0 and isnull(NroGuia,'') not like '%Nro Guia'")
			if not rImp.eof then t_SinAsigImportadas = CLng(rImp("cantidad"))
			rImp.close : set rImp = nothing
		end if
		t_SinAsig = t_SinAsig + t_SinAsigImportadas
		t_enRemitente         = ciVal(dAb, 2)
		t_enRemitenteNoRetira = ciVal(dAb, 7)
		t_enTransito          = ciVal(dAb, 3)
		t_enDestinatario      = ciVal(dAb, 4)
		t_NoEntregado         = ciVal(dAb, 5)
		t_Abiertos = t_SinAsig + t_enRemitente + t_enRemitenteNoRetira + t_enTransito + t_enDestinatario + t_NoEntregado
		t_Resueltos = t_enDestinatario + t_NoEntregado

		' ---------- Pendientes de cierre ----------
		Set dPc = ciContarPorEstado("cierreID=0 and historico=1 and estadoID in (4,5)")
		t_entregaPend   = ciVal(dPc, 4)
		t_noentregaPend = ciVal(dPc, 5)

		' ---------- Último cierre ----------
		Set dCe = ciContarPorEstado("cierreID in (select id from cierres where periodo=(select max(periodo) from cierres)) and historico=1 and estadoID in (4,5)")
		t_entregaCierre   = ciVal(dCe, 4)
		t_noentregaCierre = ciVal(dCe, 5)

		periodoCierre = ""
		set rP = conn.execute("select max(periodo) as periodo from cierres")
		if not rP.eof then periodoCierre = "" & rP("periodo")
		rP.close : set rP = nothing
	%>

		<!-- KPI principal + distribución -->
		<div class="ci-grid ci-grid--hero">

			<div class="ci-card ci-card--total">
				<div class="ci-card__label"><i class="fa fa-cubes"></i> Servicios abiertos</div>
				<div class="ci-card__value ci-card__value--xl"><%=ciN(t_Abiertos)%></div>
				<div class="ci-card__meta">
					<span><strong><%=ciN(t_SinAsig)%></strong> sin asignar</span>
					<span><strong><%=ciN(t_enTransito)%></strong> en calle</span>
				</div>
				<div class="ci-stack" title="Distribuci&oacute;n de servicios abiertos">
					<span class="s-danger"  style="width:<%=Replace(ciPct(t_SinAsig, t_Abiertos),",",".")%>%"></span>
					<span class="s-info"    style="width:<%=Replace(ciPct(t_enRemitente, t_Abiertos),",",".")%>%"></span>
					<span class="s-muted"   style="width:<%=Replace(ciPct(t_enRemitenteNoRetira, t_Abiertos),",",".")%>%"></span>
					<span class="s-warning" style="width:<%=Replace(ciPct(t_enTransito, t_Abiertos),",",".")%>%"></span>
					<span class="s-success" style="width:<%=Replace(ciPct(t_enDestinatario, t_Abiertos),",",".")%>%"></span>
					<span class="s-rose"    style="width:<%=Replace(ciPct(t_NoEntregado, t_Abiertos),",",".")%>%"></span>
				</div>
				<div class="ci-card__foot">
					Efectividad de entrega: <strong><%=ciPctTxt(t_enDestinatario, t_Resueltos)%></strong>
					<span class="ci-muted">(<%=ciN(t_enDestinatario)%> de <%=ciN(t_Resueltos)%> resueltos)</span>
				</div>
			</div>

			<div class="ci-card ci-card--chart">
				<div class="ci-card__head">
					<h3>Distribuci&oacute;n por estado</h3>
					<span class="ci-chip">Abiertos</span>
				</div>
				<div class="ci-chart-wrap">
					<canvas id="ci-chart-estados"
						data-labels="Sin asignar|Clasificaci&oacute;n|No retirada|En calle|Entregadas|No entregadas"
						data-values="<%=t_SinAsig%>,<%=t_enRemitente%>,<%=t_enRemitenteNoRetira%>,<%=t_enTransito%>,<%=t_enDestinatario%>,<%=t_NoEntregado%>"></canvas>
					<%if t_Abiertos = 0 then%><div class="ci-empty">Sin servicios abiertos</div><%end if%>
				</div>
			</div>
		</div>

		<!-- KPI por estado -->
		<div class="ci-grid ci-grid--kpi">
			<div class="ci-kpi ci-kpi--danger">
				<div class="ci-kpi__icon"><i class="fa fa-exclamation-circle"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">Sin asignar</div>
					<div class="ci-kpi__value"><%=ciN(t_SinAsig)%></div>
					<div class="ci-kpi__pct"><%=ciPctTxt(t_SinAsig, t_Abiertos)%> del total<%if t_SinAsigImportadas > 0 then%> &middot; <%=ciN(t_SinAsigImportadas)%> importadas<%end if%></div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--info">
				<div class="ci-kpi__icon"><i class="fa fa-inbox"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">Clasificaci&oacute;n</div>
					<div class="ci-kpi__value"><%=ciN(t_enRemitente)%></div>
					<div class="ci-kpi__pct"><%=ciPctTxt(t_enRemitente, t_Abiertos)%> del total</div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--muted">
				<div class="ci-kpi__icon"><i class="fa fa-archive"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">No retirada</div>
					<div class="ci-kpi__value"><%=ciN(t_enRemitenteNoRetira)%></div>
					<div class="ci-kpi__pct"><%=ciPctTxt(t_enRemitenteNoRetira, t_Abiertos)%> del total</div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--warning">
				<div class="ci-kpi__icon"><i class="fa fa-truck"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">En calle</div>
					<div class="ci-kpi__value"><%=ciN(t_enTransito)%></div>
					<div class="ci-kpi__pct"><%=ciPctTxt(t_enTransito, t_Abiertos)%> del total</div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--success">
				<div class="ci-kpi__icon"><i class="fa fa-check-circle"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">Entregadas</div>
					<div class="ci-kpi__value"><%=ciN(t_enDestinatario)%></div>
					<div class="ci-kpi__pct"><%=ciPctTxt(t_enDestinatario, t_Abiertos)%> del total</div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--rose">
				<div class="ci-kpi__icon"><i class="fa fa-times-circle"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">No entregadas</div>
					<div class="ci-kpi__value"><%=ciN(t_NoEntregado)%></div>
					<div class="ci-kpi__pct"><%=ciPctTxt(t_NoEntregado, t_Abiertos)%> del total</div>
				</div>
			</div>
		</div>

		<!-- Antigüedad de guías en calle -->
		<%
		' Sólo para la solapa de guías (tabla Solicitudes, que tiene FechaAsignado)
		if Trim(table) = "Solicitudes" then
			Dim trB(5), trU(5)
			trTotal = 0 : trSuma = 0 : trConDias = 0 : trMax = 0
			for k = 0 to 5 : trB(k) = 0 : next
			trFilas = "" : trUsr = "" : trUsrNombre = "" : trDet = "" : trIdx = 0

			On Error Resume Next
			set rTr = conn.execute("select s.ID, isnull(u.apellido,'') + ' ' + isnull(u.nombre,'') as mensajero, s.UsuarioID, " & _
				"case when s.clienteID = 7 then isnull(s.Guia_Numero,'') + isnull(s.Guia_Codigo,'') else isnull(s.codSeg,'') end as guia, " & _
				"isnull(s.d_map_ad_address,'') as dir, " & _
				"case when s.FechaAsignado is null then -1 else DATEDIFF(day, s.FechaAsignado, GETDATE()) end as dias " & _
				"from Solicitudes s left join usuarios u on u.UsuarioID = s.UsuarioID " & _
				"where s.estadoID = 3 and s.cierreID = 0 and s.historico = 0 " & _
				"order by mensajero, s.UsuarioID, dias desc")
			trError = (Err.Number <> 0)
			Err.Clear
			On Error Goto 0

			if not trError then
				while not rTr.eof
					if "" & rTr("UsuarioID") <> trUsr then
						if trUsr <> "" then trFilas = trFilas & trFilaUsuario()
						trUsr = "" & rTr("UsuarioID")
						trUsrNombre = Trim("" & rTr("mensajero"))
						if trUsrNombre = "" then trUsrNombre = "Sin mensajero"
						for k = 0 to 5 : trU(k) = 0 : next
						trUCant = 0 : trUSuma = 0 : trUConDias = 0 : trUMax = 0 : trDet = ""
					end if

					d = CLng(rTr("dias"))
					b = trBucket(d)
					trB(b) = trB(b) + 1 : trU(b) = trU(b) + 1
					trTotal = trTotal + 1 : trUCant = trUCant + 1
					if d >= 0 then
						trSuma = trSuma + d : trConDias = trConDias + 1
						trUSuma = trUSuma + d : trUConDias = trUConDias + 1
						if d > trMax then trMax = d
						if d > trUMax then trUMax = d
					end if

					trDet = trDet & "<tr><td class=""ci-mono""><a href=""ventas-modi/" & rTr("ID") & "/1/"">" & ciH(rTr("guia")) & "</a></td><td>" & ciH(rTr("dir")) & "</td><td class=""text-right"">" & trPill(d) & "</td></tr>"
					rTr.movenext
				wend
				if trUsr <> "" then trFilas = trFilas & trFilaUsuario()
				rTr.close
			end if
			set rTr = nothing
		%>
		<div class="ci-card ci-card--table ci-transito">
			<div class="ci-card__head">
				<h3><i class="fa fa-clock-o"></i> Gu&iacute;as en calle &middot; d&iacute;as desde la asignaci&oacute;n</h3>
				<span class="ci-chip"><%=ciN(trTotal)%> en calle</span>
			</div>

			<%if trError then%>
				<div class="ci-empty ci-empty--block">No se pudo calcular la antig&uuml;edad de las gu&iacute;as en calle.</div>
			<%elseif trTotal = 0 then%>
				<div class="ci-empty ci-empty--block"><i class="fa fa-check-circle"></i> No hay gu&iacute;as en calle.</div>
			<%else%>
				<div class="ci-age-summary">
					<div class="ci-age-stat"><span>Promedio</span><strong><%=trDiasTxt(trSuma, trConDias)%></strong></div>
					<div class="ci-age-stat"><span>M&aacute;s antigua</span><strong><%=trMax%> <%if trMax = 1 then%>d&iacute;a<%else%>d&iacute;as<%end if%></strong></div>
					<div class="ci-age-stat ci-age-stat--alert"><span>M&aacute;s de 7 d&iacute;as</span><strong><%=ciN(trB(3) + trB(4))%></strong></div>
				</div>

				<div class="ci-age-bar">
					<%for k = 0 to 5
						if trB(k) > 0 then%><span class="ci-age-b<%=k%>" style="width:<%=Replace(ciPct(trB(k), trTotal),",",".")%>%" title="<%=trEtiqueta(k)%>: <%=trB(k)%>"></span><%end if
					next%>
				</div>
				<div class="ci-age-legend">
					<%for k = 0 to 5
						if k < 5 or trB(5) > 0 then%>
						<div><i class="ci-age-dot ci-age-b<%=k%>"></i><%=trEtiqueta(k)%> <strong><%=ciN(trB(k))%></strong> <span><%=ciPctTxt(trB(k), trTotal)%></span></div>
					<%	end if
					next%>
				</div>

				<div class="table-responsive">
					<table class="table ci-table ci-age-table">
						<thead>
							<tr>
								<th>Mensajero</th>
								<th class="text-right">En calle</th>
								<th class="text-right">0&ndash;1 d</th>
								<th class="text-right">2&ndash;3 d</th>
								<th class="text-right">4&ndash;7 d</th>
								<th class="text-right">8&ndash;15 d</th>
								<th class="text-right">+15 d</th>
								<th class="text-right">Promedio</th>
								<th class="text-right">M&aacute;x.</th>
								<th></th>
							</tr>
						</thead>
						<tbody><%=trFilas%></tbody>
					</table>
				</div>
			<%end if%>
		</div>
		<%
		end if
		%>
		<script>
			function ciAgeToggle(tr) {
				var det = document.getElementById(tr.getAttribute('data-target'));
				if (!det) return;
				var abrir = det.hasAttribute('hidden');
				if (abrir) det.removeAttribute('hidden'); else det.setAttribute('hidden', '');
				tr.classList.toggle('is-open', abrir);
			}
		</script>

		<!-- Cierres -->
		<div class="ci-grid ci-grid--2">
			<div class="ci-card">
				<div class="ci-card__head">
					<h3><i class="fa fa-hourglass-half"></i> Pendientes de cierre</h3>
					<span class="ci-chip"><%=ciN(t_entregaPend + t_noentregaPend)%> servicios</span>
				</div>
				<div class="ci-split">
					<div><span class="ci-dot s-success"></span> Entregadas <strong><%=ciN(t_entregaPend)%></strong></div>
					<div><span class="ci-dot s-rose"></span> No entregadas <strong><%=ciN(t_noentregaPend)%></strong></div>
				</div>
				<div class="ci-progress" title="Efectividad">
					<span style="width:<%=Replace(ciPct(t_entregaPend, t_entregaPend + t_noentregaPend),",",".")%>%"></span>
				</div>
				<div class="ci-card__foot">Efectividad <strong><%=ciPctTxt(t_entregaPend, t_entregaPend + t_noentregaPend)%></strong></div>
			</div>

			<div class="ci-card">
				<div class="ci-card__head">
					<h3><i class="fa fa-lock"></i> &Uacute;ltimo cierre</h3>
					<span class="ci-chip"><%if periodoCierre <> "" then%>Per&iacute;odo <%=ciH(periodoCierre)%><%else%>Sin cierres<%end if%></span>
				</div>
				<div class="ci-split">
					<div><span class="ci-dot s-success"></span> Entregadas <strong><%=ciN(t_entregaCierre)%></strong></div>
					<div><span class="ci-dot s-rose"></span> No entregadas <strong><%=ciN(t_noentregaCierre)%></strong></div>
				</div>
				<div class="ci-progress" title="Efectividad">
					<span style="width:<%=Replace(ciPct(t_entregaCierre, t_entregaCierre + t_noentregaCierre),",",".")%>%"></span>
				</div>
				<div class="ci-card__foot">Efectividad <strong><%=ciPctTxt(t_entregaCierre, t_entregaCierre + t_noentregaCierre)%></strong></div>
			</div>
		</div>

		<!-- Guías sin asignar -->
		<%
		totalPendientes = 0
		set rCnt = conn.execute("select count(*) as cantidad from enviosbase where historico=0 and isnull(NroGuia,'') not like '%Nro Guia'")
		if not rCnt.eof then totalPendientes = CLng(rCnt("cantidad"))
		rCnt.close : set rCnt = nothing
		%>
		<div class="ci-card ci-card--table">
			<div class="ci-card__head">
				<h3><i class="fa fa-map-signs"></i> Gu&iacute;as sin asignar</h3>
				<span class="ci-chip ci-chip--danger"><%=ciN(totalPendientes)%> pendientes</span>
			</div>
			<%if totalPendientes = 0 then%>
				<div class="ci-empty ci-empty--block"><i class="fa fa-check-circle"></i> No hay gu&iacute;as pendientes de asignar.</div>
			<%else%>
			<div class="table-responsive">
				<table id="ci-tbl-sinasignar" class="table ci-table" width="100%">
					<thead>
						<tr>
							<th style="width:22%">Gu&iacute;a</th>
							<th>Domicilio</th>
							<th>Localidad</th>
							<th>Provincia</th>
						</tr>
					</thead>
					<tbody>
					<%
					set rAs = conn.execute("select nroguia, domicilio, localidad, provincia from enviosbase where historico=0 and isnull(NroGuia,'') not like '%Nro Guia' order by fechaCarga")
					while not rAs.eof %>
						<tr>
							<td class="ci-mono"><%=ciH(rAs("nroguia"))%></td>
							<td><%=ciH(rAs("domicilio"))%></td>
							<td><%=ciH(rAs("localidad"))%></td>
							<td><%=ciH(rAs("provincia"))%></td>
						</tr>
					<%	rAs.movenext
					wend
					rAs.close : set rAs = nothing %>
					</tbody>
				</table>
			</div>
			<%end if%>
		</div>

	<%else
		' ---------- Vista de operador ----------
		uidOp = CLng("0" & session("usuarioID"))
		set rV = conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=3 and usuarioID=" & uidOp & " and historico=0")
		t_enTransito = rV("cantidad")

		verExtendido = (solapa_activa="SANTANDER" or solapa_activa="NEWPGA" or solapa_activa="EVENTUALES")
		if verExtendido then
			set rV = conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and historico=0 and estadoID in(4,5) and usuarioID=" & uidOp)
			t_sinFin = rV("cantidad")
			set rV = conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and historico=0 and estadoID in(12) and usuarioID=" & uidOp)
			t_enTramite = rV("cantidad")
		end if
		set rV = nothing
	%>
		<div class="ci-grid <%if verExtendido then%>ci-grid--3<%else%>ci-grid--1<%end if%>">
			<%if verExtendido then%>
			<a href="<%=linkEntramite%>" class="ci-kpi ci-kpi--link ci-kpi--orange">
				<div class="ci-kpi__icon"><i class="fa fa-clock-o"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">En tr&aacute;mite</div>
					<div class="ci-kpi__value"><%=ciN(t_enTramite)%></div>
					<div class="ci-kpi__pct">Ver servicios <i class="fa fa-arrow-right"></i></div>
				</div>
			</a>
			<%end if%>
			<a href="<%=linkEntrasito%>" class="ci-kpi ci-kpi--link ci-kpi--warning">
				<div class="ci-kpi__icon"><i class="fa fa-truck"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">En calle</div>
					<div class="ci-kpi__value"><%=ciN(t_enTransito)%></div>
					<div class="ci-kpi__pct">Ver servicios <i class="fa fa-arrow-right"></i></div>
				</div>
			</a>
			<%if verExtendido then%>
			<a href="<%=linksinfin%>" class="ci-kpi ci-kpi--link ci-kpi--info">
				<div class="ci-kpi__icon"><i class="fa fa-flag-checkered"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">Sin finalizar</div>
					<div class="ci-kpi__value"><%=ciN(t_sinFin)%></div>
					<div class="ci-kpi__pct">Ver servicios <i class="fa fa-arrow-right"></i></div>
				</div>
			</a>
			<%end if%>
		</div>
	<%end if%>

<%end if%>
	</section>
</div>
<!-- /.content-wrapper -->
