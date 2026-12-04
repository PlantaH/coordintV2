<%

server.scripttimeout = 1920
 
  
Response.ContentType = "application/json"
Response.AddHeader "Content-Type", "application/json;charset=UTF-8"
Response.CodePage = 65001
Response.CharSet = "UTF-8"


Function BytesToStr(bytes)
    Dim Stream
    Set Stream = Server.CreateObject("Adodb.Stream")
        Stream.Type = 1 'adTypeBinary
        Stream.Open
        Stream.Write bytes
        Stream.Position = 0
        Stream.Type = 2 'adTypeText
        Stream.Charset = "utf-8" '"iso-8859-1"
        BytesToStr = Stream.ReadText
        Stream.Close
    Set Stream = Nothing
End Function
 

json ="{""code"":""validation_error"",""message"":""Falta algun campo requerido""}"
 
json_Post = ""
If Request.TotalBytes > 0 Then
    Dim lngBytesCount
    lngBytesCount = Request.TotalBytes
    json_Post = json_R &  BytesToStr(Request.BinaryRead(lngBytesCount))
End If

if json_Post<>"" Then
    json = ""

	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	conn.open

	json_Post = replace(json_Post,"'"," ")
	
	set rs = conn.execute("exec _API_NARANJA_JSON_CANCEL_DEV '" & json_Post & "'")
	if err.number<>0 then
		response.status = 500
		json ="{""message"":""Internal error""}"
		response.write json

		response.end
	end if
	on error goto 0
	
	
	if rs.eof then
		response.status = 404
		json ="{""message"":""ndeliveryId not found""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if	
	
	if trim(rs("rJson"))="ERROR" then
		response.status = 401
		json ="{""message"":""Error de autenticacion""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	
	if trim(rs("rJson"))="ERROR0" then
		response.status = 400
		json ="{""message"":""The ndeliveryId field cant be empty""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	
	if trim(rs("rJson"))="ERROR1" then
		response.status = 404
		json ="{""message"":""ndeliveryId not found""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	
	if trim(rs("rJson"))="ERROR2" then
		response.status = 409
		json ="{""message"":""The shipment has been completed. It cannot be cancelled""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	 
	response.status = 200
	
	json = rs("rJson")
	tracking = "https://coordint.hql.com.ar/"
	conn.close
	Set conn = nothing
	
	json ="{""message"":""" & json & """}"

end if

response.write json

response.end

%> 