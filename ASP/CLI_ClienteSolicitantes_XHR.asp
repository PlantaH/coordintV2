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

col1 = request("columns[1][search][value]")
col2 = request("columns[2][search][value]")
col3 = request("columns[3][search][value]")
col4 = ucase(request("columns[4][search][value]"))

if ordenCol = "0" or ordenCol = "" then
	sql_order = " ORDER BY ID " ' & UCase(ordenDir)
elseif  ordenCol = "1" then
	sql_order = " ORDER BY isnull(Nombre,ID) " & UCase(ordenDir)
elseif  ordenCol = "2" then
	sql_order = " ORDER BY email " & UCase(ordenDir)
elseif  ordenCol = "3" then
	sql_order = " ORDER BY telefono " & UCase(ordenDir)
elseif  ordenCol = "4" then
	sql_order = " ORDER BY Habilitado " & UCase(ordenDir)
	
end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant FROM  Cliente_Solicitantes s  where habilitado=1 "
if filtro <> "" then
	sSqlFiltro =  "  and ( (s.Apellido like '%" & filtro & "%') or (s.Nombre like '%" & filtro & "%') ) "
end if

if col1<>"" then sSqlFiltro =  sSqlFiltro & "  and ( (Apellido like '%" & col1 & "%') or (Nombre like '%" & col1 & "%') ) " 
if col2<>"" then sSqlFiltro =  sSqlFiltro & "  and ( (email like '%" & col2 & "%')  ) " 
if col3<>"" then sSqlFiltro =  sSqlFiltro & "  and ( (telefono like '%" & col3 & "%')  ) " 
if col4="SI" or col4="S"  then sSqlFiltro =  sSqlFiltro & "  and ( (habilitado=1) ) " 
if col4="NO" or col4="N"  then sSqlFiltro =  sSqlFiltro & "  and ( (habilitado=0) ) " 
set rC = conn.execute(sSql & sSqlFiltro )
recordsTotal = rC("cant")
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
 
pageSize = cantReg

if start = 0 then	
	pageNum = 1
else
	pageNum = (start/cantReg) + 1
end if

sSql= "SELECT * FROM "
sSql = sSql & "("
sSql = sSql & "SELECT    *, ROW_NUMBER() OVER (" & sql_order & ") AS Seq FROM   Cliente_Solicitantes   where habilitado=1   " & sSqlFiltro
sSql = sSql & ")t "
'sSql = sSql & "WHERE Seq BETWEEN " & (pageNum-1)*pageSize & " AND " & pageSize
sSql = sSql & sql_order & " OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  
'''''''''''''''''''''''''''''''''''''''

session("CLI_SSQL") = sSql
 
Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
	
	Habilitado = "No"
	if rs("Habilitado") then Habilitado = "Si"
	
	str_Data = str_Data & "[" & rs("ID") & ",'" & rs("Nombre") & " " & rs("apellido")  & "','" & rs("email") &  "','" & rs("telefono") & "','" &  Habilitado & "','Borrar']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

response.write replace(str_response,"'","""")


%>
