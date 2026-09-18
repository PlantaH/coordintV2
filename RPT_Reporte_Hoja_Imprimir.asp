<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%
usuarioID = request("usuarioID")
fecha = replace(request("fechaDesde"),"-","")

set rs = conn.execute("select * from RPT_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")
if rs.eof then response.end


set rC = conn.execute("select count(*) as vCantidadPiezas from RPT_Ruta_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha )
CantidadPiezas = rC("vCantidadPiezas")
%>
  
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.8.1/html2pdf.bundle.min.js" integrity="sha512-vDKWohFHe2vkVWXHp3tKvIxxXg0pJxeid5eo+UjdjME3DBFBn2F8yWOE0XmiFcFbXxrEOR1JriWEno5Ckpn15A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<!-- FontAwesome 4.7.0 -->
<link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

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
                        <h2 style="<%=css_h2%>">HOJA DE RUTA <span style="<%=css_h2_span%>">Nro:<%=rs("FechaFiltro")%>/<%=rs("usuarioID")%></span></h2>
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
							total016 = 0
							total017 = 0
							while not rs.eof
								if rs("campo1")="016" then total016 = total016 + 1 
								if rs("campo1")="017" then total017 = total017 + 1%>
								<tr style="">
									<td style="<%=css_td_col_ref%> text-align:center;"> 
										<!--<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong><br /><%=rs("codseg")%></span>-->
										<img alt='Barcode Generator TEC-IT' src='https://barcode.tec-it.com/barcode.ashx?data=<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>&code=Code128&translate-esc=on' height="50px"  />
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
<%set rs = nothing%>

<div style='padding-top:8px; text-align:center; font-size:15px; font-family: Source Sans Pro, Arial, sans-serif;'>
  <!-- back-linking to www.tec-it.com is required -->
  <a href='https://www.tec-it.com' title='Barcode Software by TEC-IT' target='_blank'>
    TEC-IT Barcode Generator<br/>
    <!-- logos are optional -->
    <img alt='TEC-IT Barcode Software' border='0'
         src='http://www.tec-it.com/pics/banner/web/TEC-IT_Logo_75x75.gif'>
  </a>
</div>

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