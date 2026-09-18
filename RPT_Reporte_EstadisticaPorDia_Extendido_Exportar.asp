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
	Tipo = request("Tipo")
	 
	nomFile = "rp_" & fechaDesde & "_" & fechaHasta & ".csv"
  
    sSql = " select * from dbo.RPT_Reporte_Estadistica_General_PorDia_exportar(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") "
	if tipo<>"" then sSql =   sSql & " where tipo = '" & Tipo & "' "
	sSql = sSql & "order by tipo "
	 set rs = conn.execute(sSql) 	
	  
	  

	if clienteID<>"" then
		Response.ContentType = "application/csv"
		Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		
		
		while not RS.EOF
			
			 
			
			Linea = RS("tipo")  & ";"
			Linea = linea & RS("codseg_Empresar") & ";"		 
			Linea = linea & RS("guia") & ";"			
			Linea = linea & RS("fechaCarga") & ";"
			Linea = linea & RS("asignado") & ";"
			Linea = linea & RS("fechaEntrega") & ";"
			Linea = linea & RS("diferencia") & ";"
			Linea = linea & RS("estado")& ";"
			Linea = linea & RS("FechaHistorico") 
			 
				
			Response.Write linea  
			 
			response.write vbNewLine
		 
			rs.MoveNext
			 
		wend

	end if

end if
conn.close
set conn = nothing%>
 