<!-- #include file="includes/conn.asp" -->

<%
set mo=conn.execute("select * from monedas mo inner join paises pa on pa.MonedaID = mo.id where pa.PaisID="&request("PaisID")&" and mo.PermitePago=1 order by mo.Moneda")

if not mo.eof then
	response.write "<option value=""2"" >USD</option>"
	while not mo.eof
		Response.Write "<option value="""&mo("ID")&""" >"&mo("Moneda")&"</option>"
	mo.movenext
	wend
else
	response.write "<option value=""2"" >USD</option>"
end if
 
%>