<%@ Language=VBScript CodePage=1252 %>
<%
Response.CharSet = "Windows-1252"
Server.ScriptTimeout = 1200 ' 20 minutos para procesar volúmenes grandes

' --- CONFIGURACIÓN DE CONEXIÓN ---
Dim strConn
strConn = Application("String")

Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = strConn
	Cmd.CommandText = "Lotes_Archivos_Procesar_Alta"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh				
	
	 
	Cmd(2) = 7 'cliente narajna
	Cmd(3) = ""
	Cmd(4) = 0													
	Cmd.Execute , , adExecuteNoRecords
	LoteID = Cmd(1).Value  	 

Function SQLVal(val)
    If IsNull(val) Or Trim(val) = "" Then
        SQLVal = "NULL"
    Else
        SQLVal = "'" & Replace(Trim(val), "'", "''") & "'"
    End If
End Function

' --- PARSER CSV QUE RESPETA CAMPOS ENTRE COMILLAS ---
Function ParseCSVLine(ByRef textStream)
    Dim char, inQuotes, field, fields, lineEnded
    Set fields = CreateObject("System.Collections.ArrayList")
    inQuotes = False
    field = ""
    lineEnded = False

    Do Until textStream.EOS Or lineEnded
        char = textStream.ReadText(1)
        
        If char = """" Then
            If inQuotes And Not textStream.EOS Then
                Dim nextChar
                nextChar = textStream.ReadText(1)
                If nextChar = """" Then
                    field = field & """"
                Else
                    inQuotes = False
                    ' Si el siguiente carácter no era comilla doble, revertimos la lectura
                    textStream.Position = textStream.Position - 1
                End If
            Else
                inQuotes = True
            End If
        ElseIf char = ";" And Not inQuotes Then
            fields.Add field
            field = ""
        ElseIf (char = vbCr Or char = vbLf) And Not inQuotes Then
            If char = vbCr And Not textStream.EOS Then
                Dim peekChar
                peekChar = textStream.ReadText(1)
                If peekChar <> vbLf Then textStream.Position = textStream.Position - 1
            End If
            lineEnded = True
        Else
            field = field & char
        End If
    Loop

    If field <> "" Or fields.Count > 0 Then fields.Add field
    Set ParseCSVLine = fields
End Function

' --- RECEPCIÓN Y PROCESAMIENTO ---
Dim byteCount, RequestBin, filepath
byteCount = Request.TotalBytes

If byteCount > 0 Then
    RequestBin = Request.BinaryRead(byteCount)
    filepath = Server.MapPath("upload_temp.csv")
    
    ' Guardar binario
    Dim streamBinary
    Set streamBinary = Server.CreateObject("ADODB.Stream")
    streamBinary.Type = 1
    streamBinary.Open
    streamBinary.Write RequestBin
    streamBinary.SaveToFile filepath, 2
    streamBinary.Close
    Set streamBinary = Nothing

    ' Abrir stream de texto con codificación Latin-1 / ANSI
    Dim objStream, conn
    Set conn = Server.CreateObject("ADODB.Connection")
    conn.Open strConn

    Set objStream = Server.CreateObject("ADODB.Stream")
    objStream.Type = 2
    objStream.Charset = "Windows-1252"
    objStream.Open
    objStream.LoadFromFile filepath

    Dim isHeader, rowFields, sql, i, totalReg
    isHeader = True
    totalReg = 0

    conn.BeginTrans

    Do Until objStream.EOS
        Set rowFields = ParseCSVLine(objStream)
        
        If isHeader Then
            isHeader = False ' Saltear la primera fila de encabezados
        ElseIf rowFields.Count > 1 Then
            sql = "INSERT INTO dbo.EnviosBase (" & _
                "LoteID,NroGuia, Fecha, Cliente, Sucursal, Estado, Motivo, Remito, GuiaAgente, Servicio, Tiempo, " & _
                "LocalidadOrigen, LocalidadDestino, Destino, Peso, Bultos, Importe, ValorDeclarado, Empresa, " & _
                "Destinatario, Domicilio, Localidad, Provincia, Email, Horario, DistribuidorRecorrido, " & _
                "DistribuidorOrigen, DistribuidorDestino, FechaPlanilla, NroPlanilla, FechaRendicion, NroRendicion, " & _
                "FechaPactada, FechaEntrega, Recibio, Documento, Lote, Contrareembolso, OtherInfo, Obs1, Obs2, " & _
                "NroSocio, NroPrestador, Usuario, PesoVolumetrico, Volumen, Ceco, ImporteUrgente, KgExceso, " & _
                "ImporteExceso, Sector, Trabajo, FechaRepactacion, CP, PlanillaFacturado, ConstanciaRetiro, " & _
                "SucursalOrigen, SucursalDestino, Grupo, ComObs3, ComObs4, ComOtherInfo, ComCelular, " & _
                "FechaUltimoEstado, Precinto, CodigoSucursal, FechaIngresoPlanta, DatosEnviosObs, PagoEn, " & _
                "CodigoSucursalNaranjaDevolucion, DescripcionSucursalNaranjaDevolucion, ZonaDestino, " & _
                "SubZonaDestino, NombreFantasia, NroLiquidacion" & _
                ") VALUES (" & LoteID & ","

            For i = 0 To 73
                If i < rowFields.Count Then
                    sql = sql & SQLVal(rowFields(i))
                Else
                    sql = sql & "NULL"
                End If
                If i < 73 Then sql = sql & ", "
            Next

            sql = sql & ")"
            if totalReg>0 then conn.Execute sql, , 128
            totalReg = totalReg + 1
        End If
    Loop
	if totalReg>0 then totalReg = totalReg - 1
    conn.CommitTrans

    objStream.Close
    Set objStream = Nothing
	
	Conn.execute("update Lotes_Archivos_Procesar set CantidadRegistros=" & totalReg & ", procesado=1 where ID=" & LoteID)


    conn.Close
    Set conn = Nothing

    ' Borrar archivo temporal
    Dim fso
    Set fso = Server.CreateObject("Scripting.FileSystemObject")
    If fso.FileExists(filepath) Then fso.DeleteFile(filepath)
    Set fso = Nothing

    Response.Write "<p style='color:green;'>¡Registros mapeados e insertados correctamente! Total: " & totalReg & "</p>"
Else
    Response.Write "<p style='color:red;'>No se recibió ningún archivo.</p>"
End If
%>
<input type="button" value="Cerrar" name="Cerrar" onclick="CerrarVentana()" />

<SCRIPT LANGUAGE="JavaScript">
function CerrarVentana(){
	window.opener.document.location.href = '<%=Application("Dominio")%>importar/7/'	
	window.close()
}
 
</SCRIPT> 