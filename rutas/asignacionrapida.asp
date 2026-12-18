<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0

conn.execute("delete from enviosbase where NroGuia='ï»¿Nro Guia'")

' Valor escaneado, saneado para las consultas SQL armadas como texto
paqueteSQL = Replace(Trim("" & request("sol_Paquete")), "'", "''")

' --- Reasignacion: guia ya asignada a otro mensajero (solo en estado Transporte o Admision) ---
reasigPendiente = false
reasigSolicitudID = 0 : reasigAnteriorID = 0
reasigGuia = "" : reasigMensajeroAnt = "" : reasigEstado = ""

' Busca donde esta la guia: Solicitudes vigente, Solicitudes finalizada o
' enviosbase ya asignada (por si no tiene Solicitud). El mensajero sale de
' Solicitudes y, si ahi esta vacio, de enviosbase.
Function asigBuscarAsignada(valor, modo)
	Dim v, guia, rB, condS, condE, sqlB
	v = Replace(Trim("" & valor), "'", "''")
	guia = v
	if modo = "REMITO" then
		guia = ""
		set rB = conn.execute("select top 1 NroGuia from enviosbase where Remito='" & v & "' order by historico, FechaAsignado desc")
		if not rB.eof then guia = Replace(Trim("" & rB("NroGuia")), "'", "''")
		set rB = nothing
		condE = "e.Remito='" & v & "'"
		if guia <> "" then
			condS = "(s.Guia_Numero='" & guia & "' or s.codSeg_Empresar='" & v & "')"
		else
			condS = "s.codSeg_Empresar='" & v & "'"
		end if
	else
		condS = "s.Guia_Numero='" & guia & "'"
		condE = "e.NroGuia='" & guia & "'"
	end if
	sqlB = "select top 1 t.SolicitudID, t.Finalizada, t.UsuarioID, t.EstadoID, t.Guia, isnull(es.Estado,'') as Estado, ltrim(rtrim(isnull(u.apellido,'') + ' ' + isnull(u.nombre,''))) as Mensajero from (" & _
		"select s.ID as SolicitudID, case when isnull(s.Historico,0)=0 then 0 else 1 end as Finalizada, " & _
		"coalesce(nullif(s.UsuarioID,0), (select top 1 e.UsuarioID from enviosbase e where e.NroGuia=s.Guia_Numero and e.historico=1 order by e.FechaAsignado desc), 0) as UsuarioID, " & _
		"isnull(s.EstadoID,0) as EstadoID, s.Guia_Numero as Guia, 1 as Orden, s.ID as Ord2 from Solicitudes s where " & condS & _
		" union all select 0, 0, isnull(e.UsuarioID,0), isnull(e.EstadoID,0), e.NroGuia, 2, 0 from enviosbase e where e.historico=1 and " & condE & _
		") t left join Estados es on es.id=t.EstadoID left join usuarios u on u.UsuarioID=t.UsuarioID order by t.Orden, t.Finalizada, t.Ord2 desc"
	set asigBuscarAsignada = conn.execute(sqlB)
End Function

Function asigEsTransporte(estadoID, estado)
	' Se puede reasignar en Transporte (EstadoID 3) o Admision
	asigEsTransporte = (CLng("0" & estadoID) = 3) or (InStr(1, "" & estado, "transporte", 1) > 0) or (InStr(1, "" & estado, "admisi", 1) > 0)
End Function

Function asigNombreUsuario(id)
	Dim rN
	asigNombreUsuario = ""
	if IsNumeric("" & id) and "" & id <> "" then
		set rN = conn.execute("select ltrim(rtrim(isnull(apellido,'') + ' ' + isnull(nombre,''))) as n from usuarios where UsuarioID=" & CLng(id))
		if not rN.eof then asigNombreUsuario = "" & rN("n")
		set rN = nothing
	end if
End Function

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="REASIGNAR" then
	if IsNumeric("" & request.form("SolicitudID")) and IsNumeric("" & request.form("UsuarioAsignado")) and IsNumeric("" & request.form("UsuarioAnteriorID")) and "" & request.form("UsuarioAsignado") <> "" and "" & request.form("SolicitudID") <> "" and "" & request.form("UsuarioAnteriorID") <> "" then
		nombreAnt = asigNombreUsuario(request.form("UsuarioAnteriorID"))
		set rR = conn.execute("exec Solicitudes_Reasignacion_Rapida " & CLng(request.form("SolicitudID")) & ",'" & Replace(Left(Trim("" & request.form("GuiaReasig")), 500), "'", "''") & "'," & CLng(request.form("UsuarioAsignado")) & "," & CLng(request.form("UsuarioAnteriorID")) & "," & CLng("0" & session("UsuarioID")))
		resReasig = ""
		if not rR.eof then resReasig = "" & rR("Resultado")
		set rR = nothing
		select case resReasig
			case "OK"
				msj = "Guia " & request("sol_Paquete") & " reasignada (antes: " & nombreAnt & ")."
			case "NO_TRANSPORTE"
				MensajeError = "Guia " & request("sol_Paquete") & " no se reasigno: ya no esta en estado Transporte o Admision."
			case "REINTENTAR"
				MensajeError = "Guia " & request("sol_Paquete") & " no se reasigno: cambiaron sus datos mientras se confirmaba. Volve a escanearla."
			case "CAMBIO_MENSAJERO"
				MensajeError = "Guia " & request("sol_Paquete") & " no se reasigno: cambio el mensajero asignado mientras se confirmaba. Volve a escanearla."
			case "MISMO_MENSAJERO"
				MensajeError = "Guia " & request("sol_Paquete") & " ya esta asignada a ese mensajero."
			case else
				MensajeError = "Guia " & request("sol_Paquete") & " no se pudo reasignar (no existe o fue finalizada)."
		end select
	else
		MensajeError = "No se pudo reasignar: datos incompletos."
	end if
	usuarioID = request("UsuarioAsignado")
