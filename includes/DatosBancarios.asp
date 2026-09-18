<!-- #include file="conn.asp" -->
<%set rsDat = conn.execute("select * from DatosBancarios")
if not rsDat.eof then

	response.write rsDat("Datos")
	
end if%>