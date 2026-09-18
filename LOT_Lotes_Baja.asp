<!-- #include file="includes/conn.asp" -->

<%


ID = request("ID")
pN = request("pN") 

set rs = conn.execute("select  Empresa from Lotes_Archivos_Procesar where id=" & ID)
EmpresaID = rs("empresa")
set rs = nothing

backURL = Application("Dominio")  & "importar/" & EmpresaID & "/"


Set Cmd = Server.CreateObject("ADODB.Command")
Cmd.Activeconnection = conn
Cmd.CommandText = "LOT_Lotes_Baja"
Cmd.CommandType = 4
						
Cmd.parameters.refresh				
Cmd(1) = ID
												
Cmd.execute,,adexecutenorecords	
		
response.redirect backURL
%>