end if

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	 
		if request("EmpresaID") = 7 then
		
			if request("ModoPost")="TEST" then
				 
				MensajeError = "Guia " & request("sol_Paquete")  
				 
			end if
			
			if request("ModoPost")="FILE" then
				if request("ModoGuia") = "GUIA" then
					set rE = conn.execute("select NroGuia,remito as codSeg_Empresar ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))   as FechaControlAPI from Enviosbase where NroGuia='" &  paqueteSQL & "' and Historico=0")
				else
					set rE = conn.execute("select NroGuia,remito as codSeg_Empresar ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))   as FechaControlAPI from Enviosbase where Remito='" &  paqueteSQL & "' and Historico=0")
				end if
				if not rE.eof then
					Set Cmd = Server.CreateObject("ADODB.Command")
					Cmd.Activeconnection = conn
					Cmd.CommandText = "Solicitudes_Asignacion_Rapida"
					Cmd.CommandType = 4
											
					Cmd.parameters.refresh			
					Cmd(1) = request("UsuarioAsignado")
					Cmd(2) = rE("NroGuia")'request("sol_Paquete")
					Cmd(3) = request("EmpresaID")
											
					Cmd.execute,,adexecutenorecords	
					msj = "Guia " & request("sol_Paquete") & " asignada."					
					 
				else
					' No esta pendiente: ver si ya esta asignada a un mensajero
					set rA = asigBuscarAsignada(request("sol_Paquete"), request("ModoGuia"))
					if rA.eof then
						MensajeError = "Guia " & request("sol_Paquete") & " no existe (no esta pendiente ni asignada)."
					elseif CLng(rA("Finalizada")) = 1 then
						MensajeError = "Guia " & request("sol_Paquete") & " ya esta finalizada (estado " & rA("Estado") & ")."
					elseif CLng(rA("UsuarioID")) = 0 then
						MensajeError = "Guia " & request("sol_Paquete") & " no tiene mensajero asignado (estado " & rA("Estado") & ")."
					elseif CStr(rA("UsuarioID")) = CStr("" & request("UsuarioAsignado")) then
						MensajeError = "Guia " & request("sol_Paquete") & " ya esta asignada a " & rA("Mensajero") & "."
					elseif not asigEsTransporte(rA("EstadoID"), rA("Estado")) then
						MensajeError = "Guia " & request("sol_Paquete") & " esta asignada a " & rA("Mensajero") & " con estado " & rA("Estado") & ". Solo se puede reasignar en estado Transporte o Admision."
					else
						reasigPendiente = true
						reasigSolicitudID = CLng(rA("SolicitudID"))
						reasigAnteriorID = CLng(rA("UsuarioID"))
						reasigGuia = Trim("" & rA("Guia"))
						reasigMensajeroAnt = "" & rA("Mensajero")
						reasigEstado = "" & rA("Estado")
					end if
					set rA = nothing
				end if		
				set rE = nothing
			end if
			
			if request("ModoPost")="API" then
				set rE = conn.execute("select * from Solicitudes_API where Guia_Numero+ Guia_Codigo='" &  paqueteSQL & "' and exportado=0")
				if not rE.eof then 
					sucursal = rE("campo21")
					if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4) 
			
					conn.execute("exec Solicitudes_TarjetaNaranja_API " & rE("id") & "," & session("UsuarioID"))
					
					set rE = conn.execute("select id,codSeg_Empresar , isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127)) as FechaControlAPI,codSeg from Solicitudes where Guia_Numero+ Guia_Codigo='" &  paqueteSQL & "' and Historico=0")
					if not rE.eof then
						codSeg = rE("codSeg")
						apiRes = Servicio_Alta(rE("codSeg_Empresar"),rE("FechaControlAPI"))
						if apiRes = "OK" then
								
							Set Cmd = Server.CreateObject("ADODB.Command")
							Cmd.Activeconnection = conn
							Cmd.CommandText = "Solicitudes_Asignacion_Rapida"
							Cmd.CommandType = 4
													
							Cmd.parameters.refresh			
							Cmd(1) = request("UsuarioAsignado")
							Cmd(2) = request("sol_Paquete")
							Cmd(3) = request("EmpresaID")
													
							Cmd.execute,,adexecutenorecords	
							msj = "Guia " & request("sol_Paquete") & " asignada. Comunicacion API ok"
							
							'ZONA NO ATENDIDA'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
							if request("UsuarioAsignado")=1067 then
								
								msj = "Guia " & request("sol_Paquete") & " zona no atendida. Comunicacion API ERROR"
								
								Set Cmd = Server.CreateObject("ADODB.Command")
								Cmd.Activeconnection = conn
								Cmd.CommandText = "Solicitudes_Modi"
								Cmd.CommandType = 4
														
								Cmd.parameters.refresh				
								Cmd(1) = rE("ID")
								Cmd(2) = 5
								Cmd(3) = "ZONA NO ATENDIDA"
								Cmd(4) = 5
								Cmd(5) = 2
								Cmd(6) = "ZONA NO ATENDIDA"
								Cmd(7) = ""
								Cmd(8) = ""
								Cmd.execute,,adexecutenorecords
								
								Set Cmd = Server.CreateObject("ADODB.Command")
								Cmd.Activeconnection = conn
								Cmd.CommandText = "Solicitudes_Recepcion_Rapida"
								Cmd.CommandType = 4
														
								Cmd.parameters.refresh			
								Cmd(1) = 5
								Cmd(2) = codSeg
								Cmd(3) = 1
														
								Cmd.execute,,adexecutenorecords	
								
								set rEz = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127))  as FechaAPI,NoEntregaMotivo from Solicitudes where ID=" & rE("ID") & " and codSeg_Empresar<>''")
								if not rEz.eof then
									apiRes = Servicio_NO_Entrega(rEz("codSeg_Empresar"),rEz("Comentarios"),rEz("FechaAPI"),rEz("NoEntregaMotivo")) 
									apiRes = apiRes & "-NO"
									
									msj = "Guia " & request("sol_Paquete") & " zona no atendida. Comunicacion API ok " & apiRes  & " - " & sucursal
								end if
								set rEz = nothing
								 
							end if
							'ZONA NO ATENDIDA'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
							
							
						else
							MensajeError = "Error. Guia " & request("sol_Paquete") & " error en comunicacion con API."
						end if	
						 
					else
						MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada, no existe o ya fue asignada a otro usuario."
					end if	
				else	
					MensajeError = "Error. Guia " & request("sol_Paquete") & " no existe."
				end if
				 
				
					
				set rE = nothing
			end if
			
			
		else
			'set rE = conn.execute("select * from Solicitudes where codSeg='" &  paqueteSQL & "' and Historico=0")
			'if not rE.eof then
			'	Set Cmd = Server.CreateObject("ADODB.Command")
			'	Cmd.Activeconnection = conn
			'	Cmd.CommandText = "Solicitudes_Asignacion_Rapida"
			'	Cmd.CommandType = 4
										
			'	Cmd.parameters.refresh			
			'	Cmd(1) = request("UsuarioAsignado")
			'	Cmd(2) = request("sol_Paquete")
			'	Cmd(3) = request("EmpresaID")
			'							
			'	Cmd.execute,,adexecutenorecords	
			'	msj = "Guia " & request("sol_Paquete") & " asignada."
			'else
			'	MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada o no existe."
			'end if		
			'set rE = nothing
		end if
	end if
	
	usuarioID = request("UsuarioAsignado")
