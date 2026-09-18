<!-- #include file="includes/conn.asp" -->
<%

set rs = conn.execute("select Monto from Pagos where hotelid = "& session("hotelid") &" and EstadoID in (5) and Borrado=0")

Monto = 0
while not rs.eof
	Monto = Monto + rs("Monto")
rs.movenext
wend

session("Hotel_Saldo") = FormatearNumero(Monto)

Response.Write session("Hotel_Saldo")
%>