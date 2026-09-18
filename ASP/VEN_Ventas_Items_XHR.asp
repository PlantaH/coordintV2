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
	sql_order = " ORDER BY ct.id " ' & UCase(ordenDir)
elseif  ordenCol = "1" then
	sql_order = " ORDER BY ct.id " & UCase(ordenDir)
elseif  ordenCol = "2" then
	sql_order = " ORDER BY ct.id " & UCase(ordenDir)		
end if

''''''CANTIDAD DE REGISTROS NECESARIOS PARA LA PAGINACION
sSql = "SELECT COUNT(*) as cant from Ventas_Items_Lista ct where ct.ventaID=" & session("VentaID_Work")
if filtro <> "" then
	sSqlFiltro =  " "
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
 
sSql = "SELECT ct.*  FROM Ventas_Items_Lista ct where ct.ventaID=" & session("VentaID_Work")
sSql = sSql & sSqlFiltro
sSql = sSql & sql_order & " "
if start<>0 then sSql = sSql & "OFFSET " & (pageNum-1)*pageSize & " ROWS FETCH NEXT " & pageSize & " ROWS ONLY "  
'''''''''''''''''''''''''''''''''''''''

Set RS = Server.CreateObject("ADODB.Recordset")
RS.Open sSql, Conn,3,1



Do While Not RS.EOF

	cant_Reg = cant_Reg + 1
		
	str_Data = str_Data & "[" & rs("ID") & ",'" & rs("foto") & "','" & rs("producto") & "','" & rs("CODBARRAS") & "','" & rs("SKU") & "','" & rs("cantidad") & "','" & replace(formatNumber(rs("precio"),2),",","") & "'," & replace(formatNumber(rs("descuento"),2),",","") & "," & replace(formatNumber(rs("precioreal"),2),",","") & "," & replace(formatNumber(rs("precioreal")*rs("cantidad"),2),",","") & ",'Borrar']"
		
	RS.MoveNext
	if Not RS.EOF then str_Data = str_Data & ", "			
Loop	

set rs = nothing

str_response = "{'draw':" & draw & ",'recordsTotal':" & recordsTotal & ",'recordsFiltered':" & recordsTotal  & ",'data':[" & str_Data &"]}"


conn.close
set conn = nothing

response.write replace(str_response,"'","""")


%>