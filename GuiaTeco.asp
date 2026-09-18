<!-- #include file="includes/conn.asp" -->

<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.8.1/html2pdf.bundle.min.js" integrity="sha512-vDKWohFHe2vkVWXHp3tKvIxxXg0pJxeid5eo+UjdjME3DBFBn2F8yWOE0XmiFcFbXxrEOR1JriWEno5Ckpn15A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<!-- FontAwesome 4.7.0 -->
<link href="bootstrap/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />
	 	

<style>
H1.SaltoDePagina
 {
     PAGE-BREAK-AFTER: always
 }

td{
	font-size:10px;
	font-family: verdana;
	font-weight: bolder;
}
 
</style>
<div id="divExport" >
<%
usuarioID = request("usuarioID")
fecha = request("fecha")
guiaID = request("guiaID")

if guiaID = "0" then
	set rs = conn.execute("select *,convert(varchar,getdate(),112) as fechaHoy,convert(varchar,FechaControl,112) as FechaImposicionInt,convert(varchar,FechaAsignado,112) as FechaAsignadoInt, '' as Sucursal  from Solicitudes_Teco where usuarioID=" & usuarioID & " and EstadoID in (2,3) and convert(varchar,  FechaAsignado,112) =" & fecha )
else
	set rs = conn.execute("select *,convert(varchar,getdate(),112) as fechaHoy,convert(varchar,FechaControl,112) as FechaImposicionInt,convert(varchar,FechaAsignado,112) as FechaAsignadoInt, '' as Sucursal  from Solicitudes_Teco where codseg='" & guiaID & "'" )

end if
if rs.eof then response.end


while not rs.eof
codbar = rs("clave_primaria")%>

<table width="700px" align="center"  cellspacing="3" style="border: 1px solid black;  border-collapse: collapse;" >
	<tr >
		<td width="30%" align="center" >
			<table width="100%">
				<tr>
					<td>Al servicio de</td>
				</tr>
				<tr>
					<td align="center"><img src="<%=Application("URL_BASE")%>upload/guiateco.png" width="200px"></td>
				</tr>
			</table>
		</td>
		<td align="center"><strong>ORDEN DE TRABAJO</strong></td>
		<td width="30%" align="center">
			<table width="100%">
				<tr>
					<td align="center"><%=rs("clave_primaria")%></td>
				</tr>
				<tr>
					<td align="center">FECHA: <%=armarfecha(rs("FechaImposicionInt"))%> </td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<table width="700px" align="center"  >
	<tr >
		<td width="50%" align="center">
			<table width="100%" height="250px"  cellspacing="1" cellpadding="5" style="border: 1px solid black;  border-collapse: collapse;">
				<tr >
					<td align="center" colspan="2" >DATOS DEL REMITENTE</td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">EMPRESA</td>
					<td align="left">TELECOM</td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">CALLE</td>
					<td align="left">GENERAL HORNOS 690</td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">LOCALIDAD</td>
					<td align="left">CAPITAL FEDERAL</td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">PROVINCIA</td>
					<td align="left">CAPITAL FEDERAL</td>
				</tr>
				<tr valign="top">
					<td align="center" colspan="2"  style="font-size:12px;">DETALLE DE LA ENTREGA</td>
				</tr>
				<tr valign="top">
					<td align="center" colspan="2" >
						<table width="100%"   >
							<tr >
								<td align="left"><%=rs("tipo_trabajo")%> </td>
							</tr>
							<tr >
								<td align="left">Actividad: <%=rs("actividad")%> </td>
							</tr>
							<tr >
								<td align="left">Serie: <%=rs("serie_retirar")%> </td>
							</tr>
							<tr >
								<td align="left">Turno: <%=rs("unidad_operativa")%> </td>
							</tr>
						</table>
					</td>
				</tr> 
			</table>
		</td>
		<td align="center">&nbsp;</td>
		<td width="50%" align="center" valign="top">
			<table width="100%" height="250px"  cellspacing="1" cellpadding="5" style="border: 1px solid black;  border-collapse: collapse;">
				<tr >
					<td align="center" colspan="2">DATOS DEL CLIENTE</td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Nro CLIENTE</td>
					<td align="left" valing="top"><%=rs("id_cli")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">APELLIDO Y NOMBRE</td>
					<td align="left" valing="top"><%=rs("cliente")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">DIRECCI&Oacute;N</td>
					<td align="left"><%=rs("direccion")%><br><%=rs("localidad")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">C&Oacute;DIGO POSTAL</td>
					<td align="left"><%=rs("cod_postal")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">LOCALIDAD</td>
					<td align="left"><%=rs("localidad")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">TEL&Eacute;FONO</td>
					<td align="left"><%=rs("telefono1")%> / <%=rs("telefono2")%></td>
				</tr>
				 
			</table>
		</td>
	</tr>

