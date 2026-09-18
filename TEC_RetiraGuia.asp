 

<%

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


ID = request("ID")
pN = request("pN") 

backURL = Application("Dominio")  & "enviosteco/100/"


set rs = conn.execute("select estadoid from Solicitudes_Teco where id=" & ID)

if not rs.eof then
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Teco_Modi"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh				
	Cmd(1) = ID
	Cmd(2) = rs("estadoID")
	Cmd(3) = ""
	Cmd(4) = 3
	Cmd(5) = ""
	Cmd(6) = ""
	Cmd(7) = ""
	Cmd(8) = ""
	Cmd.execute,,adexecutenorecords	
end if
set rs = nothing
conn.close
set conn = nothing
		
response.redirect backURL
%>