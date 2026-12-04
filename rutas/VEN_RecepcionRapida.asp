<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0
MensajeError = ""
MensajeErrorNoEncontro = ""

' Sanea valores para las consultas SQL armadas como texto
Function rcSQL(v)
	rcSQL = Replace(Trim("" & v), "'", "''")
End Function

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	
		codSeg = Trim("" & request("sol_Paquete"))
		if request("EmpresaID") = 7 then
			set rE = conn.execute("select * from Solicitudes where Guia_Numero+ Guia_Codigo='" &  rcSQL(request("sol_Paquete")) & "' and Historico=0")
			
			if not rE.eof then codSeg = rE("codSeg")			 
		end if
		 
		set rE = conn.execute("select * from Solicitudes where codSeg='" &  rcSQL(codSeg) & "' and Historico=0")
		if not rE.eof then
			
			sucursal = rE("campo21")
			if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4) 
			
			if rE("estadoID") = 1 or rE("estadoID") = 2 or rE("estadoID") = 3 then
				Set Cmd = Server.CreateObject("ADODB.Command")
				Cmd.Activeconnection = conn
				Cmd.CommandText = "Solicitudes_Recepcion_Rapida"
				Cmd.CommandType = 4
										
				Cmd.parameters.refresh			
				Cmd(1) = request("EstadoID")
				Cmd(2) = codSeg
				Cmd(3) = 0
										
				Cmd.execute,,adexecutenorecords	
				msj = "Guia " & request("sol_Paquete") & " finalizada. - " & sucursal
			end if
			
			if rE("estadoID") = 4 and   request("EstadoID") = 4 then
				Set Cmd = Server.CreateObject("ADODB.Command")
				Cmd.Activeconnection = conn
				Cmd.CommandText = "Solicitudes_Recepcion_Rapida"
				Cmd.CommandType = 4
										
				Cmd.parameters.refresh			
				Cmd(1) = request("EstadoID")
				Cmd(2) = codSeg
				Cmd(3) = 1
										
				Cmd.execute,,adexecutenorecords	
				msj = "Guia " & request("sol_Paquete") & " finalizada. - " & sucursal
			end if
			
			if rE("estadoID") = 5 and   request("EstadoID") = 5 then
				Set Cmd = Server.CreateObject("ADODB.Command")
				Cmd.Activeconnection = conn
				Cmd.CommandText = "Solicitudes_Recepcion_Rapida"
				Cmd.CommandType = 4
										
				Cmd.parameters.refresh			
				Cmd(1) = request("EstadoID")
				Cmd(2) = codSeg
				Cmd(3) = 1
										
				Cmd.execute,,adexecutenorecords	
				msj = "Guia " & request("sol_Paquete") & " finalizada. - " & sucursal
			end if
			
			if (rE("estadoID") = 5 and   request("EstadoID") = 4 ) then
				msj = ""
				sol_Paquete = codSeg
				
				MensajeError = "Guia " & rE("Guia_Numero")&rE("Guia_Codigo") & " tiene estado NO ENTREGADO."
				cambiarEstadoID = 4
			end if
			if (rE("estadoID") = 4 and   request("EstadoID") = 5 ) then
				msj = ""
				sol_Paquete = codSeg
				
				MensajeError = "Guia " & rE("Guia_Numero")&rE("Guia_Codigo") & " tiene estado ENTREGADO."
				cambiarEstadoID = 5
			end if
			
			
			''''''''''''
			if  request("EstadoID") = 4  then
				'set rEnv = conn.execute("select solicitudID from Solicitudes_log where solicitudID=" & rE("ID") & " and estadoID=4")
				'if rEnv.eof then
					set rEnv = conn.execute("select codSeg_Empresar,isnull(EntregaRecepcion,'') + ' ' + isnull(EntregaComentarios,'') as Comentarios ,STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,'') as FechaAPI from Solicitudes where ID="  & rE("ID"))
					if not rEnv.eof then
						'apiRes = Servicio_Entrega(rEnv("codSeg_Empresar"),rEnv("Comentarios"),rEnv("FechaAPI"))
						apiRes = apiRes & "-OK"
					end if
				'end if
				set rEnv = nothing
			end if
			 
			if  request("EstadoID") = 5   then
				'set rEnv = conn.execute("select solicitudID from Solicitudes_log where solicitudID=" & rE("ID") & " and estadoID=5")
				'if rEnv.eof then
					set rEnv = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,'') as FechaAPI,NoEntregaMotivo from Solicitudes where ID="  & rE("ID"))
					if not rEnv.eof then
						'apiRes = Servicio_NO_Entrega(rEnv("codSeg_Empresar"),rEnv("Comentarios"),rEnv("FechaAPI"),rEnv("NoEntregaMotivo")) 
						apiRes = apiRes & "-NO"
					end if
				'end if
				set rEnv = nothing
			end if
			'''''''''''
			
		else
			msj = "Guia " & codSeg & " no se encontro."
			MensajeErrorNoEncontro  = "Guia " & codSeg & " no se encontro."
			conn.execute("insert into Solicitudes_Log_No_Encontradas (codSeg,guia) values('" & rcSQL(codSeg) & "','" & rcSQL(request("sol_Paquete"))  & "')")		
		end if
		set rE = nothing
	end if
	
	EstadoID = request("EstadoID")
end if

CantHistoricoEntregadas = 0
CantHistoricoNoEntregadas = 0
set rC = conn.execute("select count(id) as cantidad,estadoid from Solicitudes  where   FechaHistorico<>'' and (  convert(varchar,FechaHistorico,112) = convert(varchar,getdate(),112) ) group by estadoid")
while not rC.eof 
	if rC("estadoid") = 4 then CantHistoricoEntregadas = rC("cantidad")
	if rC("estadoid") = 5 then CantHistoricoNoEntregadas = rC("cantidad")
	rC.movenext
wend
set rC = nothing
%>
<%
'------------------------------------------------------------------
' Recepción de guías - diseño nuevo (misma lógica)
'------------------------------------------------------------------
Function rH(v)
	rH = Server.HTMLEncode("" & v)
End Function

estadoSel = 4
if "" & EstadoID <> "" then estadoSel = CInt(EstadoID)

opcionesEstado = ""
set pa = conn.execute("select * from estados where id in (4,5) order by id")
while not pa.eof
	chk = ""
	if CInt(pa("id")) = estadoSel then chk = " checked"
	if CInt(pa("id")) = 4 then
		claseSeg = "ci-seg__ok" : iconoSeg = "fa-check"
	else
		claseSeg = "ci-seg__ko" : iconoSeg = "fa-times"
	end if
	opcionesEstado = opcionesEstado & "<label class=""" & claseSeg & """><input type=""radio"" name=""EstadoID"" value=""" & pa("id") & """" & chk & " required><span><i class=""fa " & iconoSeg & """></i> " & rH(pa("estado")) & "</span></label>"
	pa.movenext
wend
set pa = nothing

totalFinalizadasHoy = CLng("0" & CantHistoricoEntregadas) + CLng("0" & CantHistoricoNoEntregadas)
%>

<div class="content-wrapper ci-dash">
	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Env&iacute;os &middot; Recepci&oacute;n</div>
			<h1 class="ci-page-title">Recepci&oacute;n de gu&iacute;as</h1>
			<p class="ci-page-sub">Eleg&iacute; el resultado y escane&aacute; cada gu&iacute;a para finalizarla.</p>
		</div>
	</section>

	<section class="content ci-content">

		<div class="ci-grid ci-grid--3">
			<div class="ci-kpi ci-kpi--success"><div class="ci-kpi__icon"><i class="fa fa-check-circle"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Entregadas hoy</div><div class="ci-kpi__value"><%=CantHistoricoEntregadas%></div><div class="ci-kpi__pct">finalizadas como entregadas</div></div></div>
			<div class="ci-kpi ci-kpi--rose"><div class="ci-kpi__icon"><i class="fa fa-times-circle"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">No entregadas hoy</div><div class="ci-kpi__value"><%=CantHistoricoNoEntregadas%></div><div class="ci-kpi__pct">finalizadas como no entregadas</div></div></div>
			<div class="ci-kpi ci-kpi--info"><div class="ci-kpi__icon"><i class="fa fa-flag-checkered"></i></div><div class="ci-kpi__body"><div class="ci-kpi__label">Total finalizadas hoy</div><div class="ci-kpi__value"><%=totalFinalizadasHoy%></div><div class="ci-kpi__pct">entre ambos resultados</div></div></div>
		</div>

		<%if MensajeErrorNoEncontro = "" then%>
		<div class="ci-card ci-asig-card">
			<form role="form" method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true;">
				<input type="hidden" name="boton" value="ACEPTAR">
				<input type="hidden" name="EmpresaID" id="EmpresaID" value="7">

				<div class="ci-asig-form ci-recep-form">
					<div>
						<label>Resultado</label>
						<div class="ci-seg ci-seg--estado"><%=opcionesEstado%></div>
					</div>
					<div class="ci-scan-wrap">
						<label for="sol_Paquete">N&uacute;mero de gu&iacute;a</label>
						<div class="ci-scan">
							<i class="fa fa-barcode"></i>
							<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" value="<%=rH(sol_Paquete)%>" required autocomplete="off" autofocus placeholder="Escane&aacute; o escrib&iacute; el n&uacute;mero"/>
						</div>
					</div>
					<div><button type="submit" class="ci-btn-asignar"><i class="fa fa-flag-checkered"></i> Finalizar</button></div>
				</div>
				<p class="ci-hint"><i class="fa fa-info-circle"></i>El resultado queda seleccionado; con el lector de c&oacute;digos cada lectura se finaliza sola al recibir el <kbd>Enter</kbd>.</p>
			</form>

			<%if MensajeError <> "" then%>
			<div class="ci-result ci-result--warn">
				<div class="ci-result__icon"><i class="fa fa-exclamation"></i></div>
				<div class="ci-result__body">
					<div class="ci-result__title">Atenci&oacute;n</div>
					<div><%=rH(MensajeError)%></div>
					<div class="ci-result__actions">
						<a class="ci-btn-sm ci-btn-sm--red" href="VEN_RecepcionRapida_Cambio.asp?sol_Paquete=<%=Server.URLEncode("" & sol_Paquete)%>&cambiarEstadoID=<%=cambiarEstadoID%>&modo=0"><i class="fa fa-exchange"></i> Cambiar estado y finalizar</a>
						<a class="ci-btn-sm ci-btn-sm--green" href="VEN_RecepcionRapida_Cambio.asp?sol_Paquete=<%=Server.URLEncode("" & sol_Paquete)%>&cambiarEstadoID=<%=cambiarEstadoID%>&modo=1"><i class="fa fa-check"></i> Finalizar sin cambiar estado</a>
					</div>
				</div>
			</div>
			<%elseif msj <> "" then%>
			<div class="ci-result ci-result--ok">
				<div class="ci-result__icon"><i class="fa fa-check"></i></div>
				<div><%=rH(msj)%></div>
			</div>
			<%end if%>
		</div>
		<%else%>
		<div class="ci-card ci-asig-card">
			<input type="hidden" id="sol_Paquete" value="">
			<div class="ci-result ci-result--error" style="margin-top:0">
				<div class="ci-result__icon"><i class="fa fa-search"></i></div>
				<div class="ci-result__body">
					<div class="ci-result__title">Gu&iacute;a no encontrada</div>
					<div><%=rH(MensajeErrorNoEncontro)%> Qued&oacute; registrada para revisi&oacute;n.</div>
					<div class="ci-result__actions">
						<a class="ci-btn-sm" href="javascript:window.history.back()"><i class="fa fa-arrow-left"></i> Volver y seguir escaneando</a>
					</div>
				</div>
			</div>
		</div>
		<%end if%>

	</section>
</div>
