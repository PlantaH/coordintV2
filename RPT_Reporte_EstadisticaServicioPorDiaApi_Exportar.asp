<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""




if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	 
	nomFile = "rp_dif_" & fechaDesde & "_" & fechaHasta & ".txt"
  
	 set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_ServicioPorDiaApi(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") order by  FechaControl ") 	
	   


	if clienteID<>"" then
		Response.ContentType = "application/csv"
		Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		
		
		while not RS.EOF
			
			 
			
			Linea = RS("guia_numero")  & ";"
			Linea = linea & RS("fechaCargaApi") & ";"
			Linea = linea & RS("fechaCargaSI") & ";"
			Linea = linea & RS("Diferencia")  
				
			Response.Write linea  
			 
			response.write vbNewLine
		 
			rs.MoveNext
			 
		wend

	end if

end if
conn.close
set conn = nothing%>
 