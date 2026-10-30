 
 

<%@ Language=VBScript CodePage=65001 %>
<%
' Asegurar codificación UTF-8 y tipo de respuesta JSON
Response.CharSet = "UTF-8"
Response.ContentType = "application/json"

' 1. Verificar si hay una sesión activa
Dim usuarioId
usuarioId = Session("UsuarioID")

If usuarioId = "" Then
    Response.Status = "401 Unauthorized"
    Response.Write "{""status"": ""error"", ""message"": ""Sesión no válida o expirada""}"
    Response.End
End If

' 2. Leer el cuerpo de la petición POST (JSON enviado por fetch)
Dim lngBytes, binData, adoStream, jsonString
lngBytes = Request.TotalBytes

If lngBytes > 0 Then
    binData = Request.BinaryRead(lngBytes)
    
    Set adoStream = Server.CreateObject("ADODB.Stream")
    adoStream.Type = 1 ' adTypeBinary
    adoStream.Open
    adoStream.Write binData
    adoStream.Position = 0
    adoStream.Type = 2 ' adTypeText
    adoStream.Charset = "utf-8"
    jsonString = adoStream.ReadText
    adoStream.Close
    Set adoStream = Nothing
Else
    Response.Status = "400 Bad Request"
    Response.Write "{""status"": ""error"", ""message"": ""No se recibieron datos""}"
    Response.End
End If

' 3. Extraer latitud y longitud del JSON recibido
Function ExtraerValorJson(json, clave)
    Dim posClave, posInicio, posFin, valor
    posClave = InStr(1, json, """" & clave & """", 1)
    If posClave = 0 Then 
        ExtraerValorJson = ""
        Exit Function
    End If
    posInicio = InStr(posClave, json, ":") + 1
    posFin = InStr(posInicio, json, ",")
    If posFin = 0 Then posFin = InStr(posInicio, json, "}")
    
    valor = Trim(Mid(json, posInicio, posFin - posInicio))
    valor = Replace(valor, """", "")
    valor = Replace(valor, "}", "")
    ExtraerValorJson = Trim(valor)
End Function

Dim latitud, longitud
latitud = ExtraerValorJson(jsonString, "latitud")
longitud = ExtraerValorJson(jsonString, "longitud")

If Not IsNumeric(latitud) Or Not IsNumeric(longitud) Then
    Response.Status = "400 Bad Request"
    Response.Write "{""status"": ""error"", ""message"": ""Coordenadas inválidas""}"
    Response.End
End If

' 4. Guardar o Actualizar en la Base de Datos SQL Server usando MERGE (Upsert)
Dim connStr, conn, cmd, sql
connStr =  Application("String")
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.Open connStr

If Err.Number <> 0 Then
    Response.Status = "500 Internal Server Error"
    Response.Write "{""status"": ""error"", ""message"": ""Error de conexión a la base de datos""}"
    Response.End
End If

' Si estás usando una tabla donde el UsuarioID es Clave Primaria o índice único (ej. Tbl_UltimaUbicacion):
sql = "MERGE INTO Tbl_UltimaUbicacion AS Target " & _
      "USING (SELECT ? AS UsuarioID, ? AS Latitud, ? AS Longitud) AS Source " & _
      "ON (Target.UsuarioID = Source.UsuarioID) " & _
      "WHEN MATCHED THEN " & _
      "    UPDATE SET Target.Latitud = Source.Latitud, Target.Longitud = Source.Longitud, Target.UltimaActualizacion = GETDATE() " & _
      "WHEN NOT MATCHED THEN " & _
      "    INSERT (UsuarioID, Latitud, Longitud, UltimaActualizacion) VALUES (Source.UsuarioID, Source.Latitud, Source.Longitud, GETDATE());"

Set cmd = Server.CreateObject("ADODB.Command")
With cmd
    .ActiveConnection = conn
    .CommandText = sql
    .CommandType = 1 ' adCmdText
    .Parameters.Append .CreateParameter("@UsuarioID", 3, 1, , usuarioId)      ' 3 = adInteger
    .Parameters.Append .CreateParameter("@Latitud", 5, 1, , CDbl(latitud))     ' 5 = adDouble
    .Parameters.Append .CreateParameter("@Longitud", 5, 1, , CDbl(longitud))   ' 5 = adDouble
    .Execute
End With

If Err.Number <> 0 Then
    Dim errorMsg
    errorMsg = Err.Description
    conn.Close
    Set conn = Nothing
    Response.Status = "500 Internal Server Error"
    Response.Write "{""status"": ""error"", ""message"": ""Error al ejecutar la operación: " & Server.HTMLEncode(errorMsg) & """}"
    Response.End
End If

conn.Close
Set conn = Nothing

Response.Status = "200 OK"
Response.Write "{""status"": ""success"", ""message"": ""Ubicación actualizada correctamente""}"
%>