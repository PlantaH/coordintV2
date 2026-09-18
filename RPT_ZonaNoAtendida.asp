<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%

set rs = conn.execute("select guia_numero,campo21 from Solicitudes s inner join usuarios us on s.UsuarioID=us.UsuarioID where convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112) and  us.estado=1 and us.master=0 and  us.apellido='ZONA' order by guia_numero")
 
 
%>
  
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.8.1/html2pdf.bundle.min.js" integrity="sha512-vDKWohFHe2vkVWXHp3tKvIxxXg0pJxeid5eo+UjdjME3DBFBn2F8yWOE0XmiFcFbXxrEOR1JriWEno5Ckpn15A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<!-- FontAwesome 4.7.0 -->
<link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />

<link href="https://fonts.googleapis.com/css2?family=Libre+Barcode+128&display=swap" rel="stylesheet">

<body >	 	
 
<style>
.libre-barcode-128-regular {
  font-family: "Libre Barcode 128", system-ui;
  font-weight: 400;
  font-style: normal;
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
                        <h2 style="<%=css_h2%>">NX - ZONA NO ATENDIDA <span style="<%=css_h2_span%>"></span></h2>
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
								<td style="<%=css_td_col_ref_title%>"  width="50%"> 
									<span style="<%=css_td_col_ref_title_text%>">Guia</span>
								</td>
								<td style="<%=css_td_col_ref_title%>"  width="50%"> 
									<span style="<%=css_td_col_ref_title_text%>">Sucursal</span>
								</td>
								
								 
								  
								
							</tr>
							<%
							 
							while not rs.eof
								sucursal = rs("campo21")
								if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4) %>
								<tr style="">
								 
									 
									 <td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text_tel%>"><%=rs("guia_numero")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text_tel%>"><%=sucursal%></span>
									</td>
									
									 
								</tr>
								<%rs.movenext
								 
							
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
  