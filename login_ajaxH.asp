<!-- #include file="includes/conn.asp" -->
<%
rw =  "error"
		
set rs = conn.execute("select c.*, pa.Comision_Deposito, pa.Comision_Requerimiento,'USD' as moneda,'USD' as monedaLocal ,2 as monedaLocalID,0 as PermitePago from hoteles c inner join paises pa on pa.PaisID = c.PaisID where c.borrado=0 and c.habilitado=1 and c.Usuario = '" & noErrorSQL(request("email")) & "' and c.pass = '" &  noErrorSQL(request("password")) & "'")

if not rs.eof then
	
	'if rs("ClienteID")=1 or rs("ClienteID")=2 then
		session("log")=true
		
		session("HotelID") = rs("HotelID")
		
		session("EsHotel") = True
		
		session("SessionID") =  session.SessionID
		
		session("Cliente_Nombre") = rs("Nombre")
		session("Cliente_Empresa") = rs("Nombre")
		session("Cliente_Email") = rs("usuario")
		session("Cliente_RazonSocial") = rs("RazonSocial")
		session("Cliente_PaisID") = rs("PaisID")
		
		session("Cliente_Moneda_Local") = rs("monedaLocal")
		session("Cliente_Moneda_LocalID") = rs("monedaLocalID")
		session("Cliente_Mostrar_Moneda_Local") = rs("PermitePago")
		
		session("Cliente_Acuerdo") = 0
		session("Cliente_Moneda_Saldo") = rs("Moneda")
		session("Cliente_Comision_Deposito") = rs("Comision_Deposito")
		session("Cliente_Comision_Requerimiento") = rs("Comision_Requerimiento")
			
		rw =  "ok"
	
	'else
	'	rw =  "error"
	'end if

end if

Response.Write rw
%>