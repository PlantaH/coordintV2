<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%
usuarioID = request("usuarioID")
fecha = request("fecha")

set rs = conn.execute("select * from Lista_Envios_Ruta_Detalle where   usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")
 

set rC = conn.execute("select count(*) as vCantidadPiezas from Lista_Envios_Ruta_Detalle where    usuarioID=" & usuarioID & " and FechaFiltro=" & fecha )
CantidadPiezas = rC("vCantidadPiezas")
%>
  
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.8.1/html2pdf.bundle.min.js" integrity="sha512-vDKWohFHe2vkVWXHp3tKvIxxXg0pJxeid5eo+UjdjME3DBFBn2F8yWOE0XmiFcFbXxrEOR1JriWEno5Ckpn15A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Libre+Barcode+128&family=Libre+Barcode+39+Text&display=swap" rel="stylesheet">

<!-- FontAwesome 4.7.0 -->
<link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

<body >	 	
 <style>
.libre-barcode-39-text-regular {
  font-family: "Libre Barcode 39 Text", system-ui;
  font-weight: 400;
  font-style: normal;
   font-size:30px
}
.libre-barcode-128-regular {
  font-family: "Libre Barcode 128", system-ui;
  
  font-style: normal;
  font-size:60px
}

</style>

<div id="divExport">
 
<table id="tablaExport" style="<%=css_table%>">
    <tr>
        <td>
             <table width="100%" style="<%=css_table%>">
                <tr>
                    <td style="<%=cssbs_col__3%>">
                        <img src="https://www.nhz.com.ar/si/base/nav_log_xl_blanco.png" style="<%=css_page_logo%>">
                    </td>
                    <td>
                        <h2 style="<%=css_h2%>">NX - HOJA DE RUTA <span style="<%=css_h2_span%>">Nro:<%=rs("FechaFiltro")%>/<%=rs("usuarioID")%></span></h2>
                    </td>
                    <td style="<%=cssbs_col__3%>">
                        <div style="<%=cssbs_text__right%>">
                            <div style="<%=css_div_iddoc%>">
                                <div style="<%=css_div_iddoc_text%>">Ruta: <strong><%=rs("entrega")%></strong></div>
                                <div style="<%=css_div_iddoc_text%>">Fecha: <strong><%=ArmarFecha(fecha)%></strong></div>
								<div style="<%=css_div_iddoc_text%>">Piezas: <strong><%=CantidadPiezas%></strong></div>
                            </div>
                        </div>
                    </td>
                </tr>
            </table> 
 
		</td>
	</tr>
	  
	 <tr>
		<td>
			<table style="">
				<tr>
					<td>
						<table style="">
							<tr style="">
								<td style=""  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Orden/Pieza</span>
								</td>
								<td style=""  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Direccion</span>
								</td>
								<td style="<%=css_td_col_ref_title%>"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Solicitante</span>
								</td>
								
								<td style=""  width="20%"> 
									<span style="<%=css_td_col_ref_title_text%>"></span>
								</td>
								
								<td style=""  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Orden/Pieza</span>
								</td>
								<td style=""  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Direccion</span>
								</td>
								<td style="<%=css_td_col_ref_title%>"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Solicitante</span>
								</td>
								
								<td style=""  width="20%"> 
									<span style="<%=css_td_col_ref_title_text%>"></span>
								</td>
								 	
								
							</tr>
							<%
							p = 0 
							while not rs.eof
								p = p +1
								if p = 1 then%>
									<tr style="">
								<%end if%>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong><br /><%=rs("codseg")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_map_ad_address")%><br /><%=rs("d_aclaraciones")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_nombre")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:center;"> 
										<img alt='Barcode Generator TEC-IT' src='https://barcode.tec-it.com/barcode.ashx?data=<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>&code=Code128&translate-esc=on' height="50px"  />
										<!--<span class="libre-barcode-128-regular">*<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>*</span>-->
									</td>
								<%if p=2 then	 
									p=0%>
								</tr>
								<%end if
								
								rs.movenext
								 
							
							wend%>
						</table>
					</td>
				</tr>
			</table>
		</td>
	</tr>

	 
</table>
</div>
</body>
<%set rs = nothing%>

<!--<div >
	<button id="cmd" onclick="goPDF()" style="<%=cssbs_btn%><%=cssbs_btn_primary%>">Generar PDF</button>
	
	<button id="cmd" onclick="window.print()" style="<%=cssbs_btn%><%=cssbs_btn_primary%>">Imprimir</button>
</div>-->
 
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