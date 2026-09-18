 
		<!-- #include file="API/post.asp" -->
		 

<%
'response.write "proximamente..."
'response.end

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


ID = request("ID")
pN = request("pN") 

backURL = Application("Dominio")  & "enviosnaranja/100/"


set rs = conn.execute("select estadoid from Solicitudes where id=" & ID)

if not rs.eof then
	if rs("estadoID") = 2 then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Modi"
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
		
		 
		set rE = conn.execute("select codSeg_Empresar ,STUFF(CONVERT(VARCHAR(50),FechaRetiro, 127) ,20,4,'') as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
		if not rE.eof then
			apiRes = Servicio_Retiro(rE("codSeg_Empresar"),rE("FechaAPI"))
			apiRes = apiRes & "-RE"
		end if
		set rE = nothing
	end if
end if
set rs = nothing
conn.close
set conn = nothing
		
response.redirect backURL & "?" & apiRes
%>