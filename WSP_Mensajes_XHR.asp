<%@ Language="VBScript" CodePage=65001 %>
<%
'==============================================================================
' WhatsApp - servicio de la pantalla (JSON). MODO SIMULACION.
' POST a = lista | chat | poll | enviar | nuevo
'      c = contacto abierto, u = ultimo id de mensaje que ya tiene la pantalla
'      t = texto (enviar) / telefono (nuevo), n = nombre (nuevo)
'==============================================================================
Response.ContentType = "application/json"
Response.Charset = "utf-8"
Response.AddHeader "Cache-Control", "no-store"

if session("log") <> true then
	Response.Status = "401 Unauthorized"
	Response.Write "{""error"":""sesion""}"
	Response.End
end if
%>
<!-- #include file="includes/whatsapp_sim.asp" -->
<%
Function WSP_Num(v)
	WSP_Num = 0
	if "" & v <> "" then
		if IsNumeric("" & v) then WSP_Num = CLng(v)
	end if
End Function

Function WSP_B(v)
	WSP_B = false
	if not IsNull(v) and not IsEmpty(v) and "" & v <> "" then WSP_B = CBool(v)
End Function

Sub WSP_Error(msg)
	Response.Status = "400 Bad Request"
	Response.Write "{""error"":" & WSP_J(msg) & "}"
	Response.End
End Sub

' ---- Permiso (menu WhatsApp -> Mensajes) ----
wspCons = false : wspEnviar = false
Set wspConn = Server.CreateObject("ADODB.Connection")
wspConn.ConnectionString = Application("String")
wspConn.open
set rWsp = wspConn.execute("select top 1 paginaID from paginas where LinkAmigable = 'whatsapp'")
if not rWsp.eof then
	set rPer = wspConn.execute("exec Permisos_Check " & CLng(0 & session("UsuarioID")) & "," & CLng(rWsp("paginaID")))
	if not rPer.eof then
		wspCons = WSP_B(rPer("Consulta"))
		wspEnviar = (WSP_B(rPer("Alta")) or WSP_B(rPer("Modi")))
	end if
	rPer.close : set rPer = nothing
end if
rWsp.close : set rWsp = nothing
wspConn.close : set wspConn = nothing

if not wspCons then
	Response.Status = "403 Forbidden"
	Response.Write "{""error"":""Sin permiso""}"
	Response.End
end if

Randomize
WSP_Init

accion = LCase(Trim("" & Request.Form("a")))
cid = WSP_Num(Request.Form("c"))
ult = WSP_Num(Request.Form("u"))
if cid > 0 and WSP_IdxContacto(cid) < 0 then cid = 0

select case accion
	case "enviar"
		if not wspEnviar then WSP_Error "Sin permiso para enviar"
		if cid = 0 then WSP_Error "Contacto inexistente"
		texto = Trim("" & Request.Form("t"))
		if texto = "" then WSP_Error "Escriba un mensaje"
		if Len(texto) > 1000 then texto = Left(texto, 1000)
		WSP_AgregarMsg cid, "out", texto, Now
		WSP_ProgramarRespuesta cid

	case "nuevo"
		if not wspEnviar then WSP_Error "Sin permiso para enviar"
		nombre = Trim("" & Request.Form("n"))
		tel = Trim("" & Request.Form("t"))
		if nombre = "" then WSP_Error "Ingrese el nombre"
		if Len(nombre) > 60 then nombre = Left(nombre, 60)
		Set re = New RegExp
		re.Pattern = "^\+?[0-9 \-]{6,25}$"
		if not re.Test(tel) then WSP_Error "Tel" & ChrW(233) & "fono inv" & ChrW(225) & "lido"
		cid = WSP_AgregarContacto(nombre, tel)
		ult = 0

	case "chat"
		ult = 0

	case "lista", "poll"
		' nada extra

	case else
		WSP_Error "Accion desconocida"
end select

WSP_Procesar cid
if cid > 0 then WSP_MarcarLeido cid

Response.Write WSP_Estado(cid, ult)
%>
