<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = "7"
 
	nomFile = "rp_controlNaranja.csv"
		
	set rs = conn.execute("select request,convert(varchar,fecha,110) + ' ' + left(convert(varchar,fecha,114),5) as fechamos from LogAccesoNaranja order by fecha desc") 	
	
		

end if


if clienteID<>"" then 
	Response.ContentType = "application/csv"
	Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
  
					 
					while not rs.eof
						 
						
						 
						Linea = rs("request")    & ";"
						 
						Linea = linea & RS("fechamos") & ";"	
						  
						  
							
						Response.Write linea  
						 
						response.write vbNewLine
			
						rs.movenext
					wend
					 
					
			
					 
		 
end if

conn.close
set conn = nothing%>

 