<%

server.scripttimeout = 960
 
  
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
	
	set rs = conn.execute("exec _API_NARANJA_JSON_DEV '" & json_Post & "'")
	if err.number<>0 then
		response.status = 422
		json ="{""code"":""unprocesable_shipment"",""message"":""El correo no puede procesar el envio""}"
		response.write json

		response.end
	end if
	on error goto 0
	
	
	if rs.eof then
		response.status = 422
		json ="{""code"":""unprocesable_shipment"",""message"":""El correo no puede procesar el envio""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if	
	
	if trim(rs("rJson"))="ERROR" then
		response.status = 401
		json ="{""code"":""authentication_failed"",""message"":""Error de autenticacion""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	
	if trim(rs("rJson"))="ERROR0" then
		response.status = 400
		json ="{""code"":""validation_error"",""message"":""Falta algun campo requerido""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR1" then
		response.status = 400
		json ="{""code"":""validation_error"",""message"":""Falta el id o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR2" then  
		response.status = 400
		json ="{""code"":""service_code_required"",""message"":""Falta el service_code o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR3" then
		response.status = 400
		json ="{""code"":""validation_error"",""message"":""Falta el campo package.reference_number o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR4" then
		response.status = 400   
		json ="{""code"":""origin_required"",""message"":""Falta el campo origin o origin.branch_code o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR5" then
		response.status = 400 
		json ="{""code"":""return_destination_required"",""message"":""Falta el campo return_destination o return_destination.branch_code o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR6" then  
		response.status = 400
		json ="{""code"":""receiver_name_required"",""message"":""Faltan los campos receiver.first_name o estan en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR7" then
		response.status = 400
		json ="{""code"":""receiver_name_required"",""message"":""Faltan los campos receiver.last_name o estan en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR8" then  
		response.status = 400
		json ="{""code"":""state_required"",""message"":""Falta el campo de destination.address.state_name o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR9" then 
		response.status = 400
		json ="{""code"":""address_required"",""message"":""Faltan los campos street_name y street_number o estan en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR10" then
		response.status = 400
		json ="{""code"":""address_required"",""message"":""Faltan los campos street_name y street_number o estan en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR11" then
		response.status = 400  
		json ="{""code"":""city_required"",""message"":""Falta el campo destination.address.city_name o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR12" then
		response.status = 400   
		json ="{""code"":""zip_code_required"",""message"":""Falta el campo destination.address.zip_code o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if 
	if trim(rs("rJson"))="ERROR13" then
		response.status = 422
		json ="{""code"":""invalid_service_code"",""message"":""Codigo de servicio invalido""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR14" then
		response.status = 400   
		json ="{""code"":""shipping_method_required"",""message"":""Faltan los campos shipping_method o shipping_method.type o estan en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR15" then
		response.status = 400   
		json ="{""code"":""receiver_document_type_required"",""message"":""Falta el campo receiver.document.type o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if 	 
	if trim(rs("rJson"))="ERROR16" then
		response.status = 400   
		json ="{""code"":""receiver_document_number_required"",""message"":""Falta el campo receiver.document.number o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if 
	if trim(rs("rJson"))="ERROR17" then  
		response.status = 400   
		json ="{""code"":""receiver_mail_required"",""message"":""Falta el campo receiver.mail o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if 
	if trim(rs("rJson"))="ERROR18" then  
		response.status = 400   
		json ="{""code"":""receiver_phone_number_required"",""message"":""Falta el campo receiver.phone.number o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	if trim(rs("rJson"))="ERROR19" then  
		response.status = 400   
		json ="{""code"":""receiver_phone_area_code_required"",""message"":""Falta el campo receiver.phone.area_code o esta en blanco""}"
		response.write json
		
		conn.close
		Set conn = nothing
		response.end
	end if
	 
	if trim(rs("rJson"))="" then
		response.status = 422
		json ="{""code"":""unprocesable_shipment"",""message"":""El correo no puede procesar el envio""}"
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
	
	json ="{""id"":""" & json & """,""tracking_url"":""" & tracking & """}"

end if

response.write json

response.end

%> 