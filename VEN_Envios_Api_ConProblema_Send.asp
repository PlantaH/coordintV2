
<!-- #include file="API/post.asp" -->
 
<%
ID = request("id")

if ID<>"" then 
	if isNumeric(ID) then
		
		Set conn = Server.CreateObject("ADODB.Connection")
		conn.ConnectionString = Application("String")
		conn.open
		
		
		set rE = conn.execute("select codseg as codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,STUFF(CONVERT(VARCHAR(50),getdate(), 127) ,20,4,'') as FechaAPI,NoEntregaMotivo   from Solicitudes_api where ID=" & ID)
		if not rE.eof then
			apiRes = Servicio_NO_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"),1) 
			
			if apiRes = "OK" then conn.execute("delete from Solicitudes_Api where ID=" & ID)
			apiRes = apiRes & "-NO"
		end if
		set rE = nothing

		
		conn.close
		
		set conn = nothing
	end if	 
end if

response.redirect "enviosapi/1/?" & apiRes		 
	 
%>