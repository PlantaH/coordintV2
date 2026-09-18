<%
response.ContentType = "charset=iso-8859-1"
response.buffer = true

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	 
	 
	 set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_ServicioPorDiaApiLog(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") order by  FechaControl  ") 	
	 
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
	<h2>Reporte Log API desde <%=request("fechaDesde")%> hasta  <%=request("fechaHasta")%> </h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						 
						<td class="td" width="20%">Guia</td>
						<td class="td" width="30%">Carga API</td>
						<td class="td" width="30%">Carga Inmediato</td>
						<td class="td" width="20%">Estado</td>
						<td class="td" width="20%">Log</td>						
						  
					</tr>
					
				 
					
					<%while not rs.eof
						enviado=""
						set rT = conn.execute("select  enviado  from LISTA_API_LOG_CONTROL where guia_numero='" & rs("guia_numero") & "' and enviado=''")
						if not rT.eof then 
							enviado="NO"
							%>            
							<tr>
								 
								<td class="td"><%=rs("guia_numero")%></td>
								<td class="td"><%=rs("fechaCargaApi")%></td>
								<td class="td"><%=rs("fechaCargaSI")%></td>
								<td class="td"><%=rs("estado")%></td>
								<td class="td"><%=enviado%></td>
														
								 
								 
							</tr>
						<%end if
						set rT = nothing
						rs.movenext
						response.flush()
					wend%>
				</table>
			</td>
			 
			 
		</tr>				
    </table>
	<br />
	<center><input type="button" id="imprimir" value="IMPRIMIR" onclick="imprimir()" /></center>
  </body>
</html>

<%end if

conn.close
set conn = nothing%>

<script>
function imprimir(){
	document.getElementById('imprimir').style.display = 'none';
	window.print()
	document.getElementById('imprimir').style.display = 'block';
}
</script>
 