
<%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

ruta = request("ruta")
vRuta = split(ruta,"/")
 
Set Cmd = Server.CreateObject("ADODB.Command")
Cmd.Activeconnection = conn
Cmd.CommandText = "Solicitudes_Teco_Recepcion_Rapida"
Cmd.CommandType = 4
						
Cmd.parameters.refresh			
Cmd(1) = vRuta(1)
Cmd(2) = vRuta(0)
Cmd(3) = request("modo")
						
Cmd.execute,,adexecutenorecords	
 
set cmd = nothing
conn.close
set conn = nothing

response.redirect "recepcionrapidateco/" 
%>


