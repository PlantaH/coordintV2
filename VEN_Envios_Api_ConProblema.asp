
<%
ID = request("id")

if ID<>"" then 
	if isNumeric(ID) then
		Set conn = Server.CreateObject("ADODB.Connection")
		conn.ConnectionString = Application("String")
		conn.open

		conn.execute("update Solicitudes_Api set ConProblema=1^ConProblema where ID=" & ID)
		
		conn.close
		
		set conn = nothing
	end if	 
end if

response.redirect "enviosapi/0/00/"		 
	 
%>