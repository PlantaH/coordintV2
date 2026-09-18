 
<!DOCTYPE html>
<html lang="es">

    <head>
        
		<%''Común al sitema%>
        <!-- #include file="includes/head.asp" -->

        <%''Inicia personalizado CSS de la página%>
        <!-- DATA TABLES -->
        <link href="plugins/datatables/dataTables.bootstrap.css" rel="stylesheet" type="text/css" />
		<%''Fin personalizado CSS de la página%>
		
		  <!-- fullCalendar 2.2.5-->
		<link href="plugins/fullcalendar/fullcalendar.min.css" rel="stylesheet" type="text/css" />
		<link href="plugins/fullcalendar/fullcalendar.print.css" rel="stylesheet" type="text/css" media='print' />
  
		<!-- Ionicons -->
		<link href="plugins/Ionicons/css/ionicons.min.css"  rel="stylesheet" >
        
		<%''Files (CSS y js IE<9) que personalizan el sitema%>
        <!-- #include file="includes/head_template_custome.asp" -->
        
    </head>
	 
		<!-- #include file="API/post.asp" -->
		 
	
    <%
	apiRes = ""
	
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Recepcion_Rapida"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh			
	Cmd(1) = request("cambiarEstadoID")
	Cmd(2) = request("sol_Paquete")
	Cmd(3) = request("modo")
							
	Cmd.execute,,adexecutenorecords	
	
	
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Recepcion_CambioEstado"
	Cmd.CommandType = 4							
	Cmd.parameters.refresh			
	Cmd(1) = request("cambiarEstadoID")
	Cmd(2) = request("sol_Paquete")
	Cmd.execute,,adexecutenorecords	
	
	if request("modo") = "0" then
	
		if request("cambiarEstadoID") = 4 then 'entregado
			set rE = conn.execute("select codSeg_Empresar,isnull(EntregaRecepcion,'') + ' ' + isnull(EntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI from Solicitudes where codSeg='" & request("sol_Paquete") & "' and codSeg_Empresar<>''")
			if not rE.eof then
				apiRes = Servicio_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"))
				apiRes = apiRes & "-OK"
			end if
			set rE = nothing
		end if
		if request("cambiarEstadoID") = 5 then 'no entregado
			set rE = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI,NoEntregaMotivo from Solicitudes where codSeg='" & request("sol_Paquete") & "' and codSeg_Empresar<>''")
			if not rE.eof then
				apiRes = Servicio_NO_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"),rE("NoEntregaMotivo")) 
				apiRes = apiRes & "-NO"
			end if
			set rE = nothing
		end if
	end if
	
	response.redirect "recepcionrapida/?"&apiRes
	%>

</html>
