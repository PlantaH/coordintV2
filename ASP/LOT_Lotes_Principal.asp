<%
PER_Alta = false
Permisos(71)

'------------------------------------------------------------------
' Importar guías - indicadores del encabezado
'------------------------------------------------------------------
Function lH(v)
	lH = Server.HTMLEncode("" & v)
End Function
Function lN(v)
	if IsNull(v) or "" & v = "" then v = 0
	lN = Replace(FormatNumber(CDbl(v), 0, -1, 0, -1), ",", ".")
End Function
Function lFecha(d)
	if IsNull(d) or "" & d = "" then
		lFecha = ""
	else
		lFecha = Right("0" & Day(d),2) & "/" & Right("0" & Month(d),2) & "/" & Year(d) & " " & Right("0" & Hour(d),2) & ":" & Right("0" & Minute(d),2) & " hs"
	end if
End Function

empresaLote = CLng("0" & session("IMP_ClienteID"))
ultLoteID = "" : ultLoteFecha = "" : ultLoteCant = 0
lotes30 = 0 : guias30 = 0 : fin30 = 0

On Error Resume Next
set rK = conn.execute("select top 1 ID, fechacarga, cantidadRegistros from Lista_Lotes_Archivos_Procesar where empresa=" & empresaLote & " order by fechacarga desc")
if Err.Number = 0 then
	if not rK.eof then
		ultLoteID = rK("ID") : ultLoteFecha = lFecha(rK("fechacarga")) : ultLoteCant = rK("cantidadRegistros")
	end if
	rK.close
end if
Err.Clear
set rK = conn.execute("select count(*) as lotes, isnull(sum(cantidadRegistros),0) as guias, isnull(sum(totalFinalizados),0) as fin from Lista_Lotes_Archivos_Procesar where empresa=" & empresaLote & " and fechacarga >= DATEADD(day, -30, GETDATE())")
if Err.Number = 0 then
	if not rK.eof then
		lotes30 = rK("lotes") : guias30 = rK("guias") : fin30 = rK("fin")
	end if
	rK.close
end if
Err.Clear
set rK = nothing
On Error Goto 0

pctFin30 = 0
if CDbl(guias30) > 0 then pctFin30 = Round(CDbl(fin30) * 100 / CDbl(guias30), 1)
%>
<div class="content-wrapper ci-dash">

	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Env&iacute;os &middot; Importaci&oacute;n</div>
			<h1 class="ci-page-title">Importar gu&iacute;as</h1>
			<p class="ci-page-sub">Cada archivo que import&aacute;s genera un lote de gu&iacute;as listas para asignar.</p>
		</div>
		<div class="ci-page-actions">
			<!-- #include file="Botones.asp" -->
			<%if session("IMP_ClienteID") = 7 then%>
			<button type="button" class="ci-btn-upload" onclick="window.open('UPL_Uploads_Altamodi.asp','Upload','menubar=no,location=no,resizable=yes,scrollbars=yes,status=no,width=620,height=640')">
				<span class="ci-btn-upload__ic"><i class="fa fa-upload"></i></span> Importar archivo
			</button>
			<%end if%>
		</div>
	</section>

	<section class="content ci-content">

		<div class="ci-grid ci-grid--3">
			<div class="ci-kpi ci-kpi--info">
				<div class="ci-kpi__icon"><i class="fa fa-cloud-upload"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">&Uacute;ltimo lote</div>
					<div class="ci-kpi__value"><%if ultLoteID <> "" then%>#<%=ultLoteID%><%else%>&mdash;<%end if%></div>
					<div class="ci-kpi__pct"><%if ultLoteID <> "" then%><%=ultLoteFecha%> &middot; <%=lN(ultLoteCant)%> gu&iacute;as<%else%>Todav&iacute;a no hay lotes<%end if%></div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--warning">
				<div class="ci-kpi__icon"><i class="fa fa-cubes"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">Gu&iacute;as importadas (30 d&iacute;as)</div>
					<div class="ci-kpi__value"><%=lN(guias30)%></div>
					<div class="ci-kpi__pct">en <%=lN(lotes30)%> <%if CLng(lotes30) = 1 then%>lote<%else%>lotes<%end if%></div>
				</div>
			</div>
			<div class="ci-kpi ci-kpi--success">
				<div class="ci-kpi__icon"><i class="fa fa-flag-checkered"></i></div>
				<div class="ci-kpi__body">
					<div class="ci-kpi__label">Finalizadas (30 d&iacute;as)</div>
					<div class="ci-kpi__value"><%=lN(fin30)%></div>
					<div class="ci-kpi__pct"><%=Replace(FormatNumber(pctFin30, 1, -1, 0, 0), ".", ",")%>% de lo importado</div>
				</div>
			</div>
		</div>

		<div class="ci-card ci-card--table ci-lotes">
			<div class="ci-card__head">
				<h3><i class="fa fa-folder-open-o"></i> Lotes importados</h3>
			</div>
			<table id="tablaDatos" class="table ci-table" style="width:100%">
				<thead>
					<tr>
						<th>Lote</th>
						<th>Cliente</th>
						<th>Archivo</th>
						<th>Estado</th>
						<th>Avance</th>
						<th>Fecha</th>
						<th></th>
					</tr>
				</thead>
			</table>
		</div>

	</section>
</div>
<!-- /.content-wrapper -->
