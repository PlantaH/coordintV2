<%
PER_Alta = false
url_imprimir = "http://148.113.197.232/coordint/RPT_Imprimir_Hoja.asp"

'------------------------------------------------------------------
' Hojas de ruta - indicadores del día
'------------------------------------------------------------------
hrHojas = 0 : hrGuias = 0 : hrMens = 0
filtroExt = ""
if session("Cliente_AsignadorExterno") then filtroExt = " and AsignadorExternoID=" & CLng("0" & session("UsuarioID"))
On Error Resume Next
set rH = conn.execute("select count(*) as hojas, isnull(sum(cantidad),0) as guias, count(distinct usuarioID) as mens from Lista_Envios_Ruta where fecha = CONVERT(varchar(8), GETDATE(), 112)" & filtroExt)
if Err.Number = 0 then
	if not rH.eof then hrHojas = rH("hojas") : hrGuias = rH("guias") : hrMens = rH("mens")
	rH.close
end if
set rH = nothing
Err.Clear
On Error Goto 0
%>
<div class="content-wrapper ci-dash">

	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Env&iacute;os &middot; Hojas de ruta</div>
			<h1 class="ci-page-title">Hojas de ruta</h1>
			<p class="ci-page-sub">Una hoja por mensajero y d&iacute;a de asignaci&oacute;n. Desde ac&aacute; ves sus gu&iacute;as o las traspas&aacute;s a otro mensajero.</p>
		</div>
	</section>

	<section class="content ci-content">

		<div class="ci-grid ci-grid--3">
			<div class="ci-kpi ci-kpi--info"><div class="ci-kpi__icon"><i class="fa fa-file-text-o"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Hojas de hoy</div><div class="ci-kpi__value"><%=hrHojas%></div><div class="ci-kpi__pct">generadas con las asignaciones del d&iacute;a</div></div></div>
			<div class="ci-kpi ci-kpi--warning"><div class="ci-kpi__icon"><i class="fa fa-truck"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Gu&iacute;as en las hojas de hoy</div><div class="ci-kpi__value"><%=hrGuias%></div><div class="ci-kpi__pct">asignadas hoy</div></div></div>
			<div class="ci-kpi ci-kpi--success"><div class="ci-kpi__icon"><i class="fa fa-users"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Mensajeros con hoja hoy</div><div class="ci-kpi__value"><%=hrMens%></div><div class="ci-kpi__pct">salen a la calle hoy</div></div></div>
		</div>

		<div class="ci-card ci-card--table ci-lotes">
			<div class="ci-card__head">
				<h3><i class="fa fa-map-o"></i> Hojas de ruta</h3>
			</div>
			<table id="tablaDatos" class="table ci-table ci-hojas" style="width:100%">
				<thead>
					<tr>
						<th>ID</th>
						<th>FechaInt</th>
						<th>Mensajero</th>
						<th>Fecha de asignaci&oacute;n</th>
						<th>Gu&iacute;as</th>
						<th></th>
						<th></th>
						<th></th>
						<th></th>
						<th></th>
						<th></th>
					</tr>
				</thead>
			</table>
		</div>

	</section>
</div>
<!-- /.content-wrapper -->
