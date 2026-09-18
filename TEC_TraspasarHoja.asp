<!-- #include file="includes/conn.asp" -->
<!-- #include file="includes/css_inline_excel.asp" -->

<%
usuarioID = request("usuarioID")
fecha = request("fecha")

if request("UsuarioAsignado") <> "" then
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Teco_Traspaso"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh			
	Cmd(1) = usuarioID
	Cmd(2) = fecha
	Cmd(3) = request("UsuarioAsignado")
							
	Cmd.execute,,adexecutenorecords	
	
	response.redirect Application("Dominio") & "imprimirhojateco/" & request("UsuarioAsignado") & "/" &  fecha & "/" 
	
end if

set rs = conn.execute("select * from Lista_Envios_Ruta_Teco_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha & " order by d_nombre")
 

set rC = conn.execute("select count(*) as vCantidadPiezas from Lista_Envios_Ruta_Teco_Detalle where usuarioID=" & usuarioID & " and FechaFiltro=" & fecha )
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
			<form name="frm" method="post">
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
					
					 <td style="<%=cssbs_col__3%>">
                        <div style="<%=cssbs_text__right%>">
                            <div style="<%=css_div_iddoc%>">
                                <div style="<%=css_div_iddoc_text%>">Traspasar a 
								<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="">Seleccione Mensajero</option>
									<%set pa=conn.execute("select * from usuarios where estado=1 and master=0 order  by apellido,nombre ")
									while not pa.eof%>
										<option  style="font-size:18px" value="<%=pa("usuarioID")%>"><%=pa("apellido")%>&nbsp;<%=pa("Nombre")%></option>
									<%pa.movenext
									wend%>
								</select></div>
                                <br>
								<div style="<%=css_div_iddoc_text%>"> <button type="submit" style="background-color:blue; color:white">Traspasar</button></div>
                            </div>
                        </div>
                    </td>
                </tr>
            </table> 
			</form>
		</td>
	</tr>
	  
	 <tr>
		<td>
			<table style="<%=css_table_color%>">
				<tr>
					<td>
						<table style="<%=css_table%>">
							<tr style="background-color:#f2f2f2">
								<td style="<%=css_td_col_ref_title%>"  width="5%"> 
									<span style="<%=css_td_col_ref_title_text%>">Orden/Pieza</span>
								</td>
								<td style="<%=css_td_col_ref_title%>"  width="20%"> 
									<span style="<%=css_td_col_ref_title_text%>">Direccion</span>
								</td>
								
								<td style="<%=css_td_col_ref_title%>"  width="5%"> 
									<span style="<%=css_td_col_ref_title_text%>">Telefono</span>
								</td>
								<td style="<%=css_td_col_ref_title%>"  width="10%"> 
									<span style="<%=css_td_col_ref_title_text%>">Solicitante</span>
								</td>
							 
								
							</tr>
							<%
							 
							while not rs.eof%>
								<tr style="">
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><strong><%=rs("guia")%></strong><br /><%=rs("codseg")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_map_ad_address")%><br /><%=rs("d_aclaraciones")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text_tel%>"><%=rs("d_telefono")%></span>
									</td>
									<td style="<%=css_td_col_ref%> text-align:left;"> 
										<span style="<%=css_td_col_ref_text%>"><%=rs("d_nombre")%></span>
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
 