end if
%>
<%
'------------------------------------------------------------------
' Asignación de guías - diseño nuevo (misma lógica)
'------------------------------------------------------------------
Function aH(v)
	aH = Server.HTMLEncode("" & v)
End Function
Function aIniciales(ap, nom)
	aIniciales = UCase(Left(Trim("" & ap), 1) & Left(Trim("" & nom), 1))
End Function

modoGuiaSel = "" & request("ModoGuia")
if modoGuiaSel <> "REMITO" then modoGuiaSel = "GUIA"

' Mensajeros activos con lo asignado hoy (misma consulta que antes)
set pa = conn.execute("select us.usuarioID,us.apellido,us.nombre, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from Solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112))  as cantidadAsignadas  from usuarios us where us.estado=1 and us.master=0 order  by us.apellido,us.nombre ")
opcionesMensajero = ""
nombreMensajeroSel = ""
while not pa.eof
	sel = ""
	if cLng("0" & usuarioID) = cLng(pa("usuarioID")) then
		sel = " selected"
		nombreMensajeroSel = Trim(pa("apellido") & " " & pa("nombre"))
	end if
	opcionesMensajero = opcionesMensajero & "<option value=""" & pa("usuarioID") & """" & sel & " data-n=""" & pa("cantidadAsignadas") & """>" & aH(Trim(pa("apellido") & " " & pa("Nombre"))) & " &mdash; " & pa("cantidadAsignadas") & " hoy</option>"
	pa.movenext
wend
set pa = nothing

' Asignaciones de hoy por mensajero
totalAsignadasHoy = 0 : cantMensajeros = 0 : maxAsignadas = 0
filasRank = ""
set rAs = conn.execute("select * from(select us.usuarioID, us.nombre,us.apellido, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112)) as cantidadAsignadas from usuarios us where us.estado=1 and us.master=0 ) as t where cantidadAsignadas>0 order  by cantidadAsignadas desc , apellido,nombre ")
while not rAs.eof
	c = CLng(rAs("cantidadAsignadas"))
	if maxAsignadas = 0 then maxAsignadas = c   ' viene ordenado de mayor a menor
	totalAsignadasHoy = totalAsignadasHoy + c
	cantMensajeros = cantMensajeros + 1
	ancho = 0
	if maxAsignadas > 0 then ancho = Round(c * 100 / maxAsignadas)
	clsSel = ""
	if cLng("0" & usuarioID) = cLng(rAs("usuarioID")) then clsSel = " class=""is-sel"""
	extra = ""
	if rAs("apellido")="ZONA" and rAs("nombre")="NO ATENDIDA" then extra = " <a href=""RPT_ZonaNoAtendida.asp"" target=""_blank"" class=""ci-rank__link"">ver sucursales</a>"
	filasRank = filasRank & "<li" & clsSel & "><div class=""ci-avatar"">" & aH(aIniciales(rAs("apellido"), rAs("nombre"))) & "</div><div><div class=""ci-rank__name"">" & aH(rAs("apellido") & " " & rAs("nombre")) & extra & "</div><div class=""ci-rank__bar""><span style=""width:" & ancho & "%""></span></div></div><div class=""ci-rank__num"">" & c & "</div></li>"
	rAs.movenext
