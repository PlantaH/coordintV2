 
<%
Function ArmarFecha(Fecha)
	ArmarFecha = right(Fecha,2) & "/" & mid(Fecha,5,2) & "/" & left(Fecha,4)
End Function

response.ContentType = "application/json; charset=iso-8859-1"
str_Data = ""

Function jEsc(v)
	Dim r
	r = "" & v
	r = Replace(r, "\", "\\")
	r = Replace(r, """", "\""")
	r = Replace(r, vbCr, " ")
	r = Replace(r, vbLf, " ")
	jEsc = """" & r & """"
End Function
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open 
 
''''''''''''''''''''''''''''''''''''''
draw     = CLng("0" & request("draw"))
start    = request("start")
cantReg  = request("length")
ordenCol = request("order[0][column]")
ordenDir = request("order[0][dir]")
filtro   = Replace(Trim("" & request("search[value]")), "'", "''")
 

if ordenCol = "0" or ordenCol = "" then
	sql_order = " ORDER BY s.fecha desc, s.entrega " ' & UCase(ordenDir)

end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios_Ruta s  where 1=1 "
if session("Cliente_AsignadorExterno") then sSqlFiltro = sSqlFiltro & " and s.AsignadorExternoID=" & session("UsuarioID") & " " 

if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and ( (s.entrega like '%" & filtro & "%')  or (s.usuarioID like '%" & filtro & "%')  ) "
end if
set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios_Ruta s  where 1=1 " & sSqlFiltro
sSql = sSql & ")s "
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  
session("SQL_Print") = sSql 
'''''''''''''''''''''''''''''''''''''''
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	
	 
	str_Data = str_Data & "[" & rs("usuarioID") & "," & rs("fecha") & "," & jEsc(rs("usuarioID") & " - " & rs("entrega")) & "," & jEsc(ArmarFecha(rs("fecha"))) & "," & jEsc(rs("cantidad")) & ",""RutaNoBarras"",""Ruta"",""Guia"",""Traspaso"",""Barras"",""Mapa""]"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ","			
Loop	

set rs = nothing

str_response = "{""draw"":" & draw & ",""recordsTotal"":" & recordsTotal & ",""recordsFiltered"":" & recordsTotal & ",""data"":[" & str_Data & "]}"


conn.close
set conn = nothing

response.write str_response


%>
