<!-- #include file="../includes/conn.asp" -->
<%
response.ContentType = "application/json; charset=utf-8"

set ht=conn.execute("select h.HotelID as id,(h.Nombre+ ' - ' +h.Ciudad + ' - ' + h.direccion) as nombre from Hoteles h where h.Habilitado=1 and h.paisID<>"&session("Cliente_PaisID")&" and h.PaisID="&request("pId")&" order by h.Nombre")

a = GetJsonFromRs(ht,"")

response.write a
%>
