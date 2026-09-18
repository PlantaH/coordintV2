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
	set rs = conn.execute("select *,convert(varchar,getdate(),112) as fechaHoy,convert(varchar,FechaControl,112) as FechaImposicionInt,convert(varchar,FechaAsignado,112) as FechaAsignadoInt, '' as Sucursal  from Lista_Envios_Santander where usuarioID=" & usuarioID & " and EstadoID in (2,3) and convert(varchar,  FechaAsignado,112) =" & fecha )
else
	set rs = conn.execute("select *,convert(varchar,getdate(),112) as fechaHoy,convert(varchar,FechaControl,112) as FechaImposicionInt,convert(varchar,FechaAsignado,112) as FechaAsignadoInt, '' as Sucursal  from Lista_Envios_Santander where codseg='" & guiaID & "'" )

end if
if rs.eof then response.end


while not rs.eof
codbar = rs("codseg")%>

<table width="700px" align="center"  cellspacing="3" style="border: 1px solid black;  border-collapse: collapse;" >
	<tr >
		<td width="30%" align="center" >
			<table width="100%">
				<tr>
					<td>Al servicio de</td>
				</tr>
				<tr>
					<td align="center"><img src="<%=Application("URL_BASE")%>upload/santander.png" width="200px"></td>
				</tr>
			</table>
		</td>
		<td align="center"><strong>ORDEN DE TRABAJO</strong></td>
		<td width="30%" align="center">
			<table width="100%">
				<tr>
					<td align="center"><%=rs("codseg")%></td>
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
		<td width="100%" align="center">
			<table width="100%"   cellspacing="1" cellpadding="5" style="border: 1px solid black;  border-collapse: collapse;">
				<tr >
					<td align="center" colspan="2" >DATOS DEL SERVICIO</td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Solicitante</td>
					<td align="left"><%=rs("Solicitante")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Direccion Solicitante</td>
					<td align="left"><%=rs("direccionSolicitante")%></td>
				</tr> 
				<tr valign="top">
					<td align="left" width="30%">Otra Direccion Solicitante</td>
					<td align="left"><%=rs("Otro_Solicitante_Direcc_Solicitante")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Nivel_Urgencia</td>
					<td align="left"><%=rs("Nivel_Urgencia")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Direccion Retiro</td>
					<td align="left"><%=rs("DireccionRetiro")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Otra Direccion Retiro</td>
					<td align="left"><%=rs("Otra_Direccion_Retiro")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Fecha Retiro</td>
					<td align="left"><%=rs("Fecha_Retiro")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Horario Retiro</td>
					<td align="left"><%=rs("Horario_Retiro")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Direccion Intermedia</td>
					<td align="left"><%=rs("Direccion_Intermedia1")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Direccion Entrega</td>
					<td align="left"><%=rs("Direccion_Entrega")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Horario Entrega</td>
					<td align="left"><%=rs("Horario_Entrega")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Direccion Retorno</td>
					<td align="left"><%=rs("Direccion_Retorno")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Acuse Recepcion</td>
					<td align="left"><%=rs("Acuse_Recepcion")%></td>
				</tr>
				<tr valign="top">
					<td align="left" width="30%">Debe retornar con</td>
					<td align="left"><%=rs("Debe_retornar_con")%></td>
				</tr>
			</table>
		</td>
		 
	</tr>

</table>  
 
<%rs.movenext
wend

set rs = nothing%>

</div>
 