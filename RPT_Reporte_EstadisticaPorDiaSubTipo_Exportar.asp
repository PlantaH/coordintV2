<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""




if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = "7"
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	
	Tipo = request("Tipo")
	subTipoEnvio = request("subTipoEnvio")
	 
	 
	nomFile = "rp_" & fechaDesde & "_" & fechaHasta & ".csv"
  
	sSql = " select * from dbo.RPT_Reporte_Estadistica_General_PorDia_subTipo(" & clienteID & "," & fechaDesde  & "," & fechaHasta & ") where tipo='" & tipo & "' "
	if subTipoEnvio<>"" then sSql = sSql & "and SubTipoEnvio='" & subTipoEnvio & "'"
	sSql = sSql & " order by tipo ,subTipoEnvio "	
	set rs = conn.execute(sSql) 	 
	  
	  

	if clienteID<>"" then
		Response.ContentType = "application/csv"
		Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		
		linea = "TIPO;SUBTIPO;TOTAL;ENTREGADOS;NO ENTREGADOS;TOTAL;%24;%48;%24+48;%72"
		Response.Write linea  
			 
		response.write vbNewLine
			
		while not RS.EOF
			totalFinal = rs("totalEntregados")
			TotalGral = TotalGral + rs("total")
						
			Linea =RS("tipo") & ";"		 
			Linea = linea & RS("SubTipoEnvio") & ";"			
			Linea = linea & RS("total") & ";"
			
			if rs("total")<>0 and (rs("totalEntregados")<>0) then
				Linea = linea & RS("totalEntregados") & ";"
				TotalGral_1 = TotalGral_1 + rs("totalEntregados")
			else
				Linea = linea & "0" & ";"
			end if
			 
			if rs("total")<>0 and (rs("totalNoEntregados")<>0) then
				Linea = linea & RS("totalNoEntregados") & ";"
				TotalGral_2 = TotalGral_2 + rs("totalNoEntregados")
			else
				Linea = linea & "0" & ";"
			end if 
			 			
			
			totalGral_3 = TotalGral_3 + rs("totalEntregados")
			 
			Linea = linea & RS("totalEntregados") & ";"		
			if totalFinal<>0 and rs("totalEntregados24")<>0 then
				Linea = linea & rs("totalEntregados24") & ";"
				totalGral_4 = TotalGral_4 + rs("totalEntregados24")
			else
				Linea = linea & "0" & ";"
			end if
			 
			if totalFinal<>0 and rs("totalEntregados48")<>0 then
				Linea = linea & rs("totalEntregados48") & ";"				
				totalGral_5 = TotalGral_5 + rs("totalEntregados48")
			else
				Linea = linea & "0" & ";"
			end if
			 	
			Linea = linea & rs("totalEntregados24") + rs("totalEntregados48") & ";"		 
							 
			if totalFinal<>0 and rs("totalEntregados72")<>0 then
				Linea = linea & rs("totalEntregados72") & ";"			
				TotalGral_6 = TotalGral_6 + rs("totalEntregados72")
			else
				Linea = linea & "0" & ";"
			end if	
			 
							 
							 
			
			 
			
			 
				
			Response.Write linea  
			 
			response.write vbNewLine
		 
			rs.MoveNext
			 
		wend
		
		
		linea = ";;" & TotalGral &";" &TotalGral_1 & ";" & TotalGral_2 & ";" & TotalGral_3 & ";" & totalGral_4& ";" & totalGral_5& ";" & totalGral_4 + totalGral_5 & ";" & TotalGral_6
		
		 
		 
		 
		Response.Write linea  
			 
			response.write vbNewLine
	end if

end if
conn.close
set conn = nothing%>
 