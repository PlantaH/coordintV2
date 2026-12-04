<!-- #include file="includes/totp.asp" -->
<!-- #include file="includes/recordar.asp" -->
<%

empresa_logo = session("empresa_logo")

' Borra el "mantener sesión iniciada" de este navegador
Set connLogout = Server.CreateObject("ADODB.Connection")
connLogout.ConnectionString = Application("String")
connLogout.open
REC_Borrar connLogout
connLogout.close : Set connLogout = Nothing

session.Contents.RemoveAll()


session("ClienteID") = session.SessionID*-1	
session("HotelID") = session.SessionID*-1	
session.timeout = 60*2

session("SessionID") =  session.SessionID
session("TripPlannerID") = 0
	
if empresa_logo = "telecom.png" then  
	Response.Redirect "login_telecom/"
elseif empresa_logo = "santander.png" then  
	Response.Redirect "login_santander/"
else
	Response.Redirect "login/"
end if
%>