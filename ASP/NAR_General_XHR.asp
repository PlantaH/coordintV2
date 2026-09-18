<%
response.ContentType = "application/json; charset=iso-8859-1"
str_Data = ""

if session("VEN_FIL_Estado_G")<>"" or session("VEN_FIL_Codigo_G")<>"" or session("VEN_FIL_NroGuia_G")<>"" or session("VEN_FIL_Destinatario_G")<>"" or session("VEN_FIL_Direccion_G")<>"" or session("VEN_FIL_FechaCarga_G")<>""  or session("VEN_FIL_Pack_G")<>""  then

filtroPorLog = "Filtro: "
if session("VEN_FIL_Estado_G")<>"" then filtroPorLog = filtroPorLog & " /Estado:" & session("VEN_FIL_Estado_G")
if session("VEN_FIL_Codigo_G")<>""  then filtroPorLog = filtroPorLog & " /Codigo:" & session("VEN_FIL_Codigo_G")
if session("VEN_FIL_NroGuia_G")<>"" then filtroPorLog = filtroPorLog & " /NroGuia:" & session("VEN_FIL_NroGuia_G")
if session("VEN_FIL_Destinatario_G")<>"" then filtroPorLog = filtroPorLog & " /Destinatario:" & session("VEN_FIL_Destinatario_G")
if session("VEN_FIL_Direccion_G")<>"" then filtroPorLog = filtroPorLog & " /Direccion:" & session("VEN_FIL_Direccion_G")
if session("VEN_FIL_FechaCarga_G")<>""  then filtroPorLog = filtroPorLog & " /FechaCarga:" & session("VEN_FIL_FechaCarga_G")
if session("VEN_FIL_Pack_G")<>""  then filtroPorLog = filtroPorLog & " /Pack:" & session("VEN_FIL_Pack_G")



Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open 

conn.execute("insert into LogAccesoNaranja(usuarioid,request) values(" & session("UsuarioID") & ",'" & left(filtroPorLog,500) & "')")

 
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
	sql_order = " ORDER BY s.codSeg " & UCase(ordenDir)	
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
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios_Historica s  where 1=1 " 

'''FILTROS'''
if session("VEN_FIL_NroGuia_G")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.guia like '%" &   session("VEN_FIL_NroGuia_G") & "%' or s.codSeg like '%" &   session("VEN_FIL_NroGuia_G") & "%'  ) "
if session("VEN_FIL_Destinatario_G")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.d_nombre like '%" &   session("VEN_FIL_Destinatario_G") & "%') "
if session("VEN_FIL_Direccion_G")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.d_map_ad_address like '%" &   session("VEN_FIL_Direccion_G") & "%') "
if session("VEN_FIL_FechaCarga_G")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.fechaCarga = '" &   session("VEN_FIL_FechaCarga_G") & "') "
if session("VEN_FIL_Codigo_G")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.codseg_Empresar = '" &   session("VEN_FIL_Codigo_G") & "') "
 
if session("VEN_FIL_Pack_G")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.tipoEnvio = '" &   session("VEN_FIL_Pack_G") & "') "
if session("VEN_FIL_Estado_G")<>"" then sSqlFiltro = sSqlFiltro &  " and ( (s.estado like '" &   session("VEN_FIL_Estado_G") & "%') or (s.motivoNo like '%" &   session("VEN_FIL_Estado_G") & "%') ) "
'''FILTROS'''

if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and ((s.tipoEnvio like '%" & filtro & "%') or (s.sucursal like '%" & filtro & "%') or (s.guia like '%" & filtro & "%') or  (s.cierre like '%" & filtro & "%') or (s.id like '%" & filtro & "%') or (s.codSeg like '%" & filtro & "%') or (s.r_nombre like '%" & filtro & "%') or (s.d_nombre like '%" & filtro & "%') or (s.asignado like '%" & filtro & "%')or (s.estado like '%" & filtro & "%')  ) "
end if


set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("VEN_Reporte") = "SELECT * FROM  Lista_Envios_Historica s  where 1=1 " & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios_Historica s  where 1=1 " & sSqlFiltro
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
	r_direccion = "<font color=blue>"  & rs("d_map_ad_address") & "</font>"
	r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
	str_Data = str_Data & "[" & rs("ID") & ",'" & rs("codseg_Empresar")&"-<br><strong>" & rs("guia") & "<br><font color=red>" & rs("tipoEnvio") & "</font></strong>','" & rs("loteid") &" / " & rs("sucursal") & "','" & rs("fechaCarga") & "','" & r_direccion &  "','" & rs("d_nombre") & "','" & r_asignado & "','" & rs("estado")  & " <b>" & rs("motivoNo") & "</b>','" & rs("fechaEntrega") & "','" & rs("diferencia") & "','" & rs("cierre") & "','Borrar','" & rs("repetidas") & "']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

else
	str_response = "{'draw':0,'recordsTotal':0,'recordsFiltered':0,'data':[" & str_Data &"]}"
end if

response.write replace(str_response,"'","""")


%>
