
<%
Modo =  1 
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""

conn.execute("update Solicitudes_Santander set Exportado=1, FechaExportado=GETDATE(), ExportarPor=" & session("usuarioID") & " where Exportado=0 and Historico=1") 

response.redirect "https://nhz.com.ar/si/bancaenvios/"

response.end


sSql = "select * from Lista_Envios_Santander where Exportado=0 and Historico=1"

set rs =conn.execute(sSql)
 
if modo = 1 then
	Response.ContentType = "application/vnd.ms-excel"
	Response.AddHeader "Content-Disposition", "attachment; filename=listadoBancaExportado.xls;"
end if 
%>
<table width="100%">
	<tr style="background-color:yellow">
		<td>PIEZA</td>
		<td>ESTADO</td>
		<td>ASIGNADO</td>
		<td>Solicitante</td>
		<td>direccionSolicitante</td>
		<td>Otro_Solicitante_Direcc_Solicitante</td>
		<td>Nivel_Urgencia</td>
		<td>DireccionRetiro</td>
		<td>Otra_Direccion_Retiro</td>
		<td>Fecha_Retiro</td>
		<td>Horario_Retiro</td>
		<td>Direccion_Intermedia1</td>
		<td>Direccion_Entrega</td>
		<td>Horario_Entrega</td>
		<td>Direccion_Retorno</td>
		<td>Acuse_Recepcion</td>
		<td>Debe_retornar_con</td>
	</tr>
<% 
while not RS.EOF
	 
	 
	estado = rs("estado")
	if rs("Historico") then estado = estado & " - Finalizado"
	 
	
	%>
	<tr>
		<td><%=RS("codSeg")%></td>
		<td><%=estado%></td>
		<td><%=rs("asignado")%></td>
		
		<td><%=rs("Solicitante")%></td>
		<td><%=rs("direccionSolicitante")%></td>
		<td><%=rs("Otro_Solicitante_Direcc_Solicitante")%></td>
		<td><%=rs("Nivel_Urgencia")%></td>
		<td><%=rs("DireccionRetiro")%></td>
		<td><%=rs("Otra_Direccion_Retiro")%></td>
		<td><%=rs("Fecha_Retiro")%></td>
		<td><%=rs("Horario_Retiro")%></td>
		<td><%=rs("Direccion_Intermedia1")%></td>
		<td><%=rs("Direccion_Entrega")%></td>
		
		<td><%=rs("Horario_Entrega")%></td>
		<td><%=rs("Direccion_Retorno")%></td>
		<td><%=rs("Acuse_Recepcion")%></td>
		<td><%=rs("Debe_retornar_con")%></td>
		 
	</tr>
	<%
 

	 
	rs.MoveNext
	 
wend
 set rs = nothing 
 
 conn.execute("update Solicitudes_Santander set Exportado=1, FechaExportado=GETDATE(), ExportarPor=" & session("usuarioID") & " where Exportado=0 and Historico=1") 

conn.close
set conn = nothing
 
%>
</table>
 