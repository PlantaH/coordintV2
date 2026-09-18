<%
 
Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

rw =  "error"
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

sSql = "select * from usuarios where movID = '" & noErrorSQL(request("movID")) & "' and estado=1"
set rs = conn.execute(sSql)

if not rs.eof then
 
		session("log")=true
		
		session("UsuarioID") = rs("UsuarioID")		
		session("Cliente_Master") = False
		if rs("master") then session("Cliente_Master") = True
		
		session("EsOperador") = true
		
		session("SessionID") =  session.SessionID
		
		session("Cliente_Nombre") = rs("Nombre") & " <br> " &rs("apellido")
		session("Cliente_Empresa") = "SERVICIOINMEDIATO"'rs("Empresa")
		session("Cliente_Email") = rs("email")
		session("Cliente_RazonSocial") = "SERVICIOINMEDIATO"'rs("Empresa")
		
		 
		if request("urs_lon")<>"" and request("urs_lat")<>"" then
			Set Cmd = Server.CreateObject("ADODB.Command")
			Cmd.Activeconnection = conn
			Cmd.CommandText = "PosicionUsuario_Ingreso"
			Cmd.CommandType = 4
								
			Cmd.parameters.refresh
					
			Cmd(1) = session("UsuarioID")
			Cmd(2) = request("urs_lat") 
			Cmd(3) = request("urs_lon") 
			Cmd(4) = 1
		 
			Cmd.execute,,adexecutenorecords			
		end if
		
		rw =  "ok"
	
		session("ML_Code") = ""
		
		
		Response.redirect  "https://nhz.com.ar/si/principal/NARANJA/"
		response.end
end if
response.write "error"

%>