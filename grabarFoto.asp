<%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
conn.open
 
 
' Configuración de la respuesta
Response.ContentType = "text/plain"
Response.Charset = "UTF-8"

Dim base64String
base64String = Request.Form("foto") 


Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Captura_alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh		
		Cmd(1) = base64String
					
		Cmd.execute,,adexecutenorecords	
		 
	
 
%>