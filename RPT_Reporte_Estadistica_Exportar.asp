<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	Tipo = request("Tipo")
 
	nomFile = "rp_" & clienteID & "_" & Cierre & ".csv"
		
	if tipo = "R" then set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_Cierre(" & clienteID & "," & Cierre  & ") order by  apellido,nombre") 
	if tipo = "G" then set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_Cierre(" & clienteID & "," & Cierre  & ")  ") 	
	  
	if tipo = "S" then set rs = conn.execute(" select * from dbo.RPT_Reporte_Estadistica_General_SubTipo_Cierre(" & clienteID & "," & Cierre  & ")  order by tipo,subTipoenvio ") 
	
		

end if


if clienteID<>"" then 
	Response.ContentType = "application/csv"
	Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
  
					tTotal = 0
					tTotalEntregados = 0
					tTotalNoEntregados = 0
					tTotalEntregados24 = 0
					tTotalEntregados48 = 0
					tTotalEntregados72 = 0
					while not rs.eof
						totalFinal = rs("totalEntregados")
						tTotal = tTotal + rs("total")
						tTotalEntregados = tTotalEntregados + rs("totalEntregados")
						tTotalNoEntregados = tTotalNoEntregados + rs("totalNoEntregados")
						
						tTotalEntregados24 = tTotalEntregados24 + rs("totalEntregados24")
						tTotalEntregados48 = tTotalEntregados48 + rs("totalEntregados48")
						tTotalEntregados72 = tTotalEntregados72 + rs("totalEntregados72")
						
						
						if tipo = "R" then
							Linea = rs("apellido") & " " & rs("nombre")  & ";"
						end if
						if tipo = "G" or tipo = "S" then
							Linea = RS("tipo") & ";"	
						end if
						if  tipo = "S" then
							Linea = RS("subTipoenvio") & ";"	
						end if
						Linea = linea & RS("total") & ";"	
						
						if rs("total")<>0 and (rs("totalEntregados")<>0) then
							Linea = linea & RS("totalEntregados") & ";"
						else
							Linea = linea & "0;"
						end if
						if rs("total")<>0 and (rs("totalEntregados")<>0) then
							Linea = linea & round((rs("totalEntregados"))/rs("total")*100,0) & "%;"
						else
							Linea = linea & "0%;"
						end if	
						if rs("total")<>0 and (rs("totalNoEntregados")<>0) then  
							Linea = linea & RS("totalNoEntregados") & ";"
						else
							Linea = linea & "0;"
						end if
						if rs("total")<>0 and (rs("totalNoEntregados")<>0) then						
							Linea = linea & round((rs("totalNoEntregados"))/rs("total")*100,0) & "%;"
						else
							Linea = linea & "0%;"
						end if
						Linea = linea & RS("totalEntregados") & ";"	

						if totalFinal<>0 and rs("totalEntregados24")<>0 then
							Linea = linea & RS("totalEntregados24") & ";"
						else
							Linea = linea & "0;"
						end if
						if totalFinal<>0 and rs("totalEntregados24")<>0 then
							Linea = linea & round(rs("totalEntregados24")/totalFinal*100,0) & "%;"
						else
							Linea = linea & "0%;"
						end if
						
						if totalFinal<>0 and rs("totalEntregados48")<>0 then
							Linea = linea & RS("totalEntregados48") & ";"
						else
							Linea = linea & "0;"
						end if
						
						if totalFinal<>0 and rs("totalEntregados48")<>0 then
							Linea = linea & round(rs("totalEntregados48")/totalFinal*100,0) & "%;"
						else
							Linea = linea & "0%;"
						end if
						
						if totalFinal<>0 and (rs("totalEntregados24")<>0+ rs("totalEntregados48"))<>0 then
							Linea = linea & round((rs("totalEntregados24") + rs("totalEntregados48"))/totalFinal*100,0) & "%(" & rs("totalEntregados24") + rs("totalEntregados48") & ")" & ";"	
						else
							Linea = linea & "0;"
						end if	

						if totalFinal<>0 and rs("totalEntregados72")<>0 then						
							Linea = linea & RS("totalEntregados72") & ";"
						else
							Linea = linea & "0;"
						end if
						
						if totalFinal<>0 and rs("totalEntregados72")<>0 then
							Linea = linea & round(rs("totalEntregados72")/totalFinal*100,0) & "%"
						else
							Linea = linea & "0%"
						end if
					 
							
						Response.Write linea  
						 
						response.write vbNewLine
			
						rs.movenext
					wend
					
					Linea = "-" & ";"
					Linea = linea & tTotal & ";"			
					Linea = linea & tTotalEntregados & ";"
					Linea = linea & round(tTotalEntregados/tTotal*100,0) & "%;"
					Linea = linea & tTotalNoEntregados & ";"
					Linea = linea & round(tTotalNoEntregados/tTotal*100,0) & "%;"
					Linea = linea & tTotalEntregados & ";"
					Linea = linea & tTotalEntregados24 & ";"
					Linea = linea & round(tTotalEntregados24/tTotalEntregados*100,0) & "%;"
					Linea = linea & tTotalEntregados48 & ";"
					Linea = linea & round(tTotalEntregados48/tTotalEntregados*100,0) & "%;"
					Linea = linea & round((tTotalEntregados24 + tTotalEntregados48)/tTotalEntregados*100,0) & "%(" & tTotalEntregados24 + tTotalEntregados48 & ")" & ";"
					Linea = linea & tTotalEntregados72 & ";"
					Linea = linea & round(tTotalEntregados72/tTotalEntregados*100,0) & "%"
					 
						
					Response.Write linea  
					 
					response.write vbNewLine
					
			
					 
		 
end if

conn.close
set conn = nothing%>

 