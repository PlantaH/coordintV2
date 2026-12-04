<%@ Language=VBScript CodePage=1252 %>
<%
Response.CharSet = "Windows-1252"
Server.ScriptTimeout = 1200 ' 20 minutos para procesar volÃºmenes grandes

' --- CONFIGURACIÃ“N DE CONEXIÃ“N ---
Dim strConn
strConn = Application("String")

LoteID = 0
nombreArchivo = ""
msgError = ""
  	 

Function SQLVal(val)
    If IsNull(val) Or Trim(val) = "" Then
        SQLVal = "NULL"
    Else
        SQLVal = "'" & Replace(Trim(val), "'", "''") & "'"
    End If
End Function

' --- PARSER CSV QUE RESPETA CAMPOS ENTRE COMILLAS ---
' Separa una línea completa en campos (separador ;, comillas dobles opcionales)
Function SplitCSV(linea)
    Dim fields, field, inQuotes, i, n, c
    Set fields = CreateObject("System.Collections.ArrayList")
    field = ""
    inQuotes = False
    n = Len(linea)
    i = 1
    Do While i <= n
        c = Mid(linea, i, 1)
        If c = """" Then
            If inQuotes And i < n And Mid(linea, i + 1, 1) = """" Then
                field = field & """"
                i = i + 1
            Else
                inQuotes = Not inQuotes
            End If
        ElseIf c = ";" And Not inQuotes Then
            fields.Add field
            field = ""
        Else
            field = field & c
        End If
        i = i + 1
    Loop
    If field <> "" Or fields.Count > 0 Then fields.Add field
    Set SplitCSV = fields
End Function

Function CantComillas(t)
    CantComillas = Len(t) - Len(Replace(t, """", ""))
End Function

Function LeerLinea(st)
    Dim l
    l = st.ReadText(-2)
    If Right(l, 1) = vbCr Then l = Left(l, Len(l) - 1)
    LeerLinea = l
End Function

' --- RECEPCIÃ“N Y PROCESAMIENTO ---
Dim byteCount, RequestBin, filepath
byteCount = Request.TotalBytes

If byteCount > 0 Then
    On Error Resume Next
    RequestBin = Request.BinaryRead(byteCount)
    If Err.Number <> 0 Then
        msgError = "El archivo pesa " & FormatNumber(byteCount / 1024, 0) & " KB y supera el tama&ntilde;o m&aacute;ximo que acepta el servidor. " & _
            "Hay que ampliar en IIS el l&iacute;mite de ASP &quot;Maximum Requesting Entity Body Limit&quot; (maxRequestEntityAllowed)."
        Err.Clear
        byteCount = 0
    End If
    On Error Goto 0
End If

