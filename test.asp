<%
response.write session("SQL_Last") 
response.end

if 1=1 then
	codSeg_Empresar="db0r7jwg7v0z"
	FechaEstado = "2025-07-02T14:06:59"

	tipoEnvio = ""
		reference = ""	
		
		Set connFunc = Server.CreateObject("ADODB.Connection")
		connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
		connFunc.open		
		set rsFunc = connFunc.execute("select tipoEnvio,reference from dbo.f_API_getTipoEnvio('" & codSeg_Empresar & "')")
		if not rsFunc.eof then
			tipoEnvio = rsFunc("tipoEnvio") 
			if rsFunc("tipoEnvio") = "01_PLASTICOS" then 
				
				reference = rsFunc("reference")	
			end if	
		end if
		rsFunc.close
		set rsFunc = nothing	
		connFunc.close
		set connFunc = nothing
		
		set obj = server.createobject("Tango.Naranja")
		obj.ConnectionString = "Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=Enviosdonevi; Password=Donevi123321;Max Pool Size=5000"
obj.pGrabarLog = True
		obj.url = "https://homoservices.apinaranja.com/security-ms/api/security/auth0/b2b/m2ms"
		 acces_token = obj.getToken("Wy6fNkXzwcIHhvN3sggdcpY6wuHL7DJ4", "czNUMrgD2fE4wmIq_TubDN7-HZxVOZz8ndIZ-krNi9-yiK0vkiLmp3N-tgjXUQAp", "https://naranja.com/b2binternalndelivery/api")
		 
		status_code = "created"
		substatus_code = "ready_to_ship"
		reason_code = "" 
		status_metadata = "-" 
		


		obj.url = "https://e3-ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
		res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)
	response.write res  & "<br>"

		if res = "OK" then
			status_code = "in_transit"
			substatus_code = "in_transit"
			reason_code = "FISICO EN CORREO|101"
			status_metadata = "-"
				
			res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)
response.write res
		end if
		set obj = nothing
		
		
	response.end	

end if
	
set obj = server.createobject("Tango.Naranja")
	obj.ConnectionString = "Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=Enviosdonevi; Password=Donevi123321;Max Pool Size=5000"

		obj.pGrabarLog = True

        obj.url = "https://homoservices.apinaranja.com/security-ms/api/security/auth0/b2b/m2ms"
          acces_token = obj.getToken("Wy6fNkXzwcIHhvN3sggdcpY6wuHL7DJ4", "czNUMrgD2fE4wmIq_TubDN7-HZxVOZz8ndIZ-krNi9-yiK0vkiLmp3N-tgjXUQAp", "https://naranja.com/b2binternalndelivery/api")
 
        'MsgBox(acces_token)


          tipoEnvio = "INFOLESS01" ' "01_PLASTICOS" '"PLA01" ' "01_PLASTICOS" ' es "TRADICIONAL" ' campo1 de solicitudes_api

           
 
         internalCode="db0ozoc68qcw"
FechaEstado ="2026-06-30T09:32:00"  

        
            'not_delivered invalid_address PROBLEMAS DE DOMICILIO|21
            'not_delivered carrier_cancelled TITULAR DESCONOCIDO|22
            'not_delivered carrier_cancelled SE NEGO A RECIBIR|23
            'not_delivered carrier_cancelled DOS VISITAS|20
            'not_delivered carrier_cancelled PEDIDOS POR NX|26
            status_code = "created"
	substatus_code = "ready_to_ship"
	reason_code = "" 
	status_metadata = "-" 
        

         
          reference = ""

         obj.url = "https://e3-ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
          a = obj.sendTracking(acces_token, tipoEnvio, "90", internalCode, status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)

 response.write a
 response.end

 
 
 response.end
%>
<textarea>
id
service_code
package.reference_number
origin.branch_code
return_destination.branch_code
receiver.first_name
receiver.last_name
destination.address.state_name
destination.address.street_name
destination.address.street_number
destination.address.city_name
destination.address.zip_code
 </textarea>
<%
 response.end

set obj = server.createobject("Tango.Service")
a = obj.getToken()

response.write a

set obj = nothing
'response.end

set obj = server.createobject("Tango.Naranja")

obj.ConnectionString = "Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=Enviosdonevi; Password=Donevi123321;Max Pool Size=5000"

obj.url = "https://homoservices.apinaranja.com/security-ms/api/security/auth0/b2b/m2ms"
acces_token = obj.getToken("Wy6fNkXzwcIHhvN3sggdcpY6wuHL7DJ4", "czNUMrgD2fE4wmIq_TubDN7-HZxVOZz8ndIZ-krNi9-yiK0vkiLmp3N-tgjXUQAp", "https://naranja.com/b2binternalndelivery/api")


a = obj.Test(acces_token)

response.write a

set obj = nothing
response.end

set obj = server.createobject("Tango.Naranja")

obj.url = "https://homoservices.apinaranja.com/security-ms/api/security/auth0/b2b/m2ms"
acces_token = obj.getToken("Wy6fNkXzwcIHhvN3sggdcpY6wuHL7DJ4", "czNUMrgD2fE4wmIq_TubDN7-HZxVOZz8ndIZ-krNi9-yiK0vkiLmp3N-tgjXUQAp", "https://naranja.com/b2binternalndelivery/api")

a = obj.Test(acces_token)
		
response.write a
set obj = nothing

response.write right(day(date())+100,2)

response.end

Modo =  1
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


set rs =conn.execute("select  (convert(varchar(max),linea)) as linea, estadoID  from Solicitudes")

if modo = 1 then
	Response.ContentType = "application/txt"
	Response.AddHeader "Content-Disposition", "filename=resultado.txt;"
end if 

while not RS.EOF
	estado = "D"
	if rs("estadoID")=4 then estado = "E"
	
	vLinea = split(RS("linea"),";")
	linea =  vLinea(0) & vLinea(1) & vLinea(2) & vLinea(3)& vLinea(4)
	
	blancos = ""
	for i=len(trim(vLinea(4)))-1 to 38
		blancos = " " & blancos
	next
	linea = linea & blancos 
	linea = linea & vLinea(5)
	
	blancos = ""	 
	for i=len(trim(vLinea(5)))-1  to 38
		blancos = " " & blancos
	next
	 
	linea = linea & blancos  
	linea = linea & vLinea(6)
	
	blancos = ""	 
	for i=len(trim(vLinea(6)))-1  to 38
		blancos = " " & blancos
	next
	 
	linea = linea & blancos  
	linea = linea & vLinea(7)	 
	linea = linea & " "'vLinea(8)
	linea = linea & " "'vLinea(9)
	linea = linea & vLinea(10)
	linea = linea & vLinea(11)
	linea = linea & vLinea(12)
	linea = linea & vLinea(13)
	linea = linea & vLinea(14) 	
	linea = linea & vLinea(15) 
	linea = linea & estado
	linea = linea & vLinea(17) 
	linea = linea & vLinea(18) 
	linea = linea & vLinea(19) 
	if modo = 1 then	
		Response.Write linea  
	else
		Response.Write "<br>"
	end if

	response.write vbNewLine

	rs.MoveNext
wend
 

Set RS = Nothing 
conn.close
set conn = Nothing

 

%>