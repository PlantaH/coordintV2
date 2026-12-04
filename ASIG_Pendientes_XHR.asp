<%
'==============================================================================
' Asignación de guías: guías pendientes de asignar, paginadas (JSON)
' GET p = página (desde 1), q = texto a buscar (guía, domicilio o localidad)
'==============================================================================
Response.ContentType = "application/json"
Response.Charset = "utf-8"
Response.CodePage = 65001
Response.AddHeader "Cache-Control", "no-store"

if session("log") <> true then
	Response.Status = "401 Unauthorized"
	Response.Write "{""error"":""sesion""}"
	Response.End
end if

Const POR_PAGINA = 50

Function jEsc(v)
	Dim r
	r = "" & v
	r = Replace(r, "\", "\\")
	r = Replace(r, """", "\""")
	r = Replace(r, vbCr, " ")
	r = Replace(r, vbLf, " ")
	r = Replace(r, vbTab, " ")
	r = Replace(r, "<", "<")
	jEsc = """" & r & """"
End Function

pagina = 1
if IsNumeric("" & request("p")) and "" & request("p") <> "" then pagina = CLng(request("p"))
if pagina < 1 then pagina = 1

q = Trim("" & request("q"))
if Len(q) > 60 then q = Left(q, 60)
q = Replace(q, "'", "''")
q = Replace(Replace(Replace(q, "[", "[[]"), "%", "[%]"), "_", "[_]")

sqlWhere = " from enviosbase where historico=0 and isnull(NroGuia,'') not like '%Nro Guia' "
if q <> "" then
	sqlWhere = sqlWhere & " and (isnull(nroguia,'') like '%" & q & "%' or isnull(domicilio,'') like '%" & q & "%' or isnull(localidad,'') like '%" & q & "%') "
end if

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

set rC = conn.execute("select count(*) as cant " & sqlWhere)
total = CLng(rC("cant"))
rC.close : set rC = nothing

paginas = Int((total + POR_PAGINA - 1) / POR_PAGINA)
if paginas < 1 then paginas = 1
if pagina > paginas then pagina = paginas

filas = ""
set rs = conn.execute("select nroguia, domicilio, localidad, provincia " & sqlWhere & " order by fechaCarga, nroguia OFFSET " & ((pagina - 1) * POR_PAGINA) & " ROWS FETCH NEXT " & POR_PAGINA & " ROWS ONLY")
while not rs.eof
	if filas <> "" then filas = filas & ","
	filas = filas & "[" & jEsc(rs("nroguia")) & "," & jEsc(rs("domicilio")) & "," & jEsc(rs("localidad")) & "," & jEsc(rs("provincia")) & "]"
	rs.movenext
wend
rs.close : set rs = nothing
conn.close : set conn = nothing

Response.Write "{""total"":" & total & ",""pagina"":" & pagina & ",""paginas"":" & paginas & ",""porPagina"":" & POR_PAGINA & ",""filas"":[" & filas & "]}"
%>
