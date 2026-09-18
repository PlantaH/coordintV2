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
 
estadoID = "2"

if session("TEC_Modo") = "200" then estadoID = "3" 
if session("TEC_Modo") = "1200" then estadoID = "12" 
if session("TEC_Modo") = "300" then 
	estadoID = "4,5" 
end if
if ordenCol = "0" or ordenCol = "" then
	sql_order = " ORDER BY fechaCarga desc" ' & UCase(ordenDir)
 	
end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant FROM  Lista_Envios_Cliente s  where s.historico=0 and s.estadoID in(" & estadoID & ") and s.usuarioID=" & session("usuarioID")  & " " 
 

 
if filtro <> "" then
	sSqlFiltro = sSqlFiltro & "  and ( (s.codSeg like '%" & filtro & "%') or (s.solicitante like '%" & filtro & "%')   or (s.estado like '%" & filtro & "%')  ) "
end if


set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
session("TEC_Reporte") = "SELECT * FROM  Lista_Envios_Cliente s  where s.historico=0 and s.estadoID in (" & estadoID & ") and s.usuarioID=" & session("usuarioID")  & " "  & sSqlFiltro 

pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if
 
sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Lista_Envios_Cliente s  where s.historico=0 and s.estadoID in(" & estadoID & ") and s.usuarioID=" & session("usuarioID")  & " "  & sSqlFiltro
sSql = sSql & ")s "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize 
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  
session("SQL_Last") = sSql 
'''''''''''''''''''''''''''''''''''''''
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	
	 if  not session("Cliente_Master") then 
		difRet = ""
		if rs("estadoID")  = 2 then difRet = "<button type=submit class=btn btn-info>En Tramite</button>" 
		if rs("estadoID")  = 12 then difRet = "<button type=submit class=btn btn-info>Retirado</button>" 
		if rs("estadoID")  = 4 or rs("estadoID")  = 5 then difRet = "<button type=submit class=btn btn-info>Finalizado</button>"
	end if
	
	DireccionRetiro = replace(rs("DireccionRetiro"),"'"," " )
 
	
	Otra_Direccion_Retiro =  replace(rs("Otra_Direccion_Retiro") ,"'"," " )
	Direccion_Intermedia1 =  replace(rs("Direccion_Intermedia1"),"'"," " )
	Direccion_Entrega =  replace(rs("Direccion_Entrega")  ,"'"," " )
	
	set pa=conn.execute("select * from Cliente_Direcciones where ID=" & Direccion_Entrega)
	if not pa.eof then Direccion_Entrega = pa("nombre") &" - " & pa("direccion") & "(Piso:" & pa("piso") & " Depto:" & pa("departamento") & ")"
	
	Otra_Direccion_Entrega =  replace(rs("Otra_Direccion_Entrega")  ,"'"," " )
	
	str_Data = str_Data & "[" & rs("ID") & ",'" & rs("codigoID")&"','" & rs("Solicitante") & "<br>" & rs("Otro_Solicitante") & "','" & DireccionRetiro & "','" & Otra_Direccion_Retiro &  "','" & rs("Fecha_Retiro") & "','" & rs("Horario_Retiro") & "','" & Direccion_Intermedia1 & "','" & Direccion_Entrega & "','" & Otra_Direccion_Entrega & "','" & difRet & "','" & rs("codSeg") & "']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

 
response.write replace(str_response,"'","""")


%>
