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
	sql_order = " ORDER BY usuarioID " ' & UCase(ordenDir)
elseif  ordenCol = "1" then
	sql_order = " ORDER BY nombre " & UCase(ordenDir)
elseif  ordenCol = "2" then
	sql_order = " ORDER BY email " & UCase(ordenDir)
elseif  ordenCol = "3" then
	sql_order = " ORDER BY empresa " & UCase(ordenDir)	
elseif  ordenCol = "4" then
	sql_order = " ORDER BY estado " & UCase(ordenDir)		
end if
 
''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant from usuarios where borrado=0 and usuarioID<>1067 "
if filtro <> "" then
	sSqlFiltro =  " and  ( ( empresa like '%" & filtro & "%') or ( nombre like '%" & filtro & "%') or  ( apellido like '%" & filtro & "%') or  ( email like '%" & filtro & "%')  or  ( empresa like '%" & filtro & "%') ) "
end if
set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
 
pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if 

sSql= "SELECT *   FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   usuarios s  where s.borrado=0 and s.usuarioID<>1067  " & sSqlFiltro
sSql = sSql & ") s "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize 
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "   
'''''''''''''''''''''''''''''''''''''''

Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	
	habilitado = "No"
	if rs("estado") then habilitado = "Si"
	
	str_Data = str_Data & "[" & rs("usuarioID") & ",'[" & rs("usuarioID") & "] - " & rs("nombre") & " " & rs("apellido")  & "','" & rs("email") & "','" & rs("empresa") & "','" &  habilitado & "','Permisos','Borrar']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

response.write replace(str_response,"'","""")


%>