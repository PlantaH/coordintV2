 
<%
 
function Servicio_Alta(codSeg_Empresar,FechaEstado) 
	tipoEnvio = ""
	reference = ""	
	
    Set connFunc = Server.CreateObject("ADODB.Connection")
	connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	connFunc.open		
	set rsFunc = connFunc.execute("select isnull(tipoEnvio,'') as tipoEnvio,isnull(reference,'') as reference from dbo.f_API_getTipoEnvio('" & codSeg_Empresar & "')")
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

	obj.url = "https://services.apinaranja.com/security-ms/api/security/auth0/b2b/m2msPrivate"
	acces_token = obj.getToken("aAegabOvqlFtLOw9idHR48DIWALt4MVm", "KdXGZz2xgSPJ2zYKOhbUI2ocKRyswd-nasowbPCw1MDqwLUz5dzxkjmWf3Jg_NAI", "https://naranja.com/b2binternalndelivery/api")
 	 	
	status_code = "created"
	substatus_code = "ready_to_ship"
	reason_code = "" 
	status_metadata = "-" 
	

	obj.url = "https://ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
	res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), cstr(status_code), cstr(substatus_code), cstr(reason_code), cstr(status_metadata), cstr(reference),cstr(FechaEstado))

	if res = "OK" then
		status_code = "in_transit"
		substatus_code = "in_transit"
		reason_code = "FISICO EN CORREO|101"
		status_metadata = "-"
			
		'res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)
		res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), cstr(status_code), cstr(substatus_code), cstr(reason_code), cstr(status_metadata), cstr(reference),cstr(FechaEstado))

	end if
	set obj = nothing
	
	Servicio_Alta = res
 end function
 
 function Servicio_Retiro(codSeg_Empresar,FechaEstado) 
	tipoEnvio = ""
	reference = ""		
	
	Set connFunc = Server.CreateObject("ADODB.Connection")
	connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	connFunc.open		
	set rsFunc = connFunc.execute("select isnull(tipoEnvio,'') as tipoEnvio,isnull(reference,'') as reference from dbo.f_API_getTipoEnvio('" & codSeg_Empresar & "')")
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

	obj.url = "https://services.apinaranja.com/security-ms/api/security/auth0/b2b/m2msPrivate"
	acces_token = obj.getToken("aAegabOvqlFtLOw9idHR48DIWALt4MVm", "KdXGZz2xgSPJ2zYKOhbUI2ocKRyswd-nasowbPCw1MDqwLUz5dzxkjmWf3Jg_NAI", "https://naranja.com/b2binternalndelivery/api")
 
	 	 	
	status_code = "in_transit"
	substatus_code = "last_mile_delivery"
	reason_code = "EN CALLE|150"  
	status_metadata = "-" 
	 

	obj.url = "https://ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
	'res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)
	res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), cstr(status_code), cstr(substatus_code), cstr(reason_code), cstr(status_metadata), cstr(reference),cstr(FechaEstado))

	 
	set obj = nothing
	
	Servicio_Retiro = res
 end function

 function Servicio_Entrega(codSeg_Empresar,status_metadata,FechaEstado) 
	tipoEnvio = ""
	reference = ""	
	
	Set connFunc = Server.CreateObject("ADODB.Connection")
	connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	connFunc.open		
	set rsFunc = connFunc.execute("select isnull(tipoEnvio,'') as tipoEnvio,isnull(reference,'') as reference from dbo.f_API_getTipoEnvio('" & codSeg_Empresar & "')")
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

	obj.url = "https://services.apinaranja.com/security-ms/api/security/auth0/b2b/m2msPrivate"
	acces_token = obj.getToken("aAegabOvqlFtLOw9idHR48DIWALt4MVm", "KdXGZz2xgSPJ2zYKOhbUI2ocKRyswd-nasowbPCw1MDqwLUz5dzxkjmWf3Jg_NAI", "https://naranja.com/b2binternalndelivery/api")
 
	 	 	
	status_code = "delivered"
	substatus_code = "delivered"
	reason_code = "ENTREGADA"  
	status_metadata = trim(status_metadata)
	 

	obj.url = "https://ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
	'res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)
	res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), cstr(status_code), cstr(substatus_code), cstr(reason_code), cstr(status_metadata), cstr(reference),cstr(FechaEstado))

	 
	set obj = nothing
	
	Servicio_Entrega = res
 end function
 
