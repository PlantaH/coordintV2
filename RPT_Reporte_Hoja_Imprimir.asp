<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%
' Reporte de hoja de ruta (menu Reportes). Mismo formato que VEN_ImprimirHoja.asp,
' pero con los datos de RPT_Ruta_Detalle.
' Recibe usuarioID y fechaDesde (aaaa-mm-dd)
usuarioID = Trim("" & request("usuarioID"))
fecha = Replace(Trim("" & request("fechaDesde")), "-", "")
if not IsNumeric(usuarioID) or usuarioID = "" or not IsNumeric(fecha) or Len(fecha) <> 8 then
	response.write "Falta elegir el repartidor o la fecha."
	response.end
end if
usuarioID = CLng(usuarioID)
fecha = CLng(fecha)

' Columnas que tiene la vista: las que no esten se toman como vacias
Dim columnas, extraCP, extraLoc
Set columnas = Server.CreateObject("Scripting.Dictionary")
Set extraCP = Server.CreateObject("Scripting.Dictionary")
Set extraLoc = Server.CreateObject("Scripting.Dictionary")
set rsCol = conn.execute("select * from RPT_Ruta_Detalle where 1=0")
for each f in rsCol.fields
	columnas(LCase(f.name)) = true
next
rsCol.close
set rsCol = nothing

Function CampoRpt(nombre)
	CampoRpt = ""
	if columnas.Exists(LCase(nombre)) then CampoRpt = Trim("" & rs(nombre))
End Function

Function TextoHTML(texto)
	TextoHTML = Server.HTMLEncode("" & texto)
End Function

ordenBase = "d_nombre"
if columnas.Exists("fechaasignado") then ordenBase = "FechaAsignado"

' Orden de recorrido guardado (el mismo que usa la hoja de ruta). Si la tabla
' HojaRutaOrden todavia no existe se usa el orden de siempre.
ordenGuardado = true
On Error Resume Next
set rs = conn.execute("select d.*, o.orden as ordenRecorrido from RPT_Ruta_Detalle d " & _
	"left join HojaRutaOrden o on o.usuarioID = d.usuarioID and o.fecha = d.FechaFiltro and o.guia = d.guia " & _
	"where d.usuarioID=" & usuarioID & " and d.FechaFiltro=" & fecha & " " & _
	"order by case when o.orden is null then 1 else 0 end, o.orden, d." & ordenBase)
if Err.Number <> 0 then
	Err.Clear
	ordenGuardado = false
end if
On Error Goto 0
if not ordenGuardado then
	set rs = conn.execute("select * from RPT_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by " & ordenBase)
end if

if rs.eof then
	response.write "No hay piezas para ese repartidor en esa fecha."
	response.end
end if

