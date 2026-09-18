<%
response.ContentType = "charset=iso-8859-1"
response.buffer = true

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

ID =    request("id")
lat =    request("lat")
lng =    request("lng")


 
 
 conn.execute("update  solicitudes set d_map_ad_lat='" & lat & "', d_map_ad_lng='" & lng & "'  where ID=" & ID)

 response.write "ok"


conn.close
set conn = nothing%>