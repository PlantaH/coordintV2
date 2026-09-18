<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%
usuarioID = "1019"' request("usuarioID")
fecha = "20250428" 'request("fecha")
barras = "CB" 'request("barras")

set rs = conn.execute("select * from Lista_Envios_Ruta_Detalle where    usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")

if rs.eof then response.end

set rC = conn.execute("select count(*) as vCantidadPiezas from Lista_Envios_Ruta_Detalle where     usuarioID=" & usuarioID & " and FechaFiltro=" & fecha )
CantidadPiezas = rC("vCantidadPiezas")
%>
  
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.8.1/html2pdf.bundle.min.js" integrity="sha512-vDKWohFHe2vkVWXHp3tKvIxxXg0pJxeid5eo+UjdjME3DBFBn2F8yWOE0XmiFcFbXxrEOR1JriWEno5Ckpn15A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<!-- FontAwesome 4.7.0 -->
<link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

<script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.0/dist/JsBarcode.all.min.js"></script>

<body >	 	
 
 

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
                        <h2 style="<%=css_h2%>">NX - HOJA DE RUTA <span style="<%=css_h2_span%>">Nro:<!--<%'=rs("FechaFiltro")%>/--><%=rs("usuarioID")%></span></h2>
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
			<table style="<%=css_table_color%>">
				<tr>
					<td>
						<table style="<%=css_table%>">
							<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Orden/Pieza</span>
								</td>
								<td style="<%=css_td_col_ref_title%>"  width="20%"> 
									<span style="<%=css_td_col_ref_title_text%>">Direccion</span>
								</td>
								
								<!--<td style="<%=css_td_col_ref_title%>"  width="5%"> 
									<span style="<%=css_td_col_ref_title_text%>">Telefono</span>
								</td>-->
								<td style="<%=css_td_col_ref_title%>"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Solicitante</span>
								</td>
								
								<td style="<%=css_td_col_ref_title%>" width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Firma</span>
								</td>
								<td style="<%=css_td_col_ref_title%>" width="15%"> 
									<span style="<%=css_td_col_ref_title_text%>">Aclaracion</span>
								</td>
								<td style="<%=css_td_col_ref_title%>" width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">DNI</span>
								</td>
								<td style="<%=css_td_col_ref_title%>" width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Vinculo</span>
								</td>
								<td style="<%=css_td_col_ref_title%>" width="5%"> 
									<span style="<%=css_td_col_ref_title_text%>">Fecha</span>
								</td>
								
							</tr>
							<%
							entro = false
							total016 = 0
							total017 = 0
							while not rs.eof
								entro = true
								if rs("campo1")="016" then total016 = total016 + 1 
								if rs("campo1")="017" then total017 = total017 + 1%>
								<tr style="">
									<td style="<%=css_td_col_ref%> text-align:center;"> 
										
										<%if barras = "CB" then%>
										<img id="codigo_<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>"/>
										<br />
										<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong><br /><%=rs("codseg")%></span>
										<%end if%>
										<%if barras = "SB" then%>
										<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong><br /><%=rs("codseg")%></span>
										<%end if%>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_map_ad_address")%><br /><%=rs("d_aclaraciones")%>&nbsp;(<%=rs("campo1")%>)</span>
									</td>
									<!--<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_telefono")%></span>
									</td>-->
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text_tel%>"><%=rs("d_nombre")%><br /><%=rs("d_telefono")%></span>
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
							
							<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>" colspan="8"> 
									<span style="<%=css_td_col_ref_title_text%>">Total 016: <%=total016%>&nbsp;/&nbsp;Total 017: <%=total017%></span>
								</td>
								   
							</tr>
							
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
 

 
 


 

