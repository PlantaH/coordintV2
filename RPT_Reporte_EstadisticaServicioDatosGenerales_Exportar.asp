<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""




if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = request("EmpresaID")
	Cierre = request("Cierre")
	fechaDesde = replace(request("fechaDesde"),"-","")
	fechaHasta =replace( request("fechaHasta")	,"-","")
	 
	sSql = ""
	sSql = sSql & "SELECT "
	sSql = sSql & "codseg_empresar as D_DLV "
	sSql = sSql & ",guia as PIEZA "
	sSql = sSql & ",tipoEnvio,subtipoEnvio "
	sSql = sSql & ",estado as ESTADO "
	sSql = sSql & ",fechaCarga as FECHA_INICIO "
	sSql = sSql & ",fechaEntrega as FECHA_FINAL "
	sSql = sSql & ",fechahistorico as FECHA_RENDICION "
	sSql = sSql & ",diferencia as DIAS "
	sSql = sSql & ",asignado as REPARTIDOR "
	sSql = sSql & ",d_nombre as NOMBRE_CLIENTE "
	sSql = sSql & ",d_map_ad_address as DOMICILIO "
	sSql = sSql & ",'' as LOCALIDAD "
	sSql = sSql & ",dbo.f_API_getDireccion(s.linea,'calle') as dir_calle, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'numero') as dir_numero, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'piso') as dir_piso, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'codigpostal') as dir_codigpostal, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'ciudad') as dir_ciudad, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'provincia') as dir_provincia, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'pais') as dir_pais, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'comentarios') as dir_comentarios, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'barrio') as dir_barrio, "
	sSql = sSql & "dbo.f_API_getDireccion(s.linea,'entrecalles') as dir_entrecalles " 
	sSql = sSql & "FROM  Lista_Envios_Historica s "
	sSql = sSql & "where fechaCargaInt>=" & fechaDesde & " and fechaCargaInt<=" & fechaHasta
	 set rs = conn.execute(sSql)
	nomFile = "rp_datosgenerales_" & fechaDesde & "_" & fechaHasta & ".csv"
  
	 
	
	
	  

	if clienteID<>"" then
		Response.ContentType = "application/csv"
		Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
		
		
		Linea = "D_DLV;"
		Linea = linea & "PIEZA;"						
		Linea = linea & "tipoEnvio;"
		Linea = linea & "subtipoEnvio;"
		Linea = linea & "ESTADO;"
		Linea = linea & "FECHA_INICIO;"
		Linea = linea & "FECHA_FINAL;"						
		Linea = linea & "FECHA_RENDICION;"
		Linea = linea & "DIAS;"
		Linea = linea & "REPARTIDOR;"
		Linea = linea & "NOMBRE_CLIENTE;"
		Linea = linea & "DOMICILIO;"						
		Linea = linea & "dir_calle;"
		Linea = linea & "dir_numero;"
		Linea = linea & "dir_piso;"
		Linea = linea & "dir_codigpostal;"
		Linea = linea & "dir_ciudad;"						
		Linea = linea & "dir_provincia;"
		Linea = linea & "dir_pais;"						
		Linea = linea & "dir_comentarios;"
		Linea = linea & "dir_barrio;"
		Linea = linea & "dir_entrecalles;"	
		
		Response.Write linea  
			 
		response.write vbNewLine

		while not RS.EOF
			
			 
			Linea = rs("D_DLV") & ";"
			Linea = linea & rs("PIEZA") & ";"
			Linea = linea & rs("tipoEnvio") & ";"
			Linea = linea & rs("subtipoEnvio") & ";"
			Linea = linea & rs("ESTADO") & ";"
			Linea = linea & rs("FECHA_INICIO") & ";"
			Linea = linea & rs("FECHA_FINAL") & ";"
			Linea = linea & rs("FECHA_RENDICION") & ";"
			Linea = linea & rs("DIAS") & ";"
			Linea = linea & rs("REPARTIDOR") & ";"
			Linea = linea & rs("NOMBRE_CLIENTE") & ";"
			Linea = linea & rs("DOMICILIO") & ";"
			Linea = linea & rs("dir_calle") & ";"
			Linea = linea & rs("dir_numero") & ";"
			Linea = linea & rs("dir_piso") & ";"
			Linea = linea & rs("dir_codigpostal") & ";"
			Linea = linea & rs("dir_ciudad") & ";"
			Linea = linea & rs("dir_provincia") & ";"
			Linea = linea & rs("dir_pais") & ";"
			Linea = linea & rs("dir_comentarios") & ";"
			Linea = linea & rs("dir_barrio") & ";"
			Linea = linea & rs("dir_entrecalles") & ";"
				
			Response.Write linea  
			 
			response.write vbNewLine
		 
			rs.MoveNext
			 
		wend
		
		 
		
	end if
	set rs = nothing
end if
conn.close
set conn = nothing%>
 