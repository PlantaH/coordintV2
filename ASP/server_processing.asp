<%
response.ContentType = "application/json; charset=utf-8"


Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

mostrar = 10
cant_Reg = 0
str_Data = ""

sSql = "select * from cliente"
session("strSQL") = sSql
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.PageSize = mostrar
RS.CacheSize = mostrar
RS.Open session("strSQL" & npagina), Conn,3,1

cant_paginas = RS.PageCount
If pagina_actual > cant_paginas Then pagina_actual = cant_paginas
If pagina_actual < 1 Then pagina_actual = 1

recordsTotal =  rs.recordcount

If cant_paginas <> 0 Then
	RS.AbsolutePage = pagina_actual				
	UltimaPagina = rs.PageCount

	Do While registro_mostrado < mostrar And Not RS.EOF
 
		cant_Reg = cant_Reg + 1
	
		str_Data = str_Data & "['" & rs("NombreFantasia") & "','" & rs("RazonSocial") & "','" & rs("Pais") & "','" & rs("SitioWeb") & "']"
	
		registro_mostrado = registro_mostrado + 1
																			
		RS.MoveNext
		if registro_mostrado < mostrar And Not RS.EOF then str_Data = str_Data & ", "	
	Loop	
	
	set rs = nothing

	str_response = "{'draw':1,'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & cant_Reg & ",'data':[" & str_Data &"]}"
else
	str_response = "{'draw':1,'recordsTotal':" & recordsTotal & ",'recordsFiltered':0,'data':[]}"
end if

conn.close
set conn = nothing

response.write replace(str_response,"'","""")


%>