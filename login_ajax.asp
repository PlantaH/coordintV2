<%
Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

rw =  "error"
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

sSql = "select * from usuarios where email = '" & noErrorSQL(request("email")) & "' and password = '" &  noErrorSQL(request("password")) & "' and estado=1"
set rs = conn.execute(sSql)
 
if not rs.eof then
	
		session("log")=true
		
		session("UsuarioID") = rs("UsuarioID")	

		
		
		session("Cliente_Master") = False
		if rs("master") then session("Cliente_Master") = True
		
		session("Cliente_AsignadorExterno") = False
		if rs("AsignadorExterno") then session("Cliente_AsignadorExterno") = True
		
		session("Habilitado_Santander") = False
		if rs("Santander") then session("Habilitado_Santander") = True
		session("Habilitado_Recupero") = False
		if rs("Recupero") then session("Habilitado_Recupero") = True
		session("Habilitado_OperaClientePGA") = False
		if rs("operaCliente") then session("Habilitado_OperaClientePGA") = True
		
		session("Habilitado_OperaClienteEventual") = False
		if rs("operaEventuales") then session("Habilitado_OperaClienteEventual") = True
		
		session("EsOperador") = true
		
		session("SessionID") =  session.SessionID
		
		session("Cliente_Nombre") = rs("Nombre") & " <br> " &rs("apellido")
		session("Cliente_Empresa") = "SERVICIOINMEDIATO"'rs("Empresa")
		session("Cliente_Email") = rs("email")
		session("Cliente_RazonSocial") = "SERVICIOINMEDIATO"'rs("Empresa")
		
		session("Cliente_Codigo_Empresa") = rs("Empresa")
		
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
		
		if session("UsuarioID") = 1149  then
			conn.execute("insert into LogAccesoNaranja(usuarioid,request) values(" & session("UsuarioID") & ",'Acceso al sistema')")
		end if
		rw =  "ok"
		
		if session("Cliente_Codigo_Empresa")="TECO" then rw =  "okteco"
		
		if session("Cliente_Codigo_Empresa")="SANTANDER" then rw =  "oksanta"
		
		if session("Cliente_Codigo_Empresa")="NEWPGA" then rw =  "okpga"
	
		session("ML_Code") = ""
		
		'rw =  "error"
		'if   session("UsuarioID") = 1009 then rw =  "ok"
end if

Response.Write rw
%>