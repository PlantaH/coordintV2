<%
if  session("UsuarioID")>0 then
	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = Application("String")
	conn.open
	modo = 15'request("modo")
	conn.execute("exec PosicionUsuario_Ingreso " & session("UsuarioID") & ",'" & request("lat") & "','" & request("lon") & "'," & modo)
 
	conn.close
	set conn = nothing
end if
%>