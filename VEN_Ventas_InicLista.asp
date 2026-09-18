<%
session("VEN_Modo") = ""
session("VEN_EstadoID_Lista") = ""
session("VEN_EstadoTrackID_Lista") = ""

if request("mod")="" then session("VEN_Modo") = ""
if request("mod")="1" then session("VEN_EstadoID_Lista") = "3"
if request("mod")="2" then session("VEN_EstadoID_Lista") = "1"
if request("mod")="3" then session("VEN_EstadoID_Lista") = "2"

if request("estTrack")<>"" then session("VEN_EstadoTrackID_Lista") = request("estTrack")

response.redirect "ventasdash/"
%>

