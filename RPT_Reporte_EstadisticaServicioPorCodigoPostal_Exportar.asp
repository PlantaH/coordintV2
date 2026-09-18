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
	 
	nomFile = "rp_codpos_" & fechaDesde & "_" & fechaHasta & ".csv"
  
	totalCapital = 0
	set rs = conn.execute(" select sum(cantidad) as total from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo='CAPITAL' " ) 
	if not rs.eof then  totalCapital = rs("total")
	
	 	
	
	totalProvincia = 0
	set rs = conn.execute(" select sum(cantidad) as total from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo<>'CAPITAL' " ) 
	if not rs.eof then  totalProvincia = rs("total")
	
	
	  

	if clienteID<>"" then
		Response.ContentType = "application/csv"
		Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		
		set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo='CAPITAL' order by tipo,cantidad desc ") 	
		while not RS.EOF
			
			 
			
			Linea = RS("Tipo")  & ";"
			Linea = linea & RS("codigoPostal") & ";"			
			Linea = linea & RS("cantidad")  & ";"
			Linea = linea & formatNumber(rs("cantidad")*100/totalCapital,2)
				
			Response.Write linea  
			 
			response.write vbNewLine
		 
			rs.MoveNext
			 
		wend
		
		set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_ServicioPoCodigoPostal(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo<>'CAPITAL' order by tipo,cantidad desc ") 	
		while not RS.EOF
			
			 
			
			Linea = RS("Tipo")  & ";"
			Linea = linea & RS("codigoPostal") & ";"			
			Linea = linea & RS("cantidad")  & ";"
			Linea = linea & formatNumber(rs("cantidad")*100/totalProvincia,2)
				
			Response.Write linea  
			 
			response.write vbNewLine
		 
			rs.MoveNext
			 
		wend
		
	end if
	set rs = nothing
end if
conn.close
set conn = nothing%>
 