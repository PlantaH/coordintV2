<%
'response.write request("movID") & "-" & request("lon") & "-" & request("lat")

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

Set Cmd = Server.CreateObject("ADODB.Command")
Cmd.Activeconnection = conn
Cmd.CommandText = "Tracking_Movil_Alta"
Cmd.CommandType = 4
					
Cmd.parameters.refresh
		
Cmd(1) = request("movID")
Cmd(2) = request("lon")
Cmd(3) = request("lat")  
							
Cmd.execute,,adexecutenorecords	

conn.close
set conn = nothing

response.write "ok"
%>