<%
'==============================================================================
' Hoja de ruta: guarda el orden de recorrido elegido arrastrando las filas
' POST usuarioID, fecha (aaaammdd), guias (una por línea) | reset=1
' Responde "ok" o "error"
'==============================================================================
Response.ContentType = "text/plain"
Response.AddHeader "Cache-Control", "no-store"

if session("log") <> true or Request.ServerVariables("REQUEST_METHOD") <> "POST" then
	Response.Write "error"
	Response.End
end if

usuarioID = "" & request.form("usuarioID")
fecha = "" & request.form("fecha")
if not IsNumeric(usuarioID) or usuarioID = "" or not IsNumeric(fecha) or fecha = "" then
	Response.Write "error"
	Response.End
end if
usuarioID = CLng(usuarioID)
fecha = CLng(fecha)

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

On Error Resume Next
conn.BeginTrans
conn.Execute "delete from HojaRutaOrden where usuarioID=" & usuarioID & " and fecha=" & fecha, , 128

if request.form("reset") <> "1" then
	guias = Split(Replace("" & request.form("guias"), vbCr, ""), vbLf)
	orden = 0
	for each g in guias
		g = Trim(g)
		if g <> "" and Len(g) <= 50 then
			orden = orden + 1
			conn.Execute "insert into HojaRutaOrden (usuarioID, fecha, guia, orden) values (" & usuarioID & "," & fecha & ",'" & Replace(g, "'", "''") & "'," & orden & ")", , 128
		end if
	next
end if

if Err.Number = 0 then
	conn.CommitTrans
	Response.Write "ok"
else
	conn.RollbackTrans
	Response.Write "error"
end if
On Error Goto 0

conn.close
set conn = nothing
%>
