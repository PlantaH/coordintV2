<%@ Language=VBScript CodePage=65001 %>
<%
Response.CharSet = "UTF-8"
Response.ContentType = "application/json"

' Validar sesión
If Session("UsuarioID") = "" Then
    Response.Status = "401 Unauthorized"
    Response.Write "[]"
    Response.End
End If

Dim connStr, conn, rs, sql, jsonOutput, isFirst
connStr = Application("String")

On Error Resume Next
Set conn = Server.CreateObject("ADODB.Connection")
conn.Open connStr

If Err.Number <> 0 Then
    Response.Write "[]"
    Response.End
End If

sql = "SELECT UsuarioID, Latitud, Longitud, UltimaActualizacion FROM Tbl_UltimaUbicacion"
Set rs = conn.Execute(sql)

jsonOutput = "["
isFirst = True

Do While Not rs.EOF
    If Not isFirst Then
        jsonOutput = jsonOutput & ","
    End If
    
    jsonOutput = jsonOutput & "{"
    jsonOutput = jsonOutput & """UsuarioID"":" & rs("UsuarioID") & ","
    jsonOutput = jsonOutput & """Latitud"":" & rs("Latitud") & ","
    jsonOutput = jsonOutput & """Longitud"":" & rs("Longitud") & ","
    jsonOutput = jsonOutput & """UltimaActualizacion"":""" & Server.HTMLEncode(rs("UltimaActualizacion")) & """"
    jsonOutput = jsonOutput & "}"
    
    isFirst = False
    rs.MoveNext
Loop

jsonOutput = jsonOutput & "]"

rs.Close
conn.Close
Set rs = Nothing
Set conn = Nothing

Response.Write jsonOutput
%>