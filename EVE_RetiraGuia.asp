 
<%
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


ID = request("ID")
pN = request("pN") 




set rs = conn.execute("select estadoid from Solicitudes_eventuales where id=" & ID)

if not rs.eof then
 
	if rs("estadoid") = 2 then
		backURL = Application("Dominio")  & "envioseventuales/100/"
		
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Eventuales_CambioEstado"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = session("UsuarioID")
		Cmd(2) = ID
		Cmd(3) = 12						
		Cmd.execute,,adexecutenorecords
	end if
	
	if rs("estadoid") = 12 then
		backURL = Application("Dominio")  & "envioseventuales/100/"
		
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Eventuales_CambioEstado"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = session("UsuarioID")
		Cmd(2) = ID
		Cmd(3) = 3						
		Cmd.execute,,adexecutenorecords
	end if
	
	if rs("estadoid") = 4 or rs("estadoid") = 5 then
		backURL = Application("Dominio")  & "envioseventuales/300/"
		
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Eventuales_CambioEstado"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = session("UsuarioID")
		Cmd(2) = ID
		Cmd(3) = 9						
		Cmd.execute,,adexecutenorecords
	end if	
		
end if
set rs = nothing
conn.close
set conn = nothing
		
		 
response.redirect backURL & "?" & apiRes
%>