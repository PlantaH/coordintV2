<%
'==============================================================================
' Mapa de la hoja de ruta: corrige la dirección de una solicitud
' POST accion=direccion: id, direccion, barrio, ciudad, cp
'      -> solicitudes.d_map_ad_address, campo12, campo15, d_codigoPostal
' POST accion=coords: id, lat, lng -> solicitudes.d_map_ad_lat, d_map_ad_lng
' Responde "ok" o "error"
'==============================================================================
Response.CodePage = 65001
Response.Charset = "utf-8"
Response.ContentType = "text/plain"
Response.AddHeader "Cache-Control", "no-store"

if session("log") <> true or Request.ServerVariables("REQUEST_METHOD") <> "POST" then
	Response.Write "error"
	Response.End
end if

id = "" & Request.Form("id")
if id = "" or not IsNumeric(id) then
	Response.Write "error"
	Response.End
end if
id = CLng(id)

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

Set Cmd = Server.CreateObject("ADODB.Command")
Cmd.ActiveConnection = conn
Cmd.CommandType = 1

select case "" & Request.Form("accion")
	case "direccion"
		direccion = Left(Trim("" & Request.Form("direccion")), 200)
		barrio    = Left(Trim("" & Request.Form("barrio")), 100)
		ciudad    = Left(Trim("" & Request.Form("ciudad")), 100)
		cp        = Left(Trim("" & Request.Form("cp")), 20)
		if direccion = "" then
			Response.Write "error"
			Response.End
		end if
		Cmd.CommandText = "update solicitudes set d_map_ad_address = ?, campo12 = ?, campo15 = ?, d_codigoPostal = ? where ID = ?"
		Cmd.Parameters.Append Cmd.CreateParameter("dir", 202, 1, 200, direccion)
		Cmd.Parameters.Append Cmd.CreateParameter("bar", 202, 1, 100, barrio)
		Cmd.Parameters.Append Cmd.CreateParameter("ciu", 202, 1, 100, ciudad)
		Cmd.Parameters.Append Cmd.CreateParameter("cp", 202, 1, 20, cp)
		Cmd.Parameters.Append Cmd.CreateParameter("id", 3, 1, , id)

	case "coords"
		lat = Replace("" & Request.Form("lat"), ",", ".")
		lng = Replace("" & Request.Form("lng"), ",", ".")
		' sólo números con punto decimal, dentro de Argentina
		Set re = New RegExp
		re.Pattern = "^-?\d{1,3}(\.\d{1,10})?$"
		if not re.Test(lat) or not re.Test(lng) then
			Response.Write "error"
			Response.End
		end if
		if CDbl(Replace(lat, ".", Mid(CStr(1.5), 2, 1))) > -20 or CDbl(Replace(lat, ".", Mid(CStr(1.5), 2, 1))) < -56 then
			Response.Write "error"
			Response.End
		end if
		Cmd.CommandText = "update solicitudes set d_map_ad_lat = ?, d_map_ad_lng = ? where ID = ?"
		Cmd.Parameters.Append Cmd.CreateParameter("lat", 200, 1, 30, lat)
		Cmd.Parameters.Append Cmd.CreateParameter("lng", 200, 1, 30, lng)
		Cmd.Parameters.Append Cmd.CreateParameter("id", 3, 1, , id)

	case else
		Response.Write "error"
		Response.End
end select

On Error Resume Next
Cmd.Execute , , 128
if Err.Number = 0 then
	Response.Write "ok"
else
	Response.Write "error"
end if
On Error Goto 0

Set Cmd = Nothing
conn.close
set conn = nothing
%>