If byteCount > 0 Then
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

    ' Abrir stream de texto con codificaciÃ³n Latin-1 / ANSI
    Dim objStream, conn
    Set conn = Server.CreateObject("ADODB.Connection")
    conn.Open strConn

    Set objStream = Server.CreateObject("ADODB.Stream")
    objStream.Type = 2
    objStream.Charset = "Windows-1252"
    objStream.Open
    objStream.LoadFromFile filepath

    ' Nombre del archivo subido (viene en el encabezado multipart)
    Dim cabecera, posFn, finFn
    cabecera = objStream.ReadText(2000)
    posFn = InStr(1, cabecera, "filename=""", 1)
    If posFn > 0 Then
        posFn = posFn + 10
        finFn = InStr(posFn, cabecera, """")
        If finFn > posFn Then nombreArchivo = Mid(cabecera, posFn, finFn - posFn)
        ' algunos navegadores mandan la ruta completa
        If InStrRev(nombreArchivo, "\") > 0 Then nombreArchivo = Mid(nombreArchivo, InStrRev(nombreArchivo, "\") + 1)
        nombreArchivo = Left(nombreArchivo, 200)
    End If
    ' Si el archivo viene en UTF-8 (con BOM), se relee con esa codificación
    ' para no romper los acentos (Ã³ en lugar de ó)
    If InStr(cabecera, Chr(239) & Chr(187) & Chr(191)) > 0 Then
        objStream.Close
        Set objStream = Server.CreateObject("ADODB.Stream")
        objStream.Type = 2
        objStream.Charset = "utf-8"
        objStream.Open
        objStream.LoadFromFile filepath
    End If
    objStream.LineSeparator = 10 ' adLF: sirve para CRLF y LF
    objStream.Position = 0

    ' Alta del lote (antes se creaba al abrir la página, aunque no llegara archivo)
    Set Cmd = Server.CreateObject("ADODB.Command")
    Cmd.Activeconnection = conn
    Cmd.CommandText = "Lotes_Archivos_Procesar_Alta"
    Cmd.CommandType = 4
    Cmd.parameters.refresh
    Cmd(2) = 7 'cliente naranja
    If Cmd(3).Size > 0 And Len(nombreArchivo) > Cmd(3).Size Then nombreArchivo = Left(nombreArchivo, Cmd(3).Size)
    Cmd(3) = nombreArchivo
    Cmd(4) = 0
    Cmd.Execute , , 128
    LoteID = Cmd(1).Value
    Set Cmd = Nothing

    Dim isHeader, rowFields, sql, i, totalReg, campo0
    isHeader = True
    totalReg = 0

    conn.BeginTrans

    Dim linea, nroLinea, errFila
    nroLinea = 0
    errFila = ""

    Do Until objStream.EOS
        linea = LeerLinea(objStream)
        nroLinea = nroLinea + 1
        ' un campo entre comillas puede seguir en la línea siguiente
        Do While (CantComillas(linea) Mod 2) = 1 And Not objStream.EOS
            linea = linea & vbLf & LeerLinea(objStream)
        Loop
        Set rowFields = SplitCSV(linea)
        
        campo0 = ""
        If rowFields.Count > 0 Then campo0 = LCase(Trim(Replace(Replace(Replace(Replace(rowFields(0), ChrW(65279), ""), Chr(239), ""), Chr(187), ""), Chr(191), "")))

        If isHeader Then
            isHeader = False ' primera línea: separador del multipart
        ElseIf rowFields.Count > 1 And InStr(1, campo0, "content-disposition", 1) > 0 Then
            ' encabezado del archivo enviado por el navegador: no es una guía
        ElseIf rowFields.Count > 1 And Right(campo0, 8) = "nro guia" And Len(campo0) <= 12 Then
            ' fila de títulos del CSV: no se importa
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
            On Error Resume Next
            conn.Execute sql, , 128
            If Err.Number <> 0 Then
                errFila = "Gu&iacute;a " & Server.HTMLEncode("" & rowFields(0)) & ": " & Server.HTMLEncode(Err.Description)
                Err.Clear
            End If
            On Error Goto 0
            If errFila <> "" Then Exit Do
            totalReg = totalReg + 1
        End If
    Loop

    If errFila = "" Then
        conn.CommitTrans
    Else
        conn.RollbackTrans
        msgError = "No se import&oacute; ninguna gu&iacute;a. Fall&oacute; la carga en la " & errFila
        totalReg = 0
    End If

    objStream.Close
    Set objStream = Nothing
	
	If errFila = "" Then
		Conn.execute("update Lotes_Archivos_Procesar set CantidadRegistros=" & totalReg & ", procesado=1 where ID=" & LoteID)
	Else
		' la carga falló: no dejar un lote vacío
		Conn.execute("delete from Lotes_Archivos_Procesar where ID=" & LoteID)
	End If


    conn.Close
    Set conn = Nothing

    ' Borrar archivo temporal
    Dim fso
    Set fso = Server.CreateObject("Scripting.FileSystemObject")
    If fso.FileExists(filepath) Then fso.DeleteFile(filepath)
    Set fso = Nothing

Else
    If msgError = "" Then msgError = "No se recibi&oacute; ning&uacute;n archivo."
End If
%>
<!DOCTYPE html>
<html lang="es">
<head>
	<meta charset="windows-1252">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Importaci&oacute;n &middot; CoordInt</title>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
	<style>
		* { box-sizing: border-box; }
		body { margin: 0; font-family: 'Inter', -apple-system, 'Segoe UI', Roboto, Arial, sans-serif; background: #f4f6f9; color: #0f172a; -webkit-font-smoothing: antialiased; }
		.wrap { max-width: 520px; margin: 0 auto; padding: 40px 20px; }
		.card { background: #fff; border: 1px solid #e5e9f0; border-radius: 16px; padding: 32px 24px; text-align: center; box-shadow: 0 1px 3px rgba(15,23,42,.05); }
		.ic { width: 64px; height: 64px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; color: #fff; }
		.ic--ok { background: #059669; box-shadow: 0 10px 24px -10px rgba(5,150,105,.8); }
		.ic--err { background: #dc2626; box-shadow: 0 10px 24px -10px rgba(220,38,38,.8); }
		h1 { margin: 0 0 6px; font-size: 22px; letter-spacing: -.01em; }
		p { margin: 0; color: #64748b; font-size: 14px; }
		.stats { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin: 22px 0 4px; text-align: left; }
		.stat { border: 1px solid #eef1f5; background: #fafbfc; border-radius: 12px; padding: 12px 14px; }
		.stat span { display: block; font-size: 12px; color: #64748b; }
		.stat strong { font-size: 22px; }
		.fname { margin-top: 10px; font-size: 13px; color: #475569; word-break: break-all; }
		.btn { display: inline-flex; align-items: center; justify-content: center; gap: 8px; height: 46px; padding: 0 24px; margin-top: 24px; border: 0; border-radius: 10px; background: #13233a; color: #fff; font-family: inherit; font-size: 15px; font-weight: 600; cursor: pointer; box-shadow: 0 8px 18px -10px rgba(19,35,58,.7); }
		.btn:hover { background: #1d3252; }
		.btn--ghost { background: #fff; color: #334155; border: 1px solid #d7dde6; box-shadow: none; margin-left: 8px; }
	</style>
</head>
<body>
	<div class="wrap">
		<div class="card">
		<%if msgError = "" then%>
			<div class="ic ic--ok"><svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg></div>
			<h1>Archivo importado</h1>
			<p>Las gu&iacute;as ya est&aacute;n disponibles para asignar.</p>
			<div class="stats">
				<div class="stat"><span>Lote</span><strong>#<%=LoteID%></strong></div>
				<div class="stat"><span>Gu&iacute;as cargadas</span><strong><%=totalReg%></strong></div>
			</div>
			<%if nombreArchivo <> "" then%><div class="fname"><%=Server.HTMLEncode(nombreArchivo)%></div><%end if%>
			<button type="button" class="btn" onclick="CerrarVentana()">Cerrar y ver lotes</button>
		<%else%>
			<div class="ic ic--err"><svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg></div>
			<h1>No se pudo importar</h1>
			<p><%=msgError%></p>
			<button type="button" class="btn" onclick="history.back()">Volver a intentar</button>
			<button type="button" class="btn btn--ghost" onclick="window.close()">Cerrar</button>
		<%end if%>
		</div>
	</div>

	<script>
	function CerrarVentana() {
		try { window.opener.document.location.href = '<%=Application("Dominio")%>importar/7/'; } catch (e) {}
		window.close();
	}
	</script>
</body>
</html> 