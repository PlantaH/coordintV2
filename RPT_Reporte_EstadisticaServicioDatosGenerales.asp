<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	 
	sSql = ""
	sSql = sSql & "SELECT "
	sSql = sSql & "codseg_empresar as D_DLV "
	sSql = sSql & ",guia as PIEZA "
	sSql = sSql & ",tipoEnvio,subtipoEnvio "
	sSql = sSql & ",estado as ESTADO "
	sSql = sSql & ",fechaCarga as FECHA_INICIO "
	sSql = sSql & ",fechaEntrega as FECHA_FINAL "
	sSql = sSql & ",fechahistorico as FECHA_RENDICION "
	sSql = sSql & ",diferencia as DIAS "
	sSql = sSql & ",asignado as REPARTIDOR "
	sSql = sSql & ",d_nombre as NOMBRE_CLIENTE "
	sSql = sSql & ",d_map_ad_address as DOMICILIO "
	sSql = sSql & ",'' as LOCALIDAD "
	sSql = sSql & ",dbo.f_API_getDireccion(s.linea,'calle') as dir_calle, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'numero') as dir_numero, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'piso') as dir_piso, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'codigpostal') as dir_codigpostal, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'ciudad') as dir_ciudad, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'provincia') as dir_provincia, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'pais') as dir_pais, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'comentarios') as dir_comentarios, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'barrio') as dir_barrio, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'entrecalles') as dir_entrecalles " 
	sSql = sSql & "FROM  Lista_Envios_Historica s "
	sSql = sSql & "where fechaCargaInt>=" & fechaDesde & " and fechaCargaInt<=" & fechaHasta
  
	 set rs = conn.execute(sSql) 	
	  
end if


if clienteID<>"" then%>

<!DOCTYPE html>
<html>
  <head>
    <style>
    body {
        height: 842px;
         
        /* to centre page on screen*/
        margin-left: 0;
        margin-right: 0;
    }
    
	.td 	{
		border-left:1px solid black;
		border-top:1px solid black;
	}
	.table{
		border-right:1px solid black;
		border-bottom:1px solid black;
	}
	</style>
  </head>
  <body>
	<h2>Reporte desde <%=request("fechaDesde")%> hasta  <%=request("fechaHasta")%> </h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						 
						<td class="td">D_DLV</td>
						<td class="td">PIEZA</td>						
						<td class="td">tipoEnvio</td>
						<td class="td">subtipoEnvio</td>
						<td class="td">ESTADO</td>
						<td class="td">FECHA_INICIO</td>
						<td class="td">FECHA_FINAL</td>						
						<td class="td">FECHA_RENDICION</td>
						<td class="td">DIAS</td>
						<td class="td">REPARTIDOR</td>
						<td class="td">NOMBRE_CLIENTE</td>
						<td class="td">DOMICILIO</td>						
						<td class="td">dir_calle</td>
						<td class="td">dir_numero</td>
						<td class="td">dir_piso</td>
						<td class="td">dir_codigpostal</td>
						<td class="td">dir_ciudad</td>						
						<td class="td">dir_provincia</td>
						<td class="td">dir_pais</td>						
						<td class="td">dir_comentarios</td>
						<td class="td">dir_barrio</td>
						<td class="td">dir_entrecalles</td>						
						 
					</tr>
					
					<%while not rs.eof%>            
						<tr>
							 
							<td class="td"><%=rs("D_DLV")%></td>
							<td class="td"><%=rs("PIEZA")%></td>
							<td class="td"><%=rs("tipoEnvio")%></td>
							<td class="td"><%=rs("subtipoEnvio")%></td>
							<td class="td"><%=rs("ESTADO")%></td>
							<td class="td"><%=rs("FECHA_INICIO")%></td>
							<td class="td"><%=rs("FECHA_FINAL")%></td>
							<td class="td"><%=rs("FECHA_RENDICION")%></td>
							<td class="td"><%=rs("DIAS")%></td>
							<td class="td"><%=rs("REPARTIDOR")%></td>
							<td class="td"><%=rs("NOMBRE_CLIENTE")%></td>
							<td class="td"><%=rs("DOMICILIO")%></td>
							<td class="td"><%=rs("dir_calle")%></td>
							<td class="td"><%=rs("dir_numero")%></td>
							<td class="td"><%=rs("dir_piso")%></td>
							<td class="td"><%=rs("dir_codigpostal")%></td>
							<td class="td"><%=rs("dir_ciudad")%></td>
							<td class="td"><%=rs("dir_provincia")%></td>
							<td class="td"><%=rs("dir_pais")%></td>
							<td class="td"><%=rs("dir_comentarios")%></td>
							<td class="td"><%=rs("dir_barrio")%></td>
							<td class="td"><%=rs("dir_entrecalles")%></td>
							 
							 
						</tr>
						<%rs.movenext
					wend%>
				</table>
			</td>
			 
			 
		</tr>				
    </table>
	<br />
	 
  </body>
</html>

<%end if

conn.close
set conn = nothing%>

 