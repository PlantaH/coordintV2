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
if  session("draw")=1 then ordenDir = "desc"
filtro   = request("search[value]")
 

if ordenCol = "0" or ordenCol = "1" or ordenCol = "" then
	sql_order = " ORDER BY id  "  & UCase(ordenDir)
 	
end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios_Santander s  where 1=1 " 

if session("VEN_Modo")  = "1" then sSqlFiltro = " and Exportado=0 " 
if session("VEN_Modo")  = "2" then sSqlFiltro = " and Exportado=1 " 

 
if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and ( (s.codSeg like '%" & filtro & "%') or (s.solicitante like '%" & filtro & "%')   or (s.estado like '%" & filtro & "%')  ) "
end if



'''FILTROS'''
if session("VEN_FIL_NroGuia")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.id like '%" &   session("VEN_FIL_NroGuia") & "%' or s.codSeg like '%" &   session("VEN_FIL_NroGuia") & "%'  ) "
if session("VEN_FIL_Destinatario")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.solicitante like '%" &   session("VEN_FIL_Destinatario") & "%') "
if session("VEN_FIL_Estado")<>"" then sSqlFiltro = sSqlFiltro &  " and (s.estado like '" &   session("VEN_FIL_Estado") & "%') "
if session("VEN_FIL_FechaDesde") <>"" then sSqlFiltro = sSqlFiltro &  " and (s.Fecha_RetiroInt >= " &   session("VEN_FIL_FechaDesde") & ") "
if session("VEN_FIL_FechaHasta") <>"" then sSqlFiltro = sSqlFiltro &  " and (s.Fecha_RetiroInt <= " &   session("VEN_FIL_FechaHasta") & ") "
'''FILTROS'''



set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("SAN_Reporte") = "SELECT * FROM  Lista_Envios_Santander s  where 1=1  " & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios_Santander s  where 1=1  " & sSqlFiltro
sSql = sSql & ")s "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize 
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "
 
session("SQL_Last") = sSql 
'''''''''''''''''''''''''''''''''''''''
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	
	 
	r_asignado = "<font color=green>"  & rs("asignado") & "</font>"
	estado = rs("estado")
	if rs("Historico") then estado = estado & " - Finalizado"
	
	DireccionRetiro = replace(rs("DireccionRetiro"),"'"," " )
	Otra_Direccion_Retiro =  replace(rs("Otra_Direccion_Retiro") ,"'"," " )
	Direccion_Intermedia1 =  replace(rs("Direccion_Intermedia1"),"'"," " )
	DireccionEntrega =  replace(rs("DireccionEntrega")  ,"'"," " )
	Direccion_Retorno = replace(rs("Direccion_Retorno")  ,"'"," " )
	
 	str_Data = str_Data & "[" & rs("ID") & ",'<strong>" & rs("ID") & "</strong>','" & rs("Fecha_Retiro") & "','" & rs("Horario_Retiro") & "','" & estado  & "','" & r_asignado & "','" & rs("Solicitante") & "<br>" & rs("Otro_Solicitante") & "','" & rs("direccionSolicitante") & "','" & rs("Otro_Solicitante_Direcc_Solicitante") & "','" & rs("Nivel_Urgencia") & "','" & DireccionRetiro & "','" & Otra_Direccion_Retiro & "','" & Direccion_Intermedia1 & "','" & DireccionEntrega & "','" & rs("Horario_Entrega") & "','" & Direccion_Retorno & "','" & rs("Acuse_Recepcion") & "','" & rs("Debe_retornar_con") & "','" & rs("sector") & "','" & rs("precio") & "','" & rs("demora") & "']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing
 
response.write replace(str_response,"'","""")


%>