' Si el reporte no trae localidad o codigo postal, se completan desde la hoja de ruta
if not columnas.Exists("dir_barrio") or not columnas.Exists("d_codigopostal") then
	On Error Resume Next
	set rsX = conn.execute("select guia, d_codigoPostal, dir_barrio from Lista_Envios_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha)
	if Err.Number = 0 then
		do while not rsX.eof
			claveGuia = Trim("" & rsX("guia"))
			extraCP(claveGuia) = Trim("" & rsX("d_codigoPostal"))
			extraLoc(claveGuia) = Trim("" & rsX("dir_barrio"))
			rsX.movenext
			if Err.Number <> 0 then exit do
		loop
		rsX.close
	end if
	Err.Clear
	On Error Goto 0
end if

set rC = conn.execute("select count(*) as vCantidadPiezas from RPT_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha )
CantidadPiezas = rC("vCantidadPiezas")
%>
  

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<!-- FontAwesome 4.7.0 -->
<link href="<%=Application("Dominio")%>bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

<script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.0/dist/JsBarcode.all.min.js"></script>

<style>
	.ci-tools { display:flex; justify-content:flex-end; gap:12px; margin:0 0 12px; font-family:Poppins, Arial, sans-serif; }
	.ci-tools button { height:34px; padding:0 14px; border-radius:8px; border:1px solid #d7dde6; background:#fff; color:#334155; font-family:inherit; font-size:13px; font-weight:600; cursor:pointer; }
	.ci-tools button.ci-prim { background:#13233a; border-color:#13233a; color:#fff; }
	#ci-filas tr { page-break-inside:avoid; break-inside:avoid; }
	.ci-nro { display:inline-block; min-width:20px; padding:1px 5px; border-radius:5px; background:#13233a; color:#fff; font-size:10px; font-weight:700; font-family:Arial, sans-serif; vertical-align:middle; margin-right:4px; }

	/* Caratula: solo aparece al usar "Imprimir con caratula". Entra siempre en una hoja,
	   vertical u horizontal: la altura es fija y el texto se achica si hace falta. */
	#ci-caratula { display:none; box-sizing:border-box; width:100%; height:170mm; overflow:hidden; color:#000; background:#fff; font-family:Verdana, Arial, sans-serif; }
	#ci-caratula * { box-sizing:border-box; }
	#ci-caratula.ci-midiendo { display:flex; flex-direction:column; position:absolute; left:-10000px; top:0; width:180mm; }
	.car-top { flex:none; display:flex; justify-content:space-between; align-items:flex-end; border-bottom:3px solid #000; padding-bottom:6px; }
	.car-marca { font-size:24px; font-weight:700; }
	.car-marca span { font-size:16px; font-weight:400; margin-left:8px; }
	.car-fecha { font-size:20px; font-weight:700; }
	.car-cod { flex:none; text-align:center; padding:14px 0 10px; }
	.car-cod svg { display:block; margin:0 auto; max-width:100%; }
	.car-cod div { font-size:24px; font-weight:700; letter-spacing:1px; margin-top:4px; }
	.car-datos { flex:none; display:flex; border:2px solid #000; margin-bottom:12px; }
	.car-datos > div { padding:8px 12px; }
	.car-datos small { display:block; font-size:11px; }
	.car-nombre { flex:1; min-width:0; font-size:22px; font-weight:700; line-height:1.2; overflow-wrap:anywhere; }
	.car-piezas { flex:none; border-left:2px solid #000; text-align:center; font-size:30px; font-weight:700; line-height:1.1; min-width:110px; }
	.car-piezas small, .car-nombre small { font-weight:400; line-height:1.4; }
	.car-res { flex:1; min-height:0; display:flex; gap:14px; align-items:flex-start; }
	.car-panel { min-width:0; max-height:100%; }
	#car-cp { flex:0 0 26%; }
	#car-loc { flex:1; }
	.car-tit { display:flex; justify-content:space-between; font-size:12px; font-weight:700; border-bottom:2px solid #000; padding-bottom:3px; margin-bottom:2px; }
	.car-lista { column-gap:14px; font-size:14px; }
	.car-fila { display:flex; justify-content:space-between; gap:8px; padding:.2em 0; line-height:1.2; border-bottom:1px solid #bbb; break-inside:avoid; }
	.car-fila span { min-width:0; overflow-wrap:anywhere; }

	/* Codigo de la hoja de ruta en el encabezado */
	.ci-cod-hoja { text-align:center; vertical-align:middle; padding:0 8px; color:#000; }
	.ci-cod-hoja svg { display:block; margin:0 auto; }
	.ci-cod-hoja div { font-family:Verdana, Arial, sans-serif; font-size:12px; font-weight:700; letter-spacing:.5px; margin-top:2px; white-space:nowrap; }

	@media print {
		/* Lineas de la tabla como bordes reales: salen aunque el navegador no imprima fondos */
		#ci-marco { background:#fff !important; }
		#ci-tabla { border-collapse:collapse; }
		#ci-tabla td { border:1px solid #000; }
		body.ci-con-caratula #ci-caratula { display:flex; flex-direction:column; position:static; width:100%; page-break-after:always; break-after:page; page-break-inside:avoid; break-inside:avoid; }
		.ci-tools, .ci-nro { display:none !important; }
	}
</style>
<body >	 	
<div class="ci-tools" id="ci-tools">
	<button type="button" class="ci-prim" onclick="document.body.classList.remove('ci-con-caratula');window.print()"><i class="fa fa-print"></i> Imprimir</button>
	<button type="button" class="ci-prim" id="ci-imprimir-caratula"><i class="fa fa-file-text-o"></i> Imprimir con car&aacute;tula</button>
</div>

<%codigoHoja = "HR-" & usuarioID & "-" & fecha
nombreUsuario = TextoHTML(rs("entrega"))%>
<div id="ci-caratula" data-codigo="<%=codigoHoja%>">
	<div class="car-top">
		<div class="car-marca">COORDINT <span>Hoja de ruta</span></div>
		<div class="car-fecha"><%=ArmarFecha(fecha)%></div>
	</div>
	<div class="car-cod">
		<svg id="car-barras"></svg>
		<div><%=codigoHoja%></div>
	</div>
	<div class="car-datos">
		<div class="car-nombre"><small>Usuario <%=usuarioID%></small><%=nombreUsuario%></div>
		<div class="car-piezas"><small>Piezas</small><%=CantidadPiezas%></div>
	</div>
	<div class="car-res">
		<div class="car-panel" id="car-cp"><div class="car-tit"><span>C&oacute;digo postal</span><span>Piezas</span></div><div class="car-lista"></div></div>
		<div class="car-panel" id="car-loc"><div class="car-tit"><span>Localidad</span><span>Piezas</span></div><div class="car-lista"></div></div>
	</div>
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
                    <td class="ci-cod-hoja">
                        <svg id="ci-barras-hoja"></svg>
                        <div><%=codigoHoja%></div>
                    </td>
                    <td style="<%=cssbs_col__3%>">
                        <div style="<%=cssbs_text__right%>">
                            <div style="<%=css_div_iddoc%>">
                                <div style="<%=css_div_iddoc_text%>"><strong><%=ArmarFecha(fecha)%></strong> 
								 - <strong><%=nombreUsuario%></strong> 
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
			<table id="ci-marco" style="<%=css_table_color%>">
				<tr>
					<td>
						<table id="ci-tabla" style="<%=css_table%>">
							<thead>
							<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>  text-align:center;"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Guia</span>
								</td>
								<td style="<%=css_td_col_ref_title%>  text-align:center;"  width="20%"> 
									<span style="<%=css_td_col_ref_title_text%>">Direccion</span>
								</td>
								
								
								<td style="<%=css_td_col_ref_title%>  text-align:center;"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Destinatario</span>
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
							total016 = 0
							total017 = 0
							Piezas = 0
							while not rs.eof
								Piezas = Piezas + 1
								guia = CampoRpt("guia")
								codigoPieza = CampoRpt("Guia_Numero") & CampoRpt("Guia_Codigo")
								campo1 = CampoRpt("campo1")
								if campo1 = "016" then total016 = total016 + 1
								if campo1 = "017" then total017 = total017 + 1
								aclara = CampoRpt("d_aclaraciones")
								if aclara = "" then aclara = CampoRpt("aclaraciones")
								cp = CampoRpt("d_codigoPostal")
								if cp = "" and extraCP.Exists(guia) then cp = extraCP(guia)
								localidad = CampoRpt("dir_barrio")
								if localidad = "" and extraLoc.Exists(guia) then localidad = extraLoc(guia)%>
								<tr data-barrio="<%=TextoHTML(CampoRpt("campo12"))%>" data-codigopostal="<%=TextoHTML(cp)%>" data-guia="<%=TextoHTML(guia)%>">
									<td style="<%=css_td_col_ref%> text-align:center;"> 
										<span class="ci-nro"><%=Piezas%></span>
										
										<img class="ci-barra" data-codigo="<%=TextoHTML(codigoPieza)%>" alt=""/>
										<br />
										<span style="<%=css_td_col_ref_text%>"><strong><%=TextoHTML(guia)%></strong></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%> font-size:10px"><strong><%=TextoHTML(CampoRpt("d_map_ad_address"))%></strong><br /><%=TextoHTML(aclara)%><%if localidad <> "" then%>&nbsp;(<span class="ci-loc"><%=TextoHTML(localidad)%></span>)<%end if%><%if campo1 <> "" then%>&nbsp;(<%=TextoHTML(campo1)%>)<%end if%></span>
									</td>
									
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text_tel%>"><strong><%=TextoHTML(UCase(CampoRpt("d_nombre")))%></strong></span>
									</td>
									 <td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=TextoHTML(CampoRpt("d_telefono"))%></span>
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
							
							<%if total016 + total017 > 0 then%>
							<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>" colspan="9"> 
									<span style="<%=css_td_col_ref_title_text%>">Total 016: <%=total016%>&nbsp;/&nbsp;Total 017: <%=total017%></span>
								</td>
							</tr>
							<%end if%>
							
						</table>
					</td>
				</tr>
			</table>
		</td>
	</tr>

	 
</table>
</div>
</body>


<script>
(function () {
	var barras = document.querySelectorAll('img.ci-barra');
	for (var i = 0; i < barras.length; i++) {
		var codigo = barras[i].getAttribute('data-codigo');
		if (!codigo || !window.JsBarcode) continue;
		try { JsBarcode(barras[i], codigo, { format: 'CODE128', displayValue: false, height: 20 }); } catch (e) {}
	}
})();
</script>
<%set rs = nothing%>
 
<script>
// Car\u00E1tula de la hoja de ruta: resumen por c\u00F3digo postal y localidad, siempre en una sola hoja
(function () {
	var car = document.getElementById('ci-caratula');
	var boton = document.getElementById('ci-imprimir-caratula');
	if (!car || !boton) return;

	// C\u00F3digo de barras del encabezado (en pantalla y en las dos formas de imprimir)
	if (window.JsBarcode) JsBarcode('#ci-barras-hoja', car.getAttribute('data-codigo'), { format: 'CODE128', displayValue: false, width: 1.5, height: 36, margin: 0, marginLeft: 15, marginRight: 15 });

	function limpiar(t) { return String(t || '').replace(/\s+/g, ' ').trim().toUpperCase(); }
	// "San Mart\u00EDn", "san martin" y "SAN MARTIN" cuentan como la misma localidad
	function clave(t) { return t.normalize ? t.normalize('NFD').replace(/[\u0300-\u036f]/g, '') : t; }

	function agrupar(valor, vacio) {
		var mapa = {}, lista = [];
		var filas = document.querySelectorAll('#ci-filas tr[data-guia]');
		for (var i = 0; i < filas.length; i++) {
			var texto = limpiar(valor(filas[i])) || vacio, k = '_' + clave(texto);
			if (!mapa[k]) { mapa[k] = { texto: texto, cant: 0 }; lista.push(mapa[k]); }
			mapa[k].cant++;
		}
		return lista.sort(function (a, b) { return b.cant - a.cant || a.texto.localeCompare(b.texto); });
	}

	function dibujar(cont, lista) {
		cont.innerHTML = '';
		lista.forEach(function (g) {
			var f = document.createElement('div'), n = document.createElement('span'), c = document.createElement('strong');
			f.className = 'car-fila';
			n.textContent = g.texto; c.textContent = g.cant;
			f.appendChild(n); f.appendChild(c); cont.appendChild(f);
		});
	}

	// [tama\u00F1o de letra, columnas]: usa el m\u00E1s grande que entre en la hoja
	var MEDIDAS = [[14, 1], [13, 1], [12, 1], [12, 2], [11, 2], [10, 2], [10, 3], [9, 3], [8, 3], [7, 3]];
	function ajustar(panel, lista, nombreResto) {
		var cont = panel.querySelector('.car-lista'), alto = panel.parentNode.clientHeight;
		function entra() { return panel.scrollHeight <= alto && cont.scrollWidth <= cont.clientWidth + 1; }
		dibujar(cont, lista);
		for (var i = 0; i < MEDIDAS.length; i++) {
			cont.style.fontSize = MEDIDAS[i][0] + 'px';
			cont.style.columnCount = MEDIDAS[i][1];
			if (entra()) return;
		}
		// Caso extremo: las de menos piezas se juntan en un solo rengl\u00F3n, sin perder el total
		for (var n = lista.length - 2; n > 0; n--) {
			var resto = lista.slice(n), suma = 0;
			resto.forEach(function (g) { suma += g.cant; });
			dibujar(cont, lista.slice(0, n).concat([{ texto: 'OTRAS ' + resto.length + ' ' + nombreResto, cant: suma }]));
			if (entra()) return;
		}
	}

	function armar() {
		car.className = 'ci-midiendo';
		if (window.JsBarcode) JsBarcode('#car-barras', car.getAttribute('data-codigo'), { format: 'CODE128', displayValue: false, width: 2, height: 70, margin: 0, marginLeft: 20, marginRight: 20 });
		ajustar(document.getElementById('car-cp'), agrupar(function (f) { return f.getAttribute('data-codigopostal'); }, 'SIN CP'), 'CP');
		ajustar(document.getElementById('car-loc'), agrupar(function (f) {
			var l = f.querySelector('.ci-loc');
			return limpiar(l && l.textContent) || f.getAttribute('data-barrio');
		}, 'SIN LOCALIDAD'), 'LOCALIDADES');
		car.className = '';
	}

	function sacar() { document.body.classList.remove('ci-con-caratula'); }
	window.addEventListener('afterprint', sacar);
	boton.addEventListener('click', function () {
		if (!window.JsBarcode) { alert('No se pudo cargar el c\u00F3digo de barras. Revis\u00E1 la conexi\u00F3n y recarg\u00E1 la p\u00E1gina.'); return; }
		armar();
		document.body.classList.add('ci-con-caratula');
		window.print();
	});
})();
</script>
