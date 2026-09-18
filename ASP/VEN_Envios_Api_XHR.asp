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
	sql_order = " ORDER BY id desc" ' & UCase(ordenDir)
elseif  ordenCol = "1" then
	sql_order = " ORDER BY s.codSeg " & UCase(ordenDir)	
elseif  ordenCol = "2" then
	sql_order = " ORDER BY s.loteid " & UCase(ordenDir)	
elseif  ordenCol = "3" then
	sql_order = " ORDER BY fechaControl " & UCase(ordenDir)	
elseif  ordenCol = "4" then
	sql_order = " ORDER BY s.d_map_ad_address " & UCase(ordenDir)	
elseif  ordenCol = "5" then
	sql_order = " ORDER BY s.d_nombre " & UCase(ordenDir)	
elseif  ordenCol = "6" then
	sql_order = " ORDER BY asignado " & UCase(ordenDir)	
elseif  ordenCol = "7" then
	sql_order = " ORDER BY estado " & UCase(ordenDir)	
elseif  ordenCol = "8" then
	sql_order = " ORDER BY fechaEntrega " & UCase(ordenDir)	
elseif  ordenCol = "9" then
	sql_order = " ORDER BY diferencia " & UCase(ordenDir)	
elseif  ordenCol = "10" then
	sql_order = " ORDER BY s.cierreID " & UCase(ordenDir)	
end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant FROM  v_Solicitudes_API s  where s.exportado=0 and s.ConProblema=" & session("API_ConProblemas") & " " 

if session("API_TipoEnv")<>"00" and session("API_TipoEnv")<>"DEB" then sSqlFiltro = sSqlFiltro & " and s.campo1='INFOLESS" & session("API_TipoEnv") & "'" 
if session("API_TipoEnv")<>"00" and session("API_TipoEnv")="DEB" then sSqlFiltro = sSqlFiltro & " and s.campo1='PLA01'" 

if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and ( (s.tipoEn like '%" & filtro & "%') or (s.dir_comentarios like '%" & filtro & "%')   or (s.dir_calle like '%" & filtro & "%') or (s.dir_codigpostal like '%" & filtro & "%') or (s.dir_ciudad like '%" & filtro & "%') or  (s.dir_provincia like '%" & filtro & "%') or  (s.dir_barrio like '%" & filtro & "%')    or (s.Guia_Numero like '%" & filtro & "%') or (s.d_nombre like '%" & filtro & "%')     ) "
end if

'''FILTROS'''
if session("VEN_FIL_NroGuia_CP")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.guia like '%" &   session("VEN_FIL_NroGuia_CP") & "%' or s.codSeg like '%" &   session("VEN_FIL_NroGuia_CP") & "%'  ) "
if session("VEN_FIL_Destinatario_CP")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.d_nombre like '%" &   session("VEN_FIL_Destinatario_CP") & "%') "
if session("VEN_FIL_Direccion_CP")<>"" then sSqlFiltro = sSqlFiltro &  " and ( (s.dir_calle like '%" &   session("VEN_FIL_Direccion_CP") & "%') or  (s.dir_ciudad like '%" &   session("VEN_FIL_Direccion_CP") & "%') or  (s.dir_provincia like '%" &   session("VEN_FIL_Direccion_CP") & "%') or  (s.dir_barrio like '%" &   session("VEN_FIL_Direccion_CP") & "%') ) "
if session("VEN_FIL_FechaCarga_CP")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.fechaCarga = '" &   session("VEN_FIL_FechaCarga_CP") & "') "
if session("VEN_FIL_Codigo_CP")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.codseg = '" &   session("VEN_FIL_Codigo_CP") & "') "
 
if session("VEN_FIL_Pack_CP")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.tipoEn = '" &   session("VEN_FIL_Pack_CP") & "') "
'''FILTROS'''


set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("VEN_Reporte") = "SELECT * FROM  v_Solicitudes_API s  where s.exportado=0  " & sSqlFiltro 
session("VEN_IMPRIMIR") = "SELECT * FROM  v_Solicitudes_API s  where s.exportado=0  " & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *  FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   v_Solicitudes_API s  where s.exportado=0 and s.ConProblema=" & session("API_ConProblemas") & sSqlFiltro
sSql = sSql & ")s "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize 
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  
session("SQL_Last") = sSql 
'''''''''''''''''''''''''''''''''''''''
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	'r_direccion = replace(	rs("d_map_ad_address") , "'", "")
	'r_direccion = replace(	rs("d_map_ad_address") , """", "")
	
	r_direccion = replace(	rs("dir_barrio") & " " & rs("dir_ciudad") & " " & rs("dir_provincia") , "'", "")
	r_direccion = replace(	r_direccion , """", "")
	
	r_direccion2 = replace(	rs("dir_comentarios") , "'", "")
	r_direccion2 = replace(	rs("dir_comentarios") , "\", " ")
	r_direccion2 = replace(	r_direccion2 , """", "")
	
	r_direccion = "<font color=blue>"  & r_direccion & " <br />" &  r_direccion2 & "</font>"
	r_asignado = ""
	
	sucursal = rs("campo21") '18
	if len(sucursal) = 9 then sucursal = Mid(sucursal,4,5)
	str_Data = str_Data & "[" & rs("ID") & ",'" & "<strong>" & rs("Guia_Numero") & "<br><font color=red>" & rs("tipoEn") & "</font></strong><br>" &  rs("codSeg") & "','" &  sucursal & "','" & rs("fechaCarga") & "','" & rs("dir_calle") & " " & rs("dir_numero") & "','" & rs("dir_piso") & "','" & rs("dir_codigpostal") & "','" & r_direccion &  "','" & rs("d_nombre") & "','Borrar','Pasar']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

 

response.write replace(str_response,"'","""")


%>
