<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%
' Parámetros sólo numéricos (vienen de la URL)
usuarioID = "" & request("usuarioID")
fecha = "" & request("fecha")
if not IsNumeric(usuarioID) or usuarioID = "" or not IsNumeric(fecha) or fecha = "" then response.end
usuarioID = CLng(usuarioID)
fecha = CLng(fecha)
barras = "CB"' request("barras")

' Orden de recorrido guardado (arrastrando filas). Si la tabla HojaRutaOrden
' todavía no existe se usa el orden de siempre (por destinatario).
ordenGuardado = true
On Error Resume Next
set rs = conn.execute("select d.*, o.orden as ordenRecorrido from Lista_Envios_Ruta_Detalle d " & _
	"left join HojaRutaOrden o on o.usuarioID = d.usuarioID and o.fecha = d.FechaFiltro and o.guia = d.guia " & _
	"where d.usuarioID=" & usuarioID & " and d.FechaFiltro=" & fecha & " " & _
	"order by case when o.orden is null then 1 else 0 end, o.orden, d.d_nombre")
if Err.Number <> 0 then
	Err.Clear
	ordenGuardado = false
	set rs = conn.execute("select * from Lista_Envios_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")
end if
On Error Goto 0

if rs.eof then response.end

set rC = conn.execute("select count(*) as vCantidadPiezas from Lista_Envios_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha )
CantidadPiezas = rC("vCantidadPiezas")
%>
  
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.8.1/html2pdf.bundle.min.js" integrity="sha512-vDKWohFHe2vkVWXHp3tKvIxxXg0pJxeid5eo+UjdjME3DBFBn2F8yWOE0XmiFcFbXxrEOR1JriWEno5Ckpn15A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<!-- FontAwesome 4.7.0 -->
<link href="<%=Application("Dominio")%>bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

<script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.0/dist/JsBarcode.all.min.js"></script>

<style>
	.ci-tools { display:flex; align-items:center; gap:12px; flex-wrap:wrap; margin:0 0 12px; padding:10px 14px; border-radius:10px; background:#fff8eb; border:1px solid #fde3a7; font-family:Poppins, Arial, sans-serif; font-size:13px; color:#78350f; }
	.ci-tools strong { color:#13233a; }
	.ci-tools .ci-sp { flex:1; }
	.ci-tools button { height:34px; padding:0 14px; border-radius:8px; border:1px solid #d7dde6; background:#fff; color:#334155; font-family:inherit; font-size:13px; font-weight:600; cursor:pointer; }
	.ci-tools button.ci-prim { background:#13233a; border-color:#13233a; color:#fff; }
	.ci-estado-orden { font-weight:600; }
	.ci-estado-orden.ok { color:#047857; }
	.ci-estado-orden.err { color:#b91c1c; }
	#ci-filas tr { cursor:grab; }
	#ci-filas tr:hover td { background:#fffbeb; }
	#ci-filas tr.ci-ghost td { background:#fde68a !important; opacity:.6; }
	#ci-filas tr.ci-drag td { background:#fff; box-shadow:0 8px 20px rgba(0,0,0,.18); }
	.ci-handle { display:inline-block; color:#94a3b8; font-size:14px; margin-right:6px; vertical-align:middle; }
	.ci-nro { display:inline-block; min-width:20px; padding:1px 5px; border-radius:5px; background:#13233a; color:#fff; font-size:10px; font-weight:700; font-family:Arial, sans-serif; vertical-align:middle; margin-right:4px; }
	@media print {
		.ci-tools, .ci-handle, .ci-nro { display:none !important; }
		#ci-filas tr { cursor:default; }
	}
</style>
<body >	 	
<div class="ci-tools" id="ci-tools">
	<i class="fa fa-arrows-v"></i>
	<span><strong>Orden de recorrido:</strong> arrastr&aacute; las filas para cambiarlo. Se guarda solo.</span>
	<span class="ci-estado-orden" id="ci-estado-orden"><%if not ordenGuardado then%>(falta crear la tabla HojaRutaOrden: el orden no se va a guardar)<%end if%></span>
	<span class="ci-sp"></span>
	<button type="button" id="ci-reset" title="Volver al orden alfab&eacute;tico por destinatario">Restablecer orden</button>
	<button type="button" id="ci-mapa"><i class="fa fa-map-marker"></i> Ver en el mapa</button>
	<button type="button" class="ci-prim" onclick="window.print()"><i class="fa fa-print"></i> Imprimir</button>
</div>
 
 

<div id="divExport">
 
<table id="tablaExport" style="<%=css_table%>">
    <tr>
        <td>
             <table width="100%" style="<%=css_table%>">
                <tr>
                     
                    <td>
                        <h2 style="<%=css_h2%>">COORDINT <span style="<%=css_h2_span%>">Hoja - <!--<%'=rs("FechaFiltro")%>/--><%=rs("usuarioID")%></span></h2>
                    </td>
                    <td style="<%=cssbs_col__3%>">
                        <div style="<%=cssbs_text__right%>">
                            <div style="<%=css_div_iddoc%>">
                                <div style="<%=css_div_iddoc_text%>"><strong><%=ArmarFecha(fecha)%></strong> 
								 - <strong><%=rs("entrega")%></strong> 
                                 - Piezas: <strong><%=CantidadPiezas%></strong></div>
                            </div>
                        </div>
                    </td>
                </tr>
            </table> 
 
		</td>
	</tr>
	  
	 <tr>
		<td>
			<table style="<%=css_table_color%>">
				<tr>
					<td>
						<table style="<%=css_table%>">
							<thead>
							<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>  text-align:center;"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Guia</span>
								</td>
								<td style="<%=css_td_col_ref_title%>  text-align:center;"  width="20%"> 
									<span style="<%=css_td_col_ref_title_text%>">Direccion</span>
								</td>
								
								
								<td style="<%=css_td_col_ref_title%>  text-align:center;"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Destinario</span>
								</td>
								 <td style="<%=css_td_col_ref_title%>"  width="5%"> 
									<span style="<%=css_td_col_ref_title_text%>">Telefono</span>
								</td> 
								<td style="<%=css_td_col_ref_title%>  text-align:center;" width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Firma</span>
								</td>
								<td style="<%=css_td_col_ref_title%>  text-align:center;" width="15%"> 
									<span style="<%=css_td_col_ref_title_text%>">Aclaracion</span>
								</td>
								<td style="<%=css_td_col_ref_title%> text-align:center;" width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">DNI</span>
								</td>
								<td style="<%=css_td_col_ref_title%>  text-align:center;" width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Vinculo</span>
								</td>
								<td style="<%=css_td_col_ref_title%>  text-align:center;" width="5%"> 
									<span style="<%=css_td_col_ref_title_text%>">Fecha</span>
								</td>
								
							</tr>
							</thead>
							<tbody id="ci-filas">
							<%
							entro = false
							Piezas = 0
							 
							while not rs.eof
								entro = true
								Piezas = Piezas + 1%>
								<tr data-solicitudid="<%=Server.HTMLEncode("" & rs("id"))%>" data-direccion="<%=Server.HTMLEncode("" & rs("d_map_ad_address"))%>" data-barrio="<%=Server.HTMLEncode("" & rs("campo12"))%>" data-ciudad="<%=Server.HTMLEncode("" & rs("campo15"))%>" data-codigopostal="<%=Server.HTMLEncode("" & rs("d_codigoPostal"))%>" style="" data-guia="<%=Server.HTMLEncode("" & rs("guia"))%>">
									<td style="<%=css_td_col_ref%> text-align:center;"> 
										<span class="ci-handle" title="Arrastrar"><i class="fa fa-bars"></i></span><span class="ci-nro"><%=Piezas%></span>
										
										<%if barras = "CB" then%>
										<img id="codigo_<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>"/>
										<br />
										<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong></span>
										<%end if%>
										<%if barras = "SB" then%>
										<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong> </span>
										<%end if%>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%> font-size:10px"><strong><%=rs("d_map_ad_address")%><br /><%=rs("aclaraciones")%>&nbsp;(<%=rs("dir_barrio")%>)</span>
									</td>
									
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text_tel%>"><strong><%=ucase(rs("d_nombre"))%></strong></span>
									</td>
									 <td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_telefono")%></span>
									</td> 
									
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"></span>
									</td>
								</tr>
								<%rs.movenext
								 
							
							wend%>
							</tbody>
							
							<!--<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>" colspan="8"> 
									<span style="<%=css_td_col_ref_title_text%>">Piezas: <%=Piezas%> </span>
								</td>
								   
							</tr>-->
							
						</table>
					</td>
				</tr>
			</table>
		</td>
	</tr>

	 
</table>
</div>
</body>


<%if barras = "CB" then
	if entro then%>
		<script>
		<%rs.movefirst
		while not rs.eof%>
							
			 
			JsBarcode("#codigo_<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>", "<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>", {
			  format: "CODE128",
			  displayValue: false,
			  height: 20,
			})
			<%rs.movenext
		wend%>
	 
		</script>
	<%end if		
			   
end if%>


<%set rs = nothing%>
<!--<div >
	<button id="cmd" onclick="goPDF()" style="<%=cssbs_btn%><%=cssbs_btn_primary%>">Generar PDF</button>
	
	<button id="cmd" onclick="window.print()" style="<%=cssbs_btn%><%=cssbs_btn_primary%>">Imprimir</button>
</div>-->
 
<script src="https://cdn.jsdelivr.net/npm/sortablejs@1.15.2/Sortable.min.js"></script>
<script>
(function () {
	var tbody = document.getElementById('ci-filas');
	var estado = document.getElementById('ci-estado-orden');
	var usuarioID = '<%=usuarioID%>', fecha = '<%=fecha%>';
	var puedeGuardar = <%if ordenGuardado then%>true<%else%>false<%end if%>;
	var timer = null;
	if (!tbody) return;

	function numerar() {
		var filas = tbody.querySelectorAll('tr[data-guia]');
		for (var i = 0; i < filas.length; i++) {
			var n = filas[i].querySelector('.ci-nro');
			if (n) n.textContent = i + 1;
		}
	}
	function msg(t, cls) { estado.textContent = t; estado.className = 'ci-estado-orden ' + (cls || ''); }

	function guardar(reset) {
		if (!puedeGuardar) return;
		var guias = [];
		var filas = tbody.querySelectorAll('tr[data-guia]');
		for (var i = 0; i < filas.length; i++) guias.push(filas[i].getAttribute('data-guia'));
		msg('Guardando\u2026');
		var body = 'usuarioID=' + encodeURIComponent(usuarioID) + '&fecha=' + encodeURIComponent(fecha) +
			(reset ? '&reset=1' : '&guias=' + encodeURIComponent(guias.join('\n')));
		fetch('<%=Application("Dominio")%>HOJ_Orden_Guardar.asp', { method: 'POST', credentials: 'same-origin',
			headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: body })
			.then(function (r) { if (!r.ok) throw ('error ' + r.status); return r.text(); })
			.then(function (t) {
				if (t.trim() === 'ok') { msg(reset ? '\u2713 Orden restablecido' : '\u2713 Orden guardado', 'ok'); if (window.ciRefrescarMapa) window.ciRefrescarMapa(); if (reset) location.reload(); }
				else msg('No se pudo guardar el orden (respuesta: ' + t.trim().slice(0, 40) + ')', 'err');
			})
			.catch(function (e) { msg('No se pudo guardar el orden (' + e + ')', 'err'); });
	}

	if (window.Sortable) Sortable.create(tbody, {
		animation: 150,
		ghostClass: 'ci-ghost',
		dragClass: 'ci-drag',
		onEnd: function (e) {
			if (e.oldIndex === e.newIndex) return;
			numerar();
			clearTimeout(timer);
			timer = setTimeout(function () { guardar(false); }, 400);
		}
	});

	var ventanaMapa = null;
	document.getElementById('ci-mapa').addEventListener('click', function () {
		ventanaMapa = window.open('<%=Application("Dominio")%>HOJ_Mapa.asp?usuarioID=' + usuarioID + '&fecha=' + fecha, 'mapaHoja' + usuarioID + fecha);
	});
	window.ciRefrescarMapa = function () {
		try { if (ventanaMapa && !ventanaMapa.closed) ventanaMapa.location.reload(); } catch (e) {}
	};

	document.getElementById('ci-reset').addEventListener('click', function () {
		if (!puedeGuardar) { location.reload(); return; }
		if (confirm('\u00BFVolver al orden alfab\u00E9tico por destinatario?')) guardar(true);
	});
})();
</script>
<script>
function goPDF(){
    var pdf_content = document.getElementById("divExport");
	var options = {
      margin:       0,
      filename:     'HojaDeRuta.pdf',
      image:        { type: 'jpeg', quality: 0.98 },
      html2canvas:  { scale: 0 },
      jsPDF:        { unit: 'in', format: 'a4', orientation: 'l' }
    };
  
	html2pdf(pdf_content, options);
}
 
</script>
 

 
 


 

