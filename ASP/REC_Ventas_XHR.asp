<%
response.ContentType = "application/json; charset=iso-8859-1"
str_Data = ""

 
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open 
 
''''''''''''''''''''''''''''''''''''''
session("draw") = session("draw") + 1 
draw     = session("draw")
start    = request("start")
cantReg  = request("length")
ordenCol = request("order[0][column]")
ordenDir = request("order[0][dir]")
filtro   = request("search[value]")
 

if ordenCol = "0" or ordenCol = "" then
	sql_order = " ORDER BY s.estadoid desc" ' & UCase(ordenDir)
elseif  ordenCol = "1" then
	sql_order = " ORDER BY s.id " & UCase(ordenDir)	
elseif  ordenCol = "2" then
	sql_order = " ORDER BY s.cantidad " & UCase(ordenDir)	
elseif  ordenCol = "3" then
	sql_order = " ORDER BY s.d_map_ad_address " & UCase(ordenDir)	
elseif  ordenCol = "4" then
	sql_order = " ORDER BY s.d_map_ad_address_det " & UCase(ordenDir)	
elseif  ordenCol = "5" then
	sql_order = " ORDER BY s.d_nombre " & UCase(ordenDir)	
elseif  ordenCol = "6" then
	sql_order = " ORDER BY telefono1 " & UCase(ordenDir)	
elseif  ordenCol = "7" then
	sql_order = " ORDER BY asignado " & UCase(ordenDir)	
elseif  ordenCol = "8" then
	sql_order = " ORDER BY estado " & UCase(ordenDir)	
elseif  ordenCol = "9" then
	sql_order = " ORDER BY nombre_cartera " & UCase(ordenDir)	
end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios_Recupero s  where 1=1 "
if session("REC_Modo") = 1 then sSqlFiltro = sSqlFiltro &  " and s.estadoid in (1)   "
if session("REC_Modo") = 4 then sSqlFiltro = sSqlFiltro &  " and s.estadoid in (2)   "
if session("REC_Modo") = 2 then sSqlFiltro = sSqlFiltro &  " and s.estadoid in (3)   "
if session("REC_Modo") = 3 then sSqlFiltro = sSqlFiltro &  " and s.estadoid in (4)   " 

'''FILTROS'''
if session("REC_FIL_NroGuia")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.guia like '%" &   session("REC_FIL_NroGuia") & "%'   ) "
'if session("REC_FIL_Sucursal")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.sucursal like '%" &   session("REC_FIL_Sucursal") & "%') "
if session("REC_FIL_Destinatario")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.d_nombre like '%" &   session("REC_FIL_Destinatario") & "%') "
if session("REC_FIL_Estado")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.estado like '" &   session("REC_FIL_Estado") & "%') "
'if session("REC_FIL_FechaCarga") <>"" then sSqlFiltro = sSqlFiltro &  " and (s.fechaCargaInt = " &   session("REC_FIL_FechaCarga") & ") "
'if session("REC_FIL_FechaFinalizado") <>"" then sSqlFiltro = sSqlFiltro &  " and (s.fechaRetiradoInt = " &   session("REC_FIL_FechaFinalizado") & ") "
'''FILTROS'''


if not session("Cliente_Master")  then
	sSqlFiltro = sSqlFiltro &  " and s.usuarioID=" & session("usuarioID")  & " "
end if
if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and (   (s.nombre_cartera like '%" & filtro & "%') or (s.guia like '%" & filtro & "%') or  (s.d_map_ad_address like '%" & filtro & "%')  or  (s.d_map_ad_address_det like '%" & filtro & "%')  or (s.asignado like '%" & filtro & "%')or (s.estado like '%" & filtro & "%')  ) "
end if


set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("REC_Reporte") = "SELECT * FROM  Lista_Envios_Recupero s  where 1=1 " & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios_Recupero s  where 1=1 " & sSqlFiltro
sSql = sSql & ")s "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize 
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  

'''''''''''''''''''''''''''''''''''''''
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1 



Do While Not RS.EOF

	cant_Reg = cant_Reg +  1
	
	'r_direccion = "<font color=green>" & rs("r_map_ad_address") & "</font><br><font color=blue>"  & rs("d_map_ad_address") & "</font>"
	
	if rs("d_map_ad_address")<>"" then
		r_direccion = replace(	rs("d_map_ad_address") , "'", "")
		r_direccion = replace(	rs("d_map_ad_address") , """", "")
		r_direccion = replace(	rs("d_map_ad_address") , "\", " ")
	else
		r_direccion = ""
	end if
	
	r_direccion = "<font color=blue>"  & r_direccion & "</font>"
	r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
	
	d_map_ad_address_det =   replace( rs("d_map_ad_address_det"), "'", "")
	d_nombre =  replace(rs("d_nombre"), "'", "")
	 
	if  not session("Cliente_Master") then 
	 
		if rs("estadoID")  = 2 then difRet = "<button type=submit class=btn btn-info>Retirado</button>" 
	end if
	
	str_Data = str_Data & "[" & rs("ID") & ",'<strong>" & rs("guia") & "</strong>','" & rs("cantidad")  & "','" & r_direccion & "','" &  d_map_ad_address_det & "','" & d_nombre &  "','" & rs("telefono1") & "','" & r_asignado & "','" & rs("estado") & "','" & rs("nombre_cartera")  & "','" & rs("id") & "','Borrar','" & rs("id") & "']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

 
response.write replace(str_response,"'","""")


%>
