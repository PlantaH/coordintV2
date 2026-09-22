<%@ Language="VBScript" %>
<%
Response.ContentType = "application/json"
Response.CharSet = "UTF-8"

Response.Expires = -1
Response.AddHeader "Pragma", "no-cache"
Response.AddHeader "Cache-Control", "no-cache, must-revalidate"

Dim connStr
connStr = Application("String")

Dim conn, rs, sql
Set conn = Server.CreateObject("ADODB.Connection")
Set rs = Server.CreateObject("ADODB.Recordset")

'On Error Resume Next
conn.Open connStr

If Err.Number <> 0 Then
    Response.Write "{""success"": false, ""message"": ""Error de conexión a la BD""}"
    Response.End
End If

sql = "SELECT id,guia as id_guia, fechaCarga as fecha_carga,d_map_ad_address as direccion,d_nombre as destinatario, estado   FROM  Lista_Envios s  where usuarioID=" & session("usuarioID") & " and estadoid=3 and historico=0 order by guia"
rs.Open sql, conn

If Err.Number <> 0 Then
    Response.Write "{""success"": false, ""message"": ""Error al ejecutar la consulta""}"
    conn.Close
    Response.End
End If

Dim jsonOutput, first
jsonOutput = "["
first = True

Do While Not rs.EOF
    If Not first Then jsonOutput = jsonOutput & ","
    first = False
    
    jsonOutput = jsonOutput & "{"
    jsonOutput = jsonOutput & """id"": """ & rs("id") & ""","
	jsonOutput = jsonOutput & """id_guia"": """ & rs("id_guia") & ""","
    jsonOutput = jsonOutput & """fecha_carga"": """ & rs("fecha_carga") & ""","
    jsonOutput = jsonOutput & """direccion"": """ & Replace(rs("direccion") & "", """", "\""") & ""","
    jsonOutput = jsonOutput & """destinatario"": """ & Replace(rs("destinatario") & "", """", "\""") & ""","
    jsonOutput = jsonOutput & """estado"": """ & Replace(rs("estado") & "", """", "\""") & """"
    jsonOutput = jsonOutput & "}"
    
    rs.MoveNext
Loop

jsonOutput = jsonOutput & "]"

Response.Write jsonOutput

rs.Close
Set rs = Nothing
conn.Close
Set conn = Nothing
%>