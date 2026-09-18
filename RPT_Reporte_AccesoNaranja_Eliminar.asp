<%
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open
 

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

 
  
		
	conn.execute("truncate table LogAccesoNaranja") 	
	
		

end if

 
conn.close
set conn = nothing

response.write "Registros eliminados"%>

 