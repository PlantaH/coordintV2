<%
response.ContentType = "application/json; charset=iso-8859-1"
str_Data = ""

if  session("VEN_Modo") <> 4 or (session("VEN_Modo") = 4 and session("VEN_FIL_Cierre") <>"" ) then
 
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
	sql_order = " ORDER BY fechaCarga desc" ' & UCase(ordenDir)
elseif  ordenCol = "1" then
	sql_order = " ORDER BY s.guia " & UCase(ordenDir)	
elseif  ordenCol = "2" then
	sql_order = " ORDER BY s.loteid " & UCase(ordenDir)	
elseif  ordenCol = "3" then
	sql_order = " ORDER BY fechaCarga " & UCase(ordenDir)	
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
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios s  where 1=1 "
if session("VEN_Modo") = 1 then sSqlFiltro = sSqlFiltro &  " and s.historico = 0 and s.exportado=0 and s.cierreID=0 "
if session("VEN_Modo") = 2 then sSqlFiltro = sSqlFiltro &  " and s.historico = 1 and s.exportado=0 and s.cierreID=0 "
if session("VEN_Modo") = 3 then sSqlFiltro = sSqlFiltro &  " and s.exportado=1 and s.cierreID in (select ID from Cierres where periodo=left(convert(varchar,getdate(),112),6))" 'and s.cierreID=0 "
if session("VEN_Modo") = 4 then sSqlFiltro = sSqlFiltro &  " and s.cierre= " & session("VEN_FIL_Cierre")
if session("VEN_Modo") = 22 then sSqlFiltro = sSqlFiltro &  " and s.historico = 1 and s.exportado=0 and s.cierreID=0 and estadoID=5 "

if session("VEN_Modo") = 100 then sSqlFiltro = sSqlFiltro &  " and s.historico = 0 and s.exportado=0 and s.cierreID=0 and s.estadoid=2 "
if session("VEN_Modo") = 200 then sSqlFiltro = sSqlFiltro &  " and s.historico = 0 and s.exportado=0 and s.cierreID=0 and s.estadoid=3 "

'''FILTROS'''
if session("VEN_FIL_NroGuia")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.guia like '%" &   session("VEN_FIL_NroGuia") & "%' or s.codSeg like '%" &   session("VEN_FIL_NroGuia") & "%'  ) "
if session("VEN_FIL_Sucursal")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.sucursal like '%" &   session("VEN_FIL_Sucursal") & "%') "
if session("VEN_FIL_Destinatario")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.d_nombre like '%" &   session("VEN_FIL_Destinatario") & "%') "
if session("VEN_FIL_Estado")<>"" then sSqlFiltro = sSqlFiltro &  " and ( (s.estado like '" &   session("VEN_FIL_Estado") & "%') or (s.motivoNo like '%" &   session("VEN_FIL_Estado") & "%') ) "
if session("VEN_FIL_FechaCarga") <>"" then sSqlFiltro = sSqlFiltro &  " and (s.fechaCargaInt = " &   session("VEN_FIL_FechaCarga") & ") "
if session("VEN_FIL_FechaFinalizado") <>"" then sSqlFiltro = sSqlFiltro &  " and (s.fechaEntregaInt = " &   session("VEN_FIL_FechaFinalizado") & ") "
'''FILTROS'''


if not session("Cliente_Master")  then
	sSqlFiltro = sSqlFiltro &  " and s.usuarioID=" & session("usuarioID")  & " "
end if
if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and ((s.tipoEnvio like '%" & filtro & "%') or (s.sucursal like '%" & filtro & "%') or (s.guia like '%" & filtro & "%') or  (s.cierre like '%" & filtro & "%') or (s.id like '%" & filtro & "%') or (s.codSeg_empresar like '%" & filtro & "%') or (s.r_nombre like '%" & filtro & "%') or (s.d_nombre like '%" & filtro & "%') or (s.asignado like '%" & filtro & "%')or (s.estado like '%" & filtro & "%')  ) "
end if
 
set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("VEN_Reporte") = "SELECT * FROM  Lista_Envios s  where 1=1 " & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios s  where 1=1 " & sSqlFiltro
sSql = sSql & ")s "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize 
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  
session("SQL_Last") = sSql 
'''''''''''''''''''''''''''''''''''''''
  
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	
	'r_direccion = "<font color=green>" & rs("r_map_ad_address") & "</font><br><font color=blue>"  & rs("d_map_ad_address") & "</font>"
	
	r_direccion = replace(	rs("d_map_ad_address") , "'", "")
	r_direccion = replace(	rs("d_map_ad_address") , """", "")
	r_direccion = replace(	rs("d_map_ad_address") , "\", " ")
	 
	sucursal = rs("Sucursal")
	if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4)
	
	'r_direccion = "<font color=blue>"  & r_direccion & "</font>"
	'r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
	
	difRet = rs("diferencia")
	if  not session("Cliente_Master") then 
		difRet = ""
		if rs("estadoID")  = 2 then difRet = "<button type=submit class=btn btn-info>Retirado</button>" 
	end if
	
	d_nombre = ucase(rs("d_nombre"))
	d_nombre = replace(	d_nombre , "'", "")
	d_nombre = replace(	d_nombre , """", "")
	
	str_Data = str_Data & "[" & rs("ID") & ",'"   & rs("guia")   & "','"   & sucursal & "','" & rs("fechaCarga") & "','" & ucase(r_direccion) &  "','" & d_nombre & "','" & r_asignado & "','" & rs("estado") & " <b>" & rs("motivoNo") & "</b>','" & rs("fechaEntrega") & "','" & difRet & "','" & rs("cierre") & "','Borrar','" & rs("repetidas") & "','repetidas']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

else
	str_response = "{'draw':" & session("draw") & ",'recordsTotal':0,'recordsFiltered':0,'data':[]}"
end if
response.write replace(str_response,"'","""")


%>
