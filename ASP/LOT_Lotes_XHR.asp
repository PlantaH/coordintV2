<%
response.ContentType = "application/json; charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

Function jEsc(v)
	Dim r
	r = "" & v
	r = Replace(r, "\", "\\")
	r = Replace(r, """", "\""")
	r = Replace(r, vbCr, " ")
	r = Replace(r, vbLf, " ")
	r = Replace(r, vbTab, " ")
	jEsc = """" & r & """"
End Function

Function sqlTxt(v)
	sqlTxt = Replace("" & v, "'", "''")
End Function

Function fechaTxt(d)
	if IsNull(d) or "" & d = "" then
		fechaTxt = "|"
	else
		fechaTxt = Right("0" & Day(d),2) & "/" & Right("0" & Month(d),2) & "/" & Year(d) & "|" & Right("0" & Hour(d),2) & ":" & Right("0" & Minute(d),2)
	end if
End Function

'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
draw    = CLng("0" & request("draw"))
start   = CLng("0" & request("start"))
cantReg = CLng("0" & request("length"))
if cantReg <= 0 then cantReg = 50
ordenCol = "" & request("order[0][column]")
ordenDir = LCase("" & request("order[0][dir]"))
if ordenDir <> "asc" then ordenDir = "desc"
filtro  = Trim("" & request("search[value]"))
empresa = CLng("0" & session("IMP_ClienteID"))

select case ordenCol
	case "0" : sql_order = " ORDER BY ID " & ordenDir
	case "1" : sql_order = " ORDER BY nombre " & ordenDir & ", fechacarga desc"
	case "2" : sql_order = " ORDER BY archivo " & ordenDir & ", fechacarga desc"
	case "3" : sql_order = " ORDER BY procesado " & ordenDir & ", fechacarga desc"
	case "4" : sql_order = " ORDER BY cantidadRegistros " & ordenDir & ", fechacarga desc"
	case "5" : sql_order = " ORDER BY fechacarga " & ordenDir
	case else : sql_order = " ORDER BY fechacarga desc"
end select

sqlBase = " from Lista_Lotes_Archivos_Procesar where empresa=" & empresa & " "
sqlFiltro = ""
if filtro <> "" then
	f = sqlTxt(filtro)
	f = Replace(Replace(Replace(f, "[", "[[]"), "%", "[%]"), "_", "[_]")
	if Left(f, 1) = "#" then f = Mid(f, 2)
	sqlFiltro = " and (CONVERT(varchar(20), ID) like '%" & f & "%' or isnull(archivo,'') like '%" & f & "%' or isnull(nombre,'') like '%" & f & "%') "
end if

set rC = conn.execute("SELECT COUNT(*) as cant " & sqlBase)
recordsTotal = rC("cant")
set rC = conn.execute("SELECT COUNT(*) as cant " & sqlBase & sqlFiltro)
recordsFiltered = rC("cant")
set rC = nothing

sSql = "SELECT * " & sqlBase & sqlFiltro & sql_order & " OFFSET " & start & " ROWS FETCH NEXT " & cantReg & " ROWS ONLY"

Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, conn, 3, 1

str_Data = ""
Do While Not RS.EOF
	procesado = 0
	if not IsNull(RS("procesado")) then
		if CBool(RS("procesado")) then procesado = 1
	end if
	regs = 0 : fins = 0
	if not IsNull(RS("cantidadRegistros")) then regs = RS("cantidadRegistros")
	if not IsNull(RS("totalFinalizados")) then fins = RS("totalFinalizados")

	str_Data = str_Data & "[" & RS("ID") & "," & jEsc(RS("nombre")) & "," & jEsc(RS("archivo")) & "," & jEsc(procesado) & "," & jEsc(regs & "|" & fins) & "," & jEsc(fechaTxt(RS("fechacarga"))) & "," & jEsc("Borrar") & "]"
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ","
Loop
RS.Close
set RS = nothing

conn.close
set conn = nothing

response.write "{""draw"":" & draw & ",""recordsTotal"":" & recordsTotal & ",""recordsFiltered"":" & recordsFiltered & ",""data"":[" & str_Data & "]}"
%>
