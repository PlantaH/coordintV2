
<!DOCTYPE html>
<html lang="es">

    <head>
        
		<%''Común al sitema%>
        <!-- #include file="includes/head.asp" -->
		 
		<!-- #include file="API/post.asp" -->
		 
         
        
    </head>

    <body class="hold-transition sidebar-mini">
	<table width="100%" border="1">	
	<%
	Response.Buffer=true
	
	guias = "47313083"
	set rs = conn.execute("select  id ,codseg_Empresar, '' as tiene  from Solicitudes where guia_numero in(" & guias & ") and ( id>=82170  ) order by id")
	while not rs.eof
	
		 
		apiRes = ""
		if rs("tiene")="" then			
			set rEnv = conn.execute("select codSeg_Empresar,isnull(EntregaRecepcion,'') + ' ' + isnull(EntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))  as FechaControlAPI from Solicitudes where ID="  & rs("ID"))
			if not rEnv.eof then
				apiRes = Servicio_Alta(rEnv("codSeg_Empresar"),rEnv("FechaControlAPI"))
				apiRes = apiRes & "-OK"
			end if
		else
			apiRes = "ya tiene"
		end if 
		set rEnv = nothing%>	
		<tr>
			<td><%=rs("codseg_Empresar")%></td>
			<td><%=apiRes%></td>
		</tr>
		<%
		response.flush
		 
		rs.movenext
	wend
	set rs = nothing%>	
	
	</table>
		
    </body>

</html>
