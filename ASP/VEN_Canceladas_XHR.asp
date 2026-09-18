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
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios s inner join Solicitudes_Canceladas sc on sc.codSeg_empresar=s.codSeg_empresar where 1=1 "
sSqlFiltro = sSqlFiltro &  " and sc.borrado=0  and sc.tabla='Solicitudes' "
 
 
 
set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("VEN_Reporte") = "SELECT s.* FROM  Lista_Envios s inner join Solicitudes_Canceladas sc on sc.codSeg_empresar=s.codSeg_empresar where 1=1 " & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT  sc.ID as canceladaID,  s.*, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios s inner join Solicitudes_Canceladas sc on sc.codSeg_empresar=s.codSeg_empresar where 1=1 " & sSqlFiltro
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
	
	r_direccion = "<font color=blue>"  & r_direccion & "</font>"
	r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
	
	difRet = rs("diferencia")
	if  not session("Cliente_Master") then 
		difRet = ""
		if rs("estadoID")  = 2 then difRet = "<button type=submit class=btn btn-info>Retirado</button>" 
	end if
	
	str_Data = str_Data & "[" & rs("ID") & ",'" & rs("codSeg_empresar")&"-<br><strong>" & rs("guia") & "<br><font color=red>" & rs("tipoEnvio") & "</font></strong>','" & rs("loteid") &" / " & sucursal & "','" & rs("fechaCarga") & "','" & r_direccion &  "','" & rs("d_nombre") & "','" & r_asignado & "','" & rs("estado") & "','" & rs("fechaEntrega") & "','" & difRet & "','" & rs("cierre") & "','Borrar','" & rs("canceladaID") & "','repetidas']"
		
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