function Servicio_NO_Entrega(codSeg_Empresar,status_metadata,FechaEstado,NoEntregaMotivo) 
	tipoEnvio = ""
	reference = ""	
	
	Set connFunc = Server.CreateObject("ADODB.Connection")
	connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	connFunc.open		
	set rsFunc = connFunc.execute("select isnull(tipoEnvio,'') as tipoEnvio,isnull(reference,'') as reference from dbo.f_API_getTipoEnvio('" & codSeg_Empresar & "')")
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

	obj.url = "https://services.apinaranja.com/security-ms/api/security/auth0/b2b/m2msPrivate"
	acces_token = obj.getToken("aAegabOvqlFtLOw9idHR48DIWALt4MVm", "KdXGZz2xgSPJ2zYKOhbUI2ocKRyswd-nasowbPCw1MDqwLUz5dzxkjmWf3Jg_NAI", "https://naranja.com/b2binternalndelivery/api")
 
		 	
	status_metadata = trim(status_metadata) & "."
	
	status_code = "not_delivered"
	substatus_code = "invalid_address"
	reason_code = "PROBLEMAS DE DOMICILIO|21"
	  
	'''
	if NoEntregaMotivo = "1" or NoEntregaMotivo = "3"  or NoEntregaMotivo = "4" then
		substatus_code = "invalid_address"
		reason_code = "PROBLEMAS DE DOMICILIO|21"
	end if
	if NoEntregaMotivo = "2" or NoEntregaMotivo = "11" then
		substatus_code = "carrier_cancelled"
		reason_code = "ZONA NO ATENDIDA|24"
	end if
	if NoEntregaMotivo = "5" or NoEntregaMotivo = "6" then
		substatus_code = "carrier_cancelled"
		reason_code = "TITULAR DESCONOCIDO|22"
	end if
	if NoEntregaMotivo = "7" then
		substatus_code = "carrier_cancelled"
		reason_code = "SE NEGO A RECIBIR|23"
	end if
	if NoEntregaMotivo = "8" then
		substatus_code = "carrier_cancelled"
		reason_code = "DOS VISITAS|20"
	end if
	if NoEntregaMotivo = "9" then
		substatus_code = "carrier_cancelled"
		reason_code = "DE VIAJE O VACACIONES|27"
	end if
	if NoEntregaMotivo = "10" then
		substatus_code = "carrier_cancelled"
		reason_code = "FALLECIO TITULAR|25"
	end if
	if NoEntregaMotivo = "13" then
		substatus_code = "invalid_address"
		reason_code = "PROBLEMAS DE DOMICILIO|21"
	end if
	if NoEntregaMotivo = "12" then
		substatus_code = "carrier_cancelled"
		reason_code = "PEDIDOS POR NX|26"
	end if	  
	'''
	
	status_metadata = trim(status_metadata)
	
	'response.write "-+----------------------------------------------------------------------->" & acces_token & "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &tipoEnvio& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &"90"& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &cstr(codSeg_Empresar)& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &status_code& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &substatus_code& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &reason_code& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &status_metadata& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &reference& "<br>" 
	'response.write "-+----------------------------------------------------------------------->" &FechaEstado
	'response.end
	obj.url = "https://ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
	res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), cstr(status_code), cstr(substatus_code), cstr(reason_code), cstr(status_metadata), cstr(reference),cstr(FechaEstado))

	 
	set obj = nothing
	
	Servicio_NO_Entrega = res
 end function
 
 
function Servicio_PrimeraVisita(codSeg_Empresar,FechaEstado) 
	tipoEnvio = ""
	reference = ""	
		
	Set connFunc = Server.CreateObject("ADODB.Connection")
	connFunc.ConnectionString = "Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=Enviosdonevi; User ID=EnviosDonevi; Password=Donevi123321; Max Pool Size=200"
	connFunc.open		
	set rsFunc = connFunc.execute("select isnull(tipoEnvio,'') as tipoEnvio,isnull(reference,'') as reference from dbo.f_API_getTipoEnvio('" & codSeg_Empresar & "')")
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

	obj.url = "https://services.apinaranja.com/security-ms/api/security/auth0/b2b/m2msPrivate"
	acces_token = obj.getToken("aAegabOvqlFtLOw9idHR48DIWALt4MVm", "KdXGZz2xgSPJ2zYKOhbUI2ocKRyswd-nasowbPCw1MDqwLUz5dzxkjmWf3Jg_NAI", "https://naranja.com/b2binternalndelivery/api")
 
	 
 	
	status_code = "in_transit"
	substatus_code = "failed_delivery_attempt"
	reason_code = "NO RESPONDE|200"  
	status_metadata = ""
	 

	obj.url = "https://ndelivery.apinaranja.com/v2/carriers/inmediato/tracking_events"
	'res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), status_code, substatus_code, reason_code, status_metadata, reference, FechaEstado)
	res = obj.sendTracking(acces_token, tipoEnvio, "90", cstr(codSeg_Empresar), cstr(status_code), cstr(substatus_code), cstr(reason_code), cstr(status_metadata), cstr(reference),cstr(FechaEstado))

	 
	set obj = nothing
	
	Servicio_PrimeraVisita = res
end function
%>