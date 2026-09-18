<%
' 1. Limpieza absoluta del buffer para evitar que cualquier espacio en blanco 
' fuera de las etiquetas <% %> corrompa el archivo binario.
Response.Clear
Response.Buffer = True

Dim id_foto, strConn, conn, rs, sql, binaryData, tamanoBlob
id_foto = Request.QueryString("id")

If id_foto <> "" And IsNumeric(id_foto) Then
    
    strConn = "Provider=SQLOLEDB;Data Source=WIN-8R8JE5HR53D\BART;Initial Catalog=Enviosdonevi;User ID=EnviosDonevi;Password=Donevi123321;"
    
    Set conn = Server.CreateObject("ADODB.Connection")
    conn.Open strConn

    ' 2. Usar un Recordset con parámetros de cursor específicos (3,1) 
    ' Esto es vital para que GetChunk no devuelva Nulo en algunos servidores.
    sql = "SELECT foto_binaria FROM Capturas WHERE id =  " & cInt(id_foto)
    Set rs = Server.CreateObject("ADODB.Recordset")
    rs.Open sql, conn, 3, 1 ' adOpenStatic, adLockReadOnly

    If Not rs.EOF Then
        tamanoBlob = rs.Fields("foto_binaria").ActualSize
        
        If tamanoBlob > 0 Then
            ' 3. Extraer el binario
            binaryData = rs.Fields("foto_binaria").GetChunk(tamanoBlob)
            
            ' 4. Configurar cabeceras ANTES de enviar el binario
            Response.ContentType = "image/jpeg"
            Response.AddHeader "Content-Disposition", "inline; filename=foto.jpg"
            Response.AddHeader "Content-Length", tamanoBlob
            
            ' 5. Enviar el binario y terminar la ejecución inmediatamente
            Response.BinaryWrite binaryData
            Response.Flush
            Response.End 
        Else
            Response.ContentType = "text/plain"
            Response.Write "Error: La columna existe pero no tiene datos binarios."
        End If
    Else
        Response.ContentType = "text/plain"
        Response.Write "Error: No existe una foto con ese ID."
    End If

    rs.Close
    conn.Close
    Set rs = Nothing
    Set conn = Nothing
Else
    Response.Write "ID inválido."
End If
%>