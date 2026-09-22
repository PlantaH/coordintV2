<%@ Language="VBScript" %>
<%


Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

dim DBname
DBname = "CoordInt"  
dim DBuser
DBuser = "CoordInt"
dim DBpass
DBpass = "CoordInt$1905?"        
	
 
	
Response.ContentType = "application/json"
Response.CharSet = "UTF-8"

' Deshabilitar cache de respuesta
Response.Expires = -1
Response.AddHeader "Pragma", "no-cache"
Response.AddHeader "Cache-Control", "no-cache, must-revalidate"

' Cadena de conexión (Ajustar los datos según tu servidor SQL Server / Access)
Dim connStr
connStr = "Provider=SQLOLEDB; Data Source=WIN-IFK26VFLCQ9; Initial Catalog=" & DBname & "; User ID=" & DBuser & "; Password=" & DBpass 

Dim userid 
userid = Trim(Request("id")) 

' Validar que los campos no vengan vacíos
If userid = ""  Then
    response.write "Error0"
	Response.End
End If

Dim conn, cmd, rs
Set conn = Server.CreateObject("ADODB.Connection")
Set cmd = Server.CreateObject("ADODB.Command")

'On Error Resume Next
conn.Open connStr

If Err.Number <> 0 Then
    response.write "Error1"
    Response.End
End If


sSql = "select * from usuarios where usuarioid =  " & noErrorSQL(userid) &" and estado=1"
set rs = conn.execute(sSql)

If Err.Number <> 0 Then
    response.write "Error2" 
    Response.End
End If

If Not rs.EOF Then
    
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
	
	 
	 
     
Else
	response.write "Error3"
    response.end
End If
response.write ok & "::"
' Cerrar objetos de BD
rs.Close
Set rs = Nothing
Set cmd = Nothing
conn.Close
Set conn = Nothing

if rw = "ok" then response.redirect "guias.asp"
%>