wend
set rAs = nothing

' Guías pendientes de asignar: acá sólo se cuentan; la tabla se carga
' paginada desde ASIG_Pendientes_XHR.asp para que la pantalla abra rápido
totalPendientes = 0
set rAs = conn.execute("select count(*) as cant from enviosbase where historico=0 and isnull(NroGuia,'') not like '%Nro Guia'")
if not rAs.eof then totalPendientes = CLng(rAs("cant"))
rAs.close
set rAs = nothing
%>

<div class="content-wrapper ci-dash">
	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Env&iacute;os &middot; Asignaci&oacute;n</div>
			<h1 class="ci-page-title">Asignaci&oacute;n de gu&iacute;as</h1>
			<p class="ci-page-sub">Eleg&iacute; el mensajero y escane&aacute; o escrib&iacute; cada gu&iacute;a.</p>
		</div>
	</section>

	<section class="content ci-content">

		<div class="ci-card ci-asig-card">
			<form role="form" method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true;">
				<input type="hidden" name="boton" value="ACEPTAR">
				<input type="hidden" name="EmpresaID" id="EmpresaID" value="7">
				<input type="hidden" name="ModoPost" id="ModoPost" value="FILE">

				<div class="ci-asig-form">
					<div>
						<label>Buscar por</label>
						<div class="ci-seg">
							<label><input type="radio" name="ModoGuia" value="GUIA"<%if modoGuiaSel="GUIA" then%> checked<%end if%>><span><i class="fa fa-barcode"></i> Gu&iacute;a</span></label>
							<label><input type="radio" name="ModoGuia" value="REMITO"<%if modoGuiaSel="REMITO" then%> checked<%end if%>><span><i class="fa fa-file-text-o"></i> Remito</span></label>
						</div>
					</div>
					<div>
						<label for="UsuarioAsignado">Mensajero</label>
						<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control ci-msj-native">
							<option value="">Seleccione mensajero</option>
							<%=opcionesMensajero%>
						</select>
						<div class="ci-msj" id="ci-msj">
							<div class="ci-msj__field">
								<span class="ci-msj__av" id="ci-msj-av"><i class="fa fa-user"></i></span>
								<input type="text" id="ci-msj-q" autocomplete="off" spellcheck="false" placeholder="Busc&aacute; el mensajero&hellip;" role="combobox" aria-expanded="false" aria-controls="ci-msj-list" aria-label="Mensajero">
								<button type="button" class="ci-msj__clear" id="ci-msj-clear" title="Cambiar mensajero" tabindex="-1"><i class="fa fa-times"></i></button>
								<i class="fa fa-angle-down ci-msj__caret"></i>
							</div>
							<ul class="ci-msj__list" id="ci-msj-list" role="listbox"></ul>
						</div>
					</div>
					<div class="ci-scan-wrap">
						<label for="sol_Paquete" id="ci-lbl-paquete">N&uacute;mero de <%if modoGuiaSel="REMITO" then%>remito<%else%>gu&iacute;a<%end if%></label>
						<div class="ci-scan">
							<i class="fa fa-barcode"></i>
							<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" required autocomplete="off" autofocus placeholder="Escane&aacute; o escrib&iacute; el n&uacute;mero"/>
						</div>
					</div>
					<div><button type="submit" class="ci-btn-asignar"><i class="fa fa-check"></i> Asignar</button></div>
				</div>
				<p class="ci-hint"><i class="fa fa-info-circle"></i>El mensajero queda seleccionado; con el lector de c&oacute;digos cada lectura se asigna sola al recibir el <kbd>Enter</kbd>.</p>
			</form>

			<%if MensajeError <> "" then%>
			<div class="ci-result ci-result--error">
				<div class="ci-result__icon"><i class="fa fa-exclamation"></i></div>
				<div><%=aH(MensajeError)%></div>
			</div>
			<%elseif msj <> "" then%>
			<div class="ci-result ci-result--ok">
				<div class="ci-result__icon"><i class="fa fa-check"></i></div>
				<div><%=aH(msj)%><%if nombreMensajeroSel <> "" then%> Mensajero: <b><%=aH(nombreMensajeroSel)%></b>.<%end if%></div>
			</div>
			<%end if%>
		</div>

		<%if reasigPendiente then%>
		<div class="ci-modal" id="ci-reasig" role="dialog" aria-modal="true" aria-labelledby="ci-reasig-tit">
			<div class="ci-modal__box">
				<div class="ci-modal__icon"><i class="fa fa-exchange"></i></div>
				<h3 id="ci-reasig-tit">Gu&iacute;a ya asignada</h3>
				<p><%if modoGuiaSel="REMITO" then%>El remito<%else%>La gu&iacute;a<%end if%> <b class="ci-mono"><%=aH(request("sol_Paquete"))%></b><%if reasigGuia <> "" and reasigGuia <> "" & request("sol_Paquete") then%> (gu&iacute;a <span class="ci-mono"><%=aH(reasigGuia)%></span>)<%end if%> est&aacute; asignada a <b><%=aH(reasigMensajeroAnt)%></b><%if reasigEstado <> "" then%> y est&aacute; en estado <b><%=aH(reasigEstado)%></b><%end if%>.</p>
				<p>&iquest;Quer&eacute;s reasignarla a <b><%=aH(nombreMensajeroSel)%></b>?</p>
				<form method="post" id="ci-reasig-form">
					<input type="hidden" name="boton" value="REASIGNAR">
					<input type="hidden" name="EmpresaID" value="7">
					<input type="hidden" name="ModoPost" value="FILE">
					<input type="hidden" name="ModoGuia" value="<%=aH(modoGuiaSel)%>">
					<input type="hidden" name="sol_Paquete" value="<%=aH(request("sol_Paquete"))%>">
					<input type="hidden" name="UsuarioAsignado" value="<%=aH(usuarioID)%>">
					<input type="hidden" name="SolicitudID" value="<%=reasigSolicitudID%>">
					<input type="hidden" name="GuiaReasig" value="<%=aH(reasigGuia)%>">
					<input type="hidden" name="UsuarioAnteriorID" value="<%=reasigAnteriorID%>">
					<div class="ci-modal__btns">
						<button type="button" class="ci-modal__no" id="ci-reasig-no"><i class="fa fa-times"></i> No aceptar</button>
						<button type="submit" class="ci-modal__si" id="ci-reasig-si"><i class="fa fa-check"></i> Aceptar y reasignar</button>
					</div>
				</form>
			</div>
		</div>
		<style>
			.ci-modal{position:fixed;top:0;right:0;bottom:0;left:0;z-index:2000;display:flex;align-items:center;justify-content:center;padding:16px;background:rgba(15,23,42,.55)}
			.ci-modal__box{background:#fff;border-radius:14px;max-width:480px;width:100%;padding:26px 26px 22px;box-shadow:0 24px 60px rgba(15,23,42,.35);text-align:center}
			.ci-modal__icon{width:54px;height:54px;margin:0 auto 12px;border-radius:50%;background:#fef3c7;color:#d97706;display:flex;align-items:center;justify-content:center;font-size:22px}
			.ci-modal__box h3{margin:0 0 10px;font-size:20px;font-weight:700;color:#0f172a}
			.ci-modal__box p{margin:0 0 10px;color:#334155;font-size:15px;line-height:1.5}
			.ci-modal__btns{display:flex;gap:10px;justify-content:center;margin-top:18px;flex-wrap:wrap}
			.ci-modal__btns button{border:0;border-radius:10px;padding:11px 18px;font-weight:600;font-size:15px;cursor:pointer}
			.ci-modal__no{background:#f1f5f9;color:#334155}
			.ci-modal__no:hover{background:#e2e8f0}
			.ci-modal__si{background:#f59e0b;color:#fff}
			.ci-modal__si:hover{background:#d97706}
		</style>
		<%end if%>

		<div class="ci-grid ci-grid--3">
			<div class="ci-kpi ci-kpi--warning"><div class="ci-kpi__icon"><i class="fa fa-truck"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Asignadas hoy</div><div class="ci-kpi__value"><%=totalAsignadasHoy%></div><div class="ci-kpi__pct">entre todos los mensajeros</div></div></div>
			<div class="ci-kpi ci-kpi--info"><div class="ci-kpi__icon"><i class="fa fa-users"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Mensajeros con gu&iacute;as</div><div class="ci-kpi__value"><%=cantMensajeros%></div><div class="ci-kpi__pct">con asignaciones hoy</div></div></div>
			<div class="ci-kpi ci-kpi--danger"><div class="ci-kpi__icon"><i class="fa fa-inbox"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Pendientes de asignar</div><div class="ci-kpi__value"><%=totalPendientes%></div><div class="ci-kpi__pct">gu&iacute;as cargadas sin mensajero</div></div></div>
		</div>

		<div class="ci-asig-cols">
			<div class="ci-card">
				<div class="ci-card__head"><h3><i class="fa fa-list-ol"></i> Asignaciones de hoy</h3><span class="ci-chip">por mensajero</span></div>
				<%if filasRank = "" then%>
					<div class="ci-empty ci-empty--block">Todav&iacute;a no hay asignaciones hoy.</div>
				<%else%>
					<ul class="ci-rank"><%=filasRank%></ul>
					<div class="ci-rank__foot"><span>Total</span><%=totalAsignadasHoy%></div>
				<%end if%>
			</div>

			<div class="ci-card">
				<div class="ci-card__head">
					<h3><i class="fa fa-map-signs"></i> Gu&iacute;as pendientes de asignar <span class="ci-chip ci-chip--danger" style="margin-left:6px"><%=totalPendientes%></span></h3>
					<%if totalPendientes > 0 then%><div class="ci-search"><i class="fa fa-search"></i><input type="text" id="ci-buscar-pend" placeholder="Buscar gu&iacute;a o direcci&oacute;n"></div><%end if%>
				</div>
				<%if totalPendientes = 0 then%>
					<div class="ci-empty ci-empty--block"><i class="fa fa-check-circle"></i> No hay gu&iacute;as pendientes de asignar.</div>
				<%else%>
				<div class="table-responsive">
					<table class="table ci-table ci-pend" id="ci-tbl-pend">
						<thead><tr><th>Gu&iacute;a</th><th>Domicilio</th><th>Localidad</th><th>Provincia</th><th></th></tr></thead>
						<tbody><tr><td colspan="5" class="ci-pend-msg"><i class="fa fa-circle-o-notch fa-spin"></i> Cargando gu&iacute;as&hellip;</td></tr></tbody>
					</table>
				</div>
				<div class="ci-pager" id="ci-pend-pager"></div>
				<%end if%>
			</div>
		</div>

	</section>
</div>

<style>
	.ci-msj-native{position:absolute!important;opacity:0;pointer-events:none;width:1px!important;height:1px!important;padding:0!important;border:0!important;overflow:hidden;clip:rect(0 0 0 0)}
	.ci-msj{position:relative}
	.ci-msj__field{display:flex;align-items:center;gap:8px;height:48px;padding:0 10px 0 8px;border:1px solid #cbd5e1;border-radius:10px;background:#fff;transition:border-color .15s,box-shadow .15s}
	.ci-msj.is-open .ci-msj__field,.ci-msj__field:focus-within{border-color:#0f172a;box-shadow:0 0 0 3px rgba(15,23,42,.08)}
	.ci-msj.is-invalid .ci-msj__field{border-color:#dc2626;box-shadow:0 0 0 3px rgba(220,38,38,.12)}
	.ci-msj__av{flex:0 0 32px;height:32px;border-radius:50%;background:#f1f5f9;color:#64748b;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:700}
	.ci-msj.has-val .ci-msj__field .ci-msj__av{background:#f59e0b;color:#fff}
	.ci-msj__field input{flex:1;min-width:0;border:0;outline:0;background:transparent;font-size:15px;color:#0f172a;height:100%}
	.ci-msj__field input::placeholder{color:#94a3b8}
	.ci-msj__clear{display:none;border:0;background:#f1f5f9;color:#64748b;width:26px;height:26px;border-radius:50%;cursor:pointer;padding:0}
	.ci-msj__clear:hover{background:#e2e8f0;color:#0f172a}
	.ci-msj.has-val .ci-msj__clear{display:block}
	.ci-msj.has-val .ci-msj__caret{display:none}
	.ci-msj__caret{color:#64748b;font-size:18px;pointer-events:none}
	.ci-msj__list{display:none;position:absolute;left:0;right:0;top:calc(100% + 6px);z-index:1500;max-height:340px;overflow-y:auto;margin:0;padding:6px;list-style:none;background:#fff;border:1px solid #e2e8f0;border-radius:12px;box-shadow:0 18px 40px rgba(15,23,42,.18)}
	.ci-msj.is-open .ci-msj__list{display:block}
	.ci-msj__grp{padding:8px 10px 4px;font-size:11px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#94a3b8}
	.ci-msj__opt{display:flex;align-items:center;gap:10px;padding:7px 10px;border-radius:8px;cursor:pointer;color:#0f172a;font-size:14px}
	.ci-msj__opt .ci-msj__av{flex-basis:30px;height:30px;font-size:11px}
	.ci-msj__opt .n{flex:1;min-width:0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
	.ci-msj__opt mark{background:#fde68a;color:inherit;padding:0;border-radius:2px}
	.ci-msj__opt .c{flex:0 0 auto;font-size:12px;font-weight:600;padding:2px 8px;border-radius:999px;background:#f1f5f9;color:#64748b}
	.ci-msj__opt .c.is-on{background:#fef3c7;color:#b45309}
	.ci-msj__opt.is-act{background:#f1f5f9}
	.ci-msj__opt.is-sel .ci-msj__av{background:#f59e0b;color:#fff}
	.ci-msj__empty{padding:14px 10px;color:#64748b;font-size:14px;text-align:center}
</style>
<script>
// Buscador de mensajero: reemplaza visualmente al <select> (que sigue enviando el valor)
(function () {
	var sel = document.getElementById('UsuarioAsignado'), box = document.getElementById('ci-msj');
	if (!sel || !box) return;
	var q = document.getElementById('ci-msj-q'), list = document.getElementById('ci-msj-list');
	var av = document.getElementById('ci-msj-av'), clr = document.getElementById('ci-msj-clear');
	var guia = document.getElementById('sol_Paquete');
	var KEY = 'ci_asig_recientes';
	var items = [], vis = [], act = -1, escrito = false;

	for (var i = 0; i < sel.options.length; i++) {
		var o = sel.options[i];
		if (!o.value) continue;
		var nom = o.text.replace(/\s+\u2014\s+\d+\s+hoy\s*$/, '').trim();
		items.push({ id: o.value, nom: nom, n: parseInt(o.getAttribute('data-n') || '0', 10) || 0, k: norm(nom) });
	}

	function norm(t) { return String(t || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, ''); }
	function esc(t) { return String(t).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); }
	function ini(n) { var p = n.split(/\s+/); return ((p[0] || '').charAt(0) + (p[1] || '').charAt(0)).toUpperCase(); }
	function porId(id) { for (var i = 0; i < items.length; i++) if (items[i].id === String(id)) return items[i]; return null; }
	function recientes() { try { return JSON.parse(localStorage.getItem(KEY) || '[]'); } catch (e) { return []; } }
	function guardarReciente(id) {
		try { var r = recientes().filter(function (x) { return x !== id; }); r.unshift(id); localStorage.setItem(KEY, JSON.stringify(r.slice(0, 5))); } catch (e) {}
	}
	function resaltar(nom, pal) {
		if (!pal || !pal.length) return esc(nom);
		var k = norm(nom), on = [], h = '', i, j, x;
		for (i = 0; i < pal.length; i++) { x = k.indexOf(pal[i]); if (x > -1) for (j = x; j < x + pal[i].length; j++) on[j] = true; }
		for (i = 0; i < nom.length; i++) {
			if (on[i] && !on[i - 1]) h += '<mark>';
			h += esc(nom.charAt(i));
			if (on[i] && !on[i + 1]) h += '</mark>';
		}
		return h;
	}
	function fila(it, t) {
		return '<li class="ci-msj__opt' + (it.id === sel.value ? ' is-sel' : '') + '" role="option" data-id="' + it.id + '"><span class="ci-msj__av">' + esc(ini(it.nom)) +
			'</span><span class="n">' + resaltar(it.nom, t) + '</span><span class="c' + (it.n > 0 ? ' is-on' : '') + '">' + it.n + ' hoy</span></li>';
	}

	function dibujar() {
		var t = escrito ? norm(q.value.trim()) : '', h = '';
		vis = [];
		if (!t) {
			var rec = recientes().map(porId).filter(Boolean);
			if (rec.length) {
				h += '<li class="ci-msj__grp">Recientes</li>';
				rec.forEach(function (it) { vis.push(it); h += fila(it); });
				h += '<li class="ci-msj__grp">Todos</li>';
			}
			items.forEach(function (it) { vis.push(it); h += fila(it); });
		} else {
			// palabras sueltas en cualquier orden ("juan cant" encuentra "Cantarini Juan")
			var pal = t.split(/\s+/);
			var res = items.filter(function (it) { return pal.every(function (p) { return it.k.indexOf(p) > -1; }); });
			res.sort(function (a, b) { return (a.k.indexOf(pal[0]) === 0 ? 0 : 1) - (b.k.indexOf(pal[0]) === 0 ? 0 : 1); });
			res.forEach(function (it) { vis.push(it); h += fila(it, pal); });
			if (!res.length) h = '<li class="ci-msj__empty">Ning&uacute;n mensajero coincide con &laquo;' + esc(q.value) + '&raquo;</li>';
		}
		list.innerHTML = h;
		act = vis.length ? 0 : -1;
		if (t === '' && sel.value) { for (var i = 0; i < vis.length; i++) if (vis[i].id === sel.value) { act = i; break; } }
		marcar();
	}
	function marcar() {
		var ops = list.querySelectorAll('.ci-msj__opt');
		for (var i = 0; i < ops.length; i++) ops[i].classList.toggle('is-act', i === act);
		if (ops[act]) {
			var o = ops[act], top = o.offsetTop, bot = top + o.offsetHeight;
			if (top < list.scrollTop) list.scrollTop = top - 30;
			else if (bot > list.scrollTop + list.clientHeight) list.scrollTop = bot - list.clientHeight + 6;
		}
	}
	function abrir() { if (box.classList.contains('is-open')) return; escrito = false; box.classList.add('is-open'); q.setAttribute('aria-expanded', 'true'); dibujar(); }
	function cerrar() { box.classList.remove('is-open'); q.setAttribute('aria-expanded', 'false'); mostrar(); }
	function mostrar() {
		var it = porId(sel.value);
		box.classList.toggle('has-val', !!it);
		q.value = it ? it.nom : '';
		av.innerHTML = it ? esc(ini(it.nom)) : '<i class="fa fa-user"></i>';
	}
	function elegir(it) {
		sel.value = it.id;
		sel.dispatchEvent(new Event('change'));
		guardarReciente(it.id);
		box.classList.remove('is-invalid');
		cerrar();
		if (guia) guia.focus();
	}

	q.addEventListener('focus', function () { q.select(); abrir(); });
	q.addEventListener('click', abrir);
	q.addEventListener('input', function () { abrir(); escrito = true; dibujar(); });
	q.addEventListener('keydown', function (e) {
		if (e.key === 'ArrowDown') { e.preventDefault(); abrir(); if (act < vis.length - 1) { act++; marcar(); } }
		else if (e.key === 'ArrowUp') { e.preventDefault(); if (act > 0) { act--; marcar(); } }
		else if (e.key === 'Enter') { e.preventDefault(); if (box.classList.contains('is-open') && vis[act]) elegir(vis[act]); }
		else if (e.key === 'Escape') { e.preventDefault(); cerrar(); q.blur(); }
		else if (e.key === 'Tab') { if (box.classList.contains('is-open') && escrito && q.value.trim() && vis[act]) elegir(vis[act]); else cerrar(); }
	});
	list.addEventListener('mousedown', function (e) {
		var li = e.target.closest ? e.target.closest('.ci-msj__opt') : null;
		e.preventDefault();
		if (li) elegir(porId(li.getAttribute('data-id')));
	});
	clr.addEventListener('click', function () { sel.value = ''; mostrar(); q.focus(); });
	document.addEventListener('mousedown', function (e) { if (!box.contains(e.target)) cerrar(); });

	// Sin mensajero no se asigna (el select oculto ya no muestra el aviso del navegador)
	var form = document.getElementById('formABM');
	if (form) form.addEventListener('submit', function (e) {
		if (!sel.value) {
			e.preventDefault();
			if (guia) guia.readOnly = false;
			box.classList.add('is-invalid');
			q.focus();
		}
	}, true);

	mostrar();
})();
</script>
<script>
(function () {
	var inp = document.getElementById('sol_Paquete');
	var modal = document.getElementById('ci-reasig');
	if (inp && !modal) { setTimeout(function () { inp.focus(); }, 50); }

	// Confirmación de reasignación: el Enter del lector no confirma; Esc = No aceptar
	if (modal) {
		var teclas = function (e) {
			if (e.key === 'Escape') { e.preventDefault(); cerrar(); }
			else if (e.key === 'Enter') { e.preventDefault(); e.stopPropagation(); }
		};
		var cerrar = function () {
			if (modal.parentNode) modal.parentNode.removeChild(modal);
			document.removeEventListener('keydown', teclas, true);
			if (inp) { inp.value = ''; inp.focus(); }
		};
		document.addEventListener('keydown', teclas, true);
		document.getElementById('ci-reasig-no').addEventListener('click', cerrar);
		document.getElementById('ci-reasig-form').addEventListener('submit', function () {
			document.getElementById('ci-reasig-si').disabled = true;
		});
	}

	// Etiqueta según Guía / Remito
	var radios = document.querySelectorAll('input[name="ModoGuia"]');
	for (var i = 0; i < radios.length; i++) {
		radios[i].addEventListener('change', function () {
			document.getElementById('ci-lbl-paquete').innerHTML = this.value === 'REMITO' ? 'N&uacute;mero de remito' : 'N&uacute;mero de gu&iacute;a';
			inp.focus();
		});
	}

	// Clic en una guía pendiente: la pasa al campo
	var tbl = document.getElementById('ci-tbl-pend');
	if (tbl) {
		tbl.addEventListener('click', function (e) {
			var tr = e.target.closest ? e.target.closest('tr[data-guia]') : null;
			if (!tr) return;
			var g = document.querySelector('input[name="ModoGuia"][value="GUIA"]');
			if (g && !g.checked) { g.checked = true; g.dispatchEvent(new Event('change')); }
			inp.value = tr.getAttribute('data-guia');
			inp.focus();
		});
	}

	// Guías pendientes: paginadas y buscadas en el servidor
	var q = document.getElementById('ci-buscar-pend'), pager = document.getElementById('ci-pend-pager');
	var chip = document.querySelector('.ci-asig-cols .ci-chip--danger');
	var pagina = 1, timer = null, pedido = 0;

	function esc(t) {
		return String(t == null ? '' : t).replace(/[&<>"']/g, function (c) {
			return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
		});
	}
	function miles(n) { return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '.'); }

	function cargar(p) {
		if (!tbl) return;
		var nro = ++pedido;
		pagina = p || 1;
		tbl.tBodies[0].style.opacity = '.5';
		var url = 'ASIG_Pendientes_XHR.asp?p=' + pagina + '&q=' + encodeURIComponent(q ? q.value : '') + '&_=' + Date.now();
		fetch(url, { credentials: 'same-origin' })
			.then(function (r) { return r.json(); })
			.then(function (d) {
				if (nro !== pedido) return; // llegó una respuesta vieja
				var h = '';
				if (!d.filas || !d.filas.length) {
					h = '<tr><td colspan="5" class="ci-pend-msg">No hay gu&iacute;as que coincidan con la b&uacute;squeda.</td></tr>';
				} else {
					for (var i = 0; i < d.filas.length; i++) {
						var f = d.filas[i];
						h += '<tr data-guia="' + esc(f[0]) + '"><td class="ci-mono">' + esc(f[0]) + '</td><td>' + esc(f[1]) + '</td><td>' + esc(f[2]) +
							'</td><td>' + esc(f[3]) + '</td><td class="text-right"><span class="ci-usar"><i class="fa fa-level-up"></i> Usar</span></td></tr>';
					}
				}
				tbl.tBodies[0].innerHTML = h;
				tbl.tBodies[0].style.opacity = '';
				if (q && q.value && chip) chip.textContent = miles(d.total);
				dibujarPager(d);
			})
			.catch(function () {
				tbl.tBodies[0].innerHTML = '<tr><td colspan="5" class="ci-pend-msg">No se pudieron cargar las gu&iacute;as. <a href="javascript:void(0)" class="js-reintentar">Reintentar</a></td></tr>';
				tbl.tBodies[0].style.opacity = '';
			});
	}

	function dibujarPager(d) {
		if (!pager) return;
		var desde = d.total ? (d.pagina - 1) * d.porPagina + 1 : 0, hasta = Math.min(d.pagina * d.porPagina, d.total);
		var h = '<span>Mostrando ' + miles(desde) + ' a ' + miles(hasta) + ' de ' + miles(d.total) + ' gu&iacute;as</span><div class="ci-pager__btns">';
		function btn(p, txt, on, dis) {
			return '<button type="button" class="ci-pg' + (on ? ' is-on' : '') + '"' + (dis ? ' disabled' : ' data-p="' + p + '"') + '>' + txt + '</button>';
		}
		h += btn(d.pagina - 1, '<i class="fa fa-angle-left"></i>', false, d.pagina <= 1);
		var ini = Math.max(1, d.pagina - 2), fin = Math.min(d.paginas, ini + 4);
		ini = Math.max(1, fin - 4);
		if (ini > 1) { h += btn(1, '1'); if (ini > 2) h += '<span class="ci-pg-dots">&hellip;</span>'; }
		for (var p = ini; p <= fin; p++) h += btn(p, p, p === d.pagina);
		if (fin < d.paginas) { if (fin < d.paginas - 1) h += '<span class="ci-pg-dots">&hellip;</span>'; h += btn(d.paginas, miles(d.paginas)); }
		h += btn(d.pagina + 1, '<i class="fa fa-angle-right"></i>', false, d.pagina >= d.paginas);
		pager.innerHTML = h + '</div>';
	}

	if (pager) {
		pager.addEventListener('click', function (e) {
			var b = e.target.closest ? e.target.closest('button[data-p]') : null;
			if (b) cargar(parseInt(b.getAttribute('data-p'), 10));
		});
	}
	if (tbl) {
		tbl.addEventListener('click', function (e) {
			if (e.target.className === 'js-reintentar') cargar(pagina);
		});
	}
	if (q) {
		q.addEventListener('input', function () {
			clearTimeout(timer);
			timer = setTimeout(function () { cargar(1); }, 350);
		});
		q.addEventListener('keydown', function (e) { if (e.which === 13) e.preventDefault(); });
	}
	cargar(1);
})();
</script>