</table>
<table width="700px" align="center" >
	<tr>
		<td colspan="3"   style="font-size:12px;"><center>INFORMACION ADICIONAL</center></td>
	</tr>
	<tr >
		<td width="50%" align="center" valign="top">
			<table width="100%" height="200px" cellspacing="1" cellpadding="5" style="border: 1px solid black;  border-collapse: collapse;">
				<tr  >
					<td align="left" valign="top" colspan="2"><center> <img id="codigo"/></center></td>
				</tr>
				<tr  >
					<td align="left" width="30%">Fecha Pactada:</td>
					<td align="left"><%=rs("Fecha_Est_Ejecu")%></td>
				</tr>
				<tr  >
					<td align="left" width="30%">X:</td>
					<td align="left"><%=rs("x")%></td>
				</tr>
				<tr  >
					<td align="left" width="30%">Y:</td>
					<td align="left"><%=rs("y")%></td>
				</tr>				
			</table>
		</td>
		<td align="center">&nbsp;</td>
		<td width="50%" align="center" valign="top">
			<table width="100%" height="200px" cellspacing="1" cellpadding="12" style="border: 1px solid black;  border-collapse: collapse;">
				<tr >
					<td align="center" colspan="2" >OBSERVACIONES</td>
				</tr>
				<tr  >
					<td align="left" width="30%">Cantidad:</td>
					<td align="left"><%=rs("cantidad")%></td>
				</tr>
				<tr >
					<td align="left" width="30%">Devoluci&oacute;n Serie:</td>
					<td align="left"><%=rs("serie_retirar")%></td>
				</tr>
				 
				<tr >
					<td align="left" width="30%">Comentarios:</td>
					<td align="left"><%=rs("Comentarios")%></td>
				</tr>				
			</table>
		</td>
	</tr>

</table>
<table width="700px" align="center" >
	<tr >
		<td width="50%" align="center">
			<span style="font-size:12px;">* * * * CORREO * * * *</span>
			<table width="100%" height="200px" cellspacing="1" cellpadding="5" style="border: 1px solid black;  border-collapse: collapse;">
				<tr >
					<td align="center" colspan="2" >Motivos de no entrega</td>
				</tr>
				<tr >
					<td align="left" width="50%"><input type="checkbox">NO RESPONDE LLAMADO</td>
					<td align="left"><input type="checkbox">NO EXISTE ALTURA</td>
				</tr>
				<tr >
					<td align="left" width="50%"><input type="checkbox">RECHAZADO</td>
					<td align="left"><input type="checkbox">NO EXISTE CALLE</td>
				</tr>
				<tr >
					<td align="left" width="50%"><input type="checkbox">TIT. DESCONOCIDO</td>
					<td align="left"><input type="checkbox">FALTAN DATOS</td>
				</tr>
				<tr >
					<td align="left" width="50%"><input type="checkbox">SE MUDO</td>
					<td align="left"><input type="checkbox">NO VISITADO</td>
				</tr>
				<tr >
					<td align="left" width="50%"><input type="checkbox">FACTORES CLIMATICOS</td>
					<td align="left"><input type="checkbox">DE VIAJE</td>
				</tr>
				 
				 
			</table>			
		</td>
		<td align="center">&nbsp;</td>
		<td width="50%" align="center" valign="top">
			<span style="font-size:12px;">* * * * CLIENTE * * * *</span>
			<table width="100%" height="200px" cellspacing="1" cellpadding="12" style="border: 1px solid black;  border-collapse: collapse;">
				<tr >
					<td align="center" colspan="2" >Certifico haber RECIBIDO los items enunciados precedentemente</td>
				</tr>
				<tr  >
					<td align="left" width="30%">FIRMA</td>
					<td align="left"></td>
				</tr>
				<tr >
					<td align="left" width="30%">ACL/VINC</td>
					<td align="left"></td>
				</tr>
				<tr >
					<td align="left" width="30%">DNI</td>
					<td align="left"></td>
				</tr>
				<tr >
					<td align="left" width="30%">FECHA Y HORA</td>
					<td align="left"></td>
				</tr>				
			</table>			
		</td>
	</tr>
