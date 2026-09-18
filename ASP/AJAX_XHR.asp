<%
response.ContentType = "application/json; charset=iso-8859-1"
str_Data = ""
 
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open 
 
''''''''''''''''''''''''''''''''''''''
if request("f") = "1" then
	conn.execute("update banners set habilitado= 1 ^ Habilitado where id=" & request("ID"))
end if
''''''''''''''''''''''''''''''''''''''

''''''''''''''''''''''''''''''''''''''
if request("f") = "2" then
	conn.execute("update bannersmobile set habilitado= 1 ^ Habilitado where id=" & request("ID"))
end if
''''''''''''''''''''''''''''''''''''''
conn.close
set conn = nothing

response.write "ok"


%>