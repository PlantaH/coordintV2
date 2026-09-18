<!-- #include file="includes/conn.asp" -->
<%

if request("m")="1" then
	CantidadTN = 0
	set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Santander where NuevoRegistro=0")
	if not rCan.eof then CantidadTN = rCan("cantidad")
	'if CantidadTN>0 then  conn.execute("update  Solicitudes_Santander set NuevoRegistro=1 where NuevoRegistro=0")
	set rCan = nothing

	response.write CantidadTN
end if

if request("m")="2" then
	CantidadTN = 0
	set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Santander where EstadoID=1")
	if not rCan.eof then CantidadTN = rCan("cantidad")
	'if CantidadTN>0 then  conn.execute("update  Solicitudes_Santander set NuevoRegistro=1 where NuevoRegistro=0")
	set rCan = nothing

	response.write CantidadTN
end if

if request("m")="3" then
	CantidadTN = 0
	set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Cliente where EstadoID=1")
	if not rCan.eof then CantidadTN = rCan("cantidad")
	'if CantidadTN>0 then  conn.execute("update  Solicitudes_Santander set NuevoRegistro=1 where NuevoRegistro=0")
	set rCan = nothing

	response.write CantidadTN
end if

if request("m")="4" then
	CantidadTN = 0
	set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Cliente where EstadoID=1")
	if not rCan.eof then CantidadTN = rCan("cantidad")
	'if CantidadTN>0 then  conn.execute("update  Solicitudes_Santander set NuevoRegistro=1 where NuevoRegistro=0")
	set rCan = nothing

	response.write CantidadTN
end if

if request("m")="5" then
	CantidadTN = 0
	set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Canceladas s  where s.borrado=0 and s.tabla='Solicitudes'")
	if not rCan.eof then CantidadTN = rCan("cantidad")
	'if CantidadTN>0 then  conn.execute("update  Solicitudes_Santander set NuevoRegistro=1 where NuevoRegistro=0")
	set rCan = nothing

	response.write CantidadTN
end if
%>