</table> 
<table width="700px" align="center" >
	<tr >
		<td width="10%" align="center">
			* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *	* * * * * * * * * * * * * * * * * * * * * * * * * * * * * 		
		</td>		 
	</tr>
</table> 
<table width="700px" align="center" >
	<tr >
		<td width="50%" align="center">			
			<table width="100%"  cellspacing="1" cellpadding="5" style="border: 1px solid black;  border-collapse: collapse;" >
				<tr >
					<td align="center" colspan="2" ><strong>AVISO DE VISITA</strong></td>
				</tr>
				<tr >
					<td align="left" colspan="2" >Estimado cliente: <%=rs("cliente")%><br><br><br>
						En el d&iacute;a de la fecha concurrimos a su domicilio para la entrega encomendada, pero desafortunadamente no hemos logrado encontrarlo.<br><br>
						Le solicitamos se comunique con Cablevisi&oactute;n para agendar una nueva fecha y hora de visita
						<br><br><br>
						<table width="100%">
							<tr >
								<td align="center" width="50%"><strong>Tel&eacute;fono: 0800-122-0002</strong></td>
								<td align="center"><strong>Nro. de seguimiento: <%=rs("identificador")%></strong></td>
							</tr>
						</table>
						
						<br><br><br>
						<table width="100%" style="border: 1px solid black;  border-collapse: collapse;">
							<tr >
								<td align="center" width="33%"><strong>Fecha de visita</strong></td>
								<td align="center" width="33%"><strong>Hora de visita</strong></td>
								<td align="center" width="34%"><strong>Legajo</strong></td>
								
							</tr>
							<tr >
								<td align="center" width="33%"><strong>&nbsp;&nbsp;&nbsp;/&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/</strong></td>
								<td align="center" width="33%"><strong>&nbsp;&nbsp;&nbsp;:</strong></td>
								<td align="center" width="34%"><strong></strong></td>
								
							</tr>
							<tr >
								<td align="center" width="33%"></td>
								<td align="center" width="33%"></td>
								<td align="center" width="33%"></td>								
							</tr>
						</table>
					</td>
				</tr>
				
			</table> 
		</td>		
	</tr>
</table>
<H1 class="SaltoDePagina"> </H1>
<%rs.movenext
wend

set rs = nothing%>

</div>

<script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.0/dist/JsBarcode.all.min.js"></script>
<script>

JsBarcode("#codigo")
	.options({		 
		height: 40, // La altura del código
		displayValue: true, // ¿Mostrar el valor (como texto) del código de barras?
		text: "<%=codbar%>", // Texto (no código) que acompaña al barcode		 
	})
	.init();
	
function goPDF(){
 
    var pdf_content = document.getElementById("divExport");
	var options = {
      margin:       0,
      filename:     'guias.pdf',
      image:        { type: 'jpeg', quality: 0.98 },
      html2canvas:  { scale: 0 },
      jsPDF:        { unit: 'in', format: 'a4', orientation: 'p' }
    };
  
	html2pdf(pdf_content, options);
}
 // goPDF()
  window.print()
 
</script>