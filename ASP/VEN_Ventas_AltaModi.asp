<%	
backURL = Application("Dominio")  & "enviosgeneral/"
ID = request("ID")
pN = request("pN") 

'if session("VEN_Modo") = "100" then backURL = Application("Dominio")  & "enviosnaranja/100/"
'if session("VEN_Modo") = "200" then backURL = Application("Dominio")  & "enviosnaranja/200/"

session("VentaID_Work") = ID



if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
	ID		  = request("ID")

	if request("Nuevo_EstadoID") = "-1" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_EnvioClasificacion"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		 
		Cmd.execute,,adexecutenorecords
		
		set rE = conn.execute("select codSeg_Empresar ,STUFF(CONVERT(VARCHAR(50),getdate(), 127) ,20,4,'') as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
		if not rE.eof then
			'apiRes = Servicio_PrimeraVisita(rE("codSeg_Empresar"),rE("FechaAPI"))
			apiRes = apiRes & "-PRI"
		end if
		set rE = nothing
		
		response.redirect backURL & "?" & apiRes
		response.end
	end if
	 
	
	if request("Nuevo_EstadoID") = "1" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_EnvioAdmision"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		 
		Cmd.execute,,adexecutenorecords
	else
		NoEntregaMotivo = request("NoEntregaMotivo")
		NoEntregaComentarios = request("NoEntregaComentarios")
		
		EntregaRecepcion  = request("EntregaRecepcion")
		EntregaComentarios = request("EntregaComentarios")
		'***************************************************************************************************
		
		estadoID    = request("estadoID")
		
		Motivo = ""
		if request("Motivo")<>"" then Motivo = request("Motivo")
					
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Modi"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh				
		Cmd(1) = ID
		Cmd(2) = estadoID
		Cmd(3) = Motivo
		Cmd(4) = request("Nuevo_EstadoID")
		Cmd(5) = NoEntregaMotivo
		Cmd(6) = NoEntregaComentarios
		Cmd(7) = EntregaRecepcion
		Cmd(8) = EntregaComentarios
		Cmd.execute,,adexecutenorecords
		 
			
		'***************************************************************************************************
		if request("Nuevo_EstadoID") = 3 then 'en transito
			set rE = conn.execute("select codSeg_Empresar ,STUFF(CONVERT(VARCHAR(50),FechaRetiro, 127) ,20,4,'') as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
			if not rE.eof then
				'apiRes = Servicio_Retiro(rE("codSeg_Empresar"),rE("FechaAPI"))
				apiRes = apiRes & "-RE"
			end if
			set rE = nothing
		end if
		if request("Nuevo_EstadoID") = 4 then 'entregado
			set rE = conn.execute("select codSeg_Empresar,isnull(EntregaRecepcion,'') + ' ' + isnull(EntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
			if not rE.eof then
				'apiRes = Servicio_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"))
				apiRes = apiRes & "-OK"
			end if
			set rE = nothing
		end if
		if request("Nuevo_EstadoID") = 5 then 'no entregado
			set rE = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI,NoEntregaMotivo from Solicitudes where ID=" & ID & " and codSeg_Empresar<>''")
			if not rE.eof then
			
			
				'Set Cmd = Server.CreateObject("ADODB.Command")
				'Cmd.Activeconnection = conn
				'Cmd.CommandText = "Solicitudes_Observadas_Alta"
				'Cmd.CommandType = 4										
				'Cmd.parameters.refresh				
				'Cmd(1) = ID
				'Cmd(2) = session("usuarioID") 
				'Cmd(3) = Motivo				 
				'Cmd(4) = NoEntregaMotivo
				'Cmd(5) = NoEntregaComentarios
				'Cmd(6) = EntregaRecepcion
				'Cmd(7) = EntregaComentarios
				'Cmd.execute,,adexecutenorecords
		
				'apiRes = Servicio_NO_Entrega(rE("codSeg_Empresar"),rE("Comentarios"),rE("FechaAPI"),rE("NoEntregaMotivo")) 
				apiRes = apiRes & "-NO"
			end if
			set rE = nothing
		end if
		'***************************************************************************************************
		
	end if
	  
	
	response.redirect backURL & "?" & apiRes
end if 
		

if ID<>"" then
	
		
	Set rs = conn.execute("select convert(varchar,FechaPrimeraVisita,100) as primeraVisita, pe.Motivo as MOTIVONOENTREGA, s.*, isnull(e.estado,'') as estado,left(campo24,3) as tipoEntrega,s.campo1 as TipoServicio,s.campo21 as Sucursal,'' as tel_area_code,'' as tel_area_number, '' as dir_piso , campo12 as dir_barrio from Solicitudes s left join estados e on e.id=s.estadoID left join Pedido_Estados_NoEntrega pe on pe.id=s.NoEntregaMotivo where s.ID=" & ID )

	ID		  = rs("ID")	
	
	NroGuia = ""
	if rs("clienteID") = 7 then NroGuia = rs("Guia_Numero")  & rs("Guia_Codigo") 
	 
	tipoAPI = false
	if rs("codSeg_Empresar")<>"" then tipoAPI = true
	
	PrimeraVisita = ""
	if rs("primeraVisita")<>"" then PrimeraVisita = rs("primeraVisita")
end if
%>
      <%
      '------------------------------------------------------------------
      ' Detalle de guía - diseño nuevo (misma lógica y mismos campos)
      '------------------------------------------------------------------
      Function gH(v)
      	gH = Server.HTMLEncode("" & v)
      End Function
      Function gFecha(d)
      	gFecha = Right("0" & Day(d),2) & "/" & Right("0" & Month(d),2) & "/" & Year(d) & " " & Right("0" & Hour(d),2) & ":" & Right("0" & Minute(d),2) & " hs"
      End Function

      if MsjValidado = "" then
      	gEstadoID = 0
      	if not IsNull(rs("estadoID")) then gEstadoID = CInt(rs("estadoID"))
      	select case gEstadoID
      		case 1     : gBadge = "ci-badge--noentregado"
      		case 2     : gBadge = "ci-badge--retiro"
      		case 3     : gBadge = "ci-badge--transito"
      		case 4     : gBadge = "ci-badge--entregado"
      		case 5     : gBadge = "ci-badge--noentregado"
      		case else  : gBadge = "ci-badge--muted"
      	end select

      	' Teléfono (misma normalización que antes)
      	if trim(rs("tel_area_code"))="" then
      		tele = replace("" & rs("d_telefono")," ","")
      		if left(tele,1) = "0" then tele = mid(tele,2,len(tele))
      		if left(tele,1) = "0" then tele = mid(tele,2,len(tele))
      	end if
      	if trim(rs("tel_area_code"))<>"" then
      		tele = replace(rs("tel_area_code")," ","")
      		if left(tele,1) = "0" then tele = mid(tele,2,len(tele))
      		if left(rs("tel_area_number"),2) = "00" then
      			tele = tele & mid(replace(rs("tel_area_number")," ",""),3,len(rs("tel_area_number")))
      		else
      			tele = tele & rs("tel_area_number")
      		end if
      	end if
      	if left(tele,2)<>"54" then tele = "549" & tele

      	if session("Cliente_Master") then
      		mwa = "Buenas tardes " & rs("d_nombre") &  ", me comunico del servicio de correo de Tarjeta Naranja. Tenemos una entrega en " & rs("d_map_ad_address") & ". Nuestro repartidor nos informó que no pudo realizar la entrega, podría confirmarnos si es correcto el domicilio por favor."
      	else
      		mwa = "Buenas tardes " & rs("d_nombre") &  ", me comunico del servicio de correo de Tarjeta Naranja. Tenemos una entrega en " & rs("d_map_ad_address") & ". Le recordamos que el envío no tiene costo a su cargo."
      	end if

      	gMapa = "https://www.google.com/maps/search/?api=1&query=" & Server.URLEncode(Trim("" & rs("d_map_ad_address")) & ", " & Trim("" & rs("dir_barrio")))

      	TipoServicio = ""
      	if rs("TipoServicio") = "016" then TipoServicio = "Con contrato"
      	if rs("TipoServicio") = "017" then TipoServicio = "Sin contrato"
      end if
      %>
      <div class="content-wrapper ci-dash">

        <section class="ci-guia-head">
          <div>
            <div class="ci-eyebrow">Env&iacute;os &middot; Detalle de gu&iacute;a</div>
            <h1 class="ci-page-title">Gu&iacute;a <span class="ci-guia-num"><%=gH(NroGuia)%></span>
              <%if MsjValidado = "" then%><span class="ci-badge <%=gBadge%>"><%=gH(rs("estado"))%></span><%end if%>
            </h1>
            <%if MsjValidado = "" then%><p class="ci-page-sub">Remitente: <strong><%=gH(rs("r_nombre"))%></strong></p><%end if%>
          </div>
          <div class="ci-page-actions">
            <a href="<%=backURL%>" class="ci-btn-ghost"><i class="fa fa-arrow-left"></i> Volver</a>
          </div>
        </section>

        <section class="content ci-content">
        <%if MsjValidado<>"" then%>
          <div class="ci-card"><div class="ci-note"><i class="fa fa-info-circle"></i><div><%=MsjValidado%></div></div></div>
        <%else%>
          <form role="form" method="post" id="formABM">
            <input type="hidden" name="boton" value="ACEPTAR">
            <input type="hidden" name="ID" value="<%=ID%>">
            <input type="hidden" name="EstadoID" value="<%=rs("estadoID")%>">
            <input type="hidden" id="Nuevo_EstadoID" name="Nuevo_EstadoID" value="">
            <input type="hidden" id="NoEntregaMotivo" name="NoEntregaMotivo" value="">
            <input type="hidden" id="NoEntregaComentarios" name="NoEntregaComentarios" value="">
            <input type="hidden" id="EntregaRecepcion" name="EntregaRecepcion" value="">
            <input type="hidden" id="EntregaComentarios" name="EntregaComentarios" value="">

            <div class="ci-guia-grid">

              <!-- Destinatario -->
              <div class="ci-card">
                <div class="ci-sec-title"><i class="fa fa-user"></i> Destinatario</div>
                <h2 class="ci-dest-name"><%=gH(rs("d_nombre"))%></h2>
                <div class="ci-info-list">
                  <div class="ci-info"><div class="ci-info__icon"><i class="fa fa-map-marker"></i></div><div><div class="ci-info__label">Direcci&oacute;n</div><div class="ci-info__value<%if Trim("" & rs("d_map_ad_address"))="" then%> is-empty<%end if%>"><%if Trim("" & rs("d_map_ad_address"))="" then%>Sin dato<%else%><%=gH(rs("d_map_ad_address"))%><%end if%></div></div></div>
                  <div class="ci-info"><div class="ci-info__icon"><i class="fa fa-building-o"></i></div><div><div class="ci-info__label">Depto / piso</div><div class="ci-info__value<%if Trim("" & rs("dir_piso"))="" then%> is-empty<%end if%>"><%if Trim("" & rs("dir_piso"))="" then%>Sin dato<%else%><%=gH(rs("dir_piso"))%><%end if%></div></div></div>
                  <div class="ci-info"><div class="ci-info__icon"><i class="fa fa-map-o"></i></div><div><div class="ci-info__label">Barrio</div><div class="ci-info__value<%if Trim("" & rs("dir_barrio"))="" then%> is-empty<%end if%>"><%if Trim("" & rs("dir_barrio"))="" then%>Sin dato<%else%><%=gH(rs("dir_barrio"))%><%end if%></div></div></div>
                  <div class="ci-info"><div class="ci-info__icon"><i class="fa fa-phone"></i></div><div><div class="ci-info__label">Tel&eacute;fono</div><div class="ci-info__value">+<%=gH(tele)%></div></div></div>
                </div>
                <%if Trim("" & rs("d_aclaraciones"))<>"" then%>
                <div class="ci-note"><i class="fa fa-sticky-note-o"></i><div><strong>Aclaraciones:</strong> <%=gH(rs("d_aclaraciones"))%></div></div>
                <%end if%>
                <div class="ci-contact">
                  <a href="https://wa.me/<%=tele%>?text=<%=mwa%>" target="_blank" class="ci-btn-wa"><i class="fa fa-whatsapp"></i> Enviar WhatsApp</a>
                  <a href="tel:+<%=tele%>" class="ci-btn-tel"><i class="fa fa-phone"></i> Llamar</a>
                  <a href="<%=gMapa%>" target="_blank" class="ci-btn-map"><i class="fa fa-location-arrow"></i> Ver en el mapa</a>
                </div>
              </div>

              <!-- Envío -->
              <div class="ci-card">
                <div class="ci-sec-title"><i class="fa fa-barcode"></i> Env&iacute;o</div>
                <div class="ci-guia-big"><span id="ci-nroguia"><%=gH(NroGuia)%></span> <button type="button" class="ci-copy-sm" title="Copiar n&uacute;mero" onclick="ciCopiarGuia(this)"><i class="fa fa-clone"></i></button></div>
                <div class="ci-kv"><span>Remitente</span><strong><%=gH(rs("r_nombre"))%></strong></div>
                <div class="ci-kv"><span>Estado</span><strong><span class="ci-badge <%=gBadge%>"><%=gH(rs("estado"))%></span></strong></div>
                <%if TipoServicio<>"" then%>
                <div class="ci-kv"><span>Tipo de servicio</span><strong><%=TipoServicio%></strong></div>
                <%end if%>
                <%if rs("FechaEntrega")<>"" then%>
                <div class="ci-kv"><span>Fecha de entrega</span><strong><%=gFecha(rs("FechaEntrega"))%></strong></div>
                <%end if%>
                <%if rs("FechaHistorico")<>"" then%>
                <div class="ci-kv"><span>Hist&oacute;rico</span><strong><%=gFecha(rs("FechaHistorico"))%></strong></div>
                <%end if%>
                <%if rs("EntregaRecepcion")<>"" then%>
                <div class="ci-kv"><span>Recibi&oacute;</span><strong><%=gH(rs("EntregaRecepcion"))%><%if rs("EntregaComentarios")<>"" then%><br><small><%=gH(rs("EntregaComentarios"))%></small><%end if%></strong></div>
                <%end if%>
                <%if rs("noEntregaMotivo")<>"" then%>
                <div class="ci-kv"><span>No entregado</span><strong><%=gH(rs("MOTIVONOENTREGA"))%><%if rs("NoEntregaComentarios")<>"" then%><br><small><%=gH(rs("NoEntregaComentarios"))%></small><%end if%></strong></div>
                <%end if%>
              </div>
            </div>

            <!-- Registrar retiro / entrega -->
            <%if rs("estadoID")<>4 and rs("estadoID")<>5 and rs("estadoID")<>6 and rs("estadoID")<>7 then%>
            <div class="ci-card ci-entrega">
              <%if rs("estadoID")=2 then%>
                <div class="ci-card__head"><h3><i class="fa fa-inbox"></i> Registrar retiro</h3></div>
                <label for="motivo">Comentarios del retiro</label>
                <input type="text" class="form-control" id="motivo" name="motivo" maxlength="500" required value="-">
                <div class="ci-entrega-actions">
                  <button type="submit" class="ci-btn-big ci-btn-big--ok" onclick='$("#Nuevo_EstadoID").val("3")'><i class="fa fa-check"></i> Retirado</button>
                  <button type="submit" class="ci-btn-big ci-btn-big--ko" onclick='$("#Nuevo_EstadoID").val("7")'><i class="fa fa-times"></i> No retirado</button>
                </div>
              <%else%>
                <div class="ci-card__head"><h3><i class="fa fa-check-square-o"></i> Registrar entrega</h3></div>
                <%if rs("estadoID")=3 then%>
                <label for="motivo">DNI de quien recibe el env&iacute;o</label>
                <input type="text" class="form-control" id="motivo" name="motivo" maxlength="500" required placeholder="Complete con el DNI de quien recibe el env&iacute;o">
                <%end if%>
                <div class="ci-entrega-actions">
                  <button type="button" class="ci-btn-big ci-btn-big--ok" data-toggle="modal" data-target="#modal-info"><i class="fa fa-check"></i> Entregado</button>
                  <button type="button" class="ci-btn-big ci-btn-big--ko" data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i> No entregado</button>
                </div>
              <%end if%>
            </div>
            <%end if%>

            <!-- Comentarios -->
            <div class="ci-card ci-card--gap">
              <div class="ci-sec-title"><i class="fa fa-comments-o"></i> Comentarios</div>
              <div class="ci-hist">
                <div class="ci-hist__item">
                  <div class="ci-hist__title"><i class="fa fa-inbox"></i> Retiro</div>
                  <%if Trim("" & rs("inforetiro"))="" then%><div class="ci-hist__body is-empty">Sin comentarios</div><%else%><div class="ci-hist__body"><%=rs("inforetiro")%></div><%end if%>
                </div>
                <div class="ci-hist__item">
                  <div class="ci-hist__title"><i class="fa fa-truck"></i> Entrega</div>
                  <%if Trim("" & rs("infoentrega"))="" then%><div class="ci-hist__body is-empty">Sin comentarios</div><%else%><div class="ci-hist__body"><%=rs("infoentrega")%></div><%end if%>
                </div>
              </div>
            </div>

            <!-- Solo administrador -->
            <%if session("Cliente_Master") then%>
            <div class="ci-admin">
              <div class="ci-admin__label"><i class="fa fa-lock"></i> Solo administrador</div>
              <div class="ci-admin__btns">
                <button type="button" class="ci-btn-sm ci-btn-sm--amber" data-toggle="modal" data-target="#modal-admision"><i class="fa fa-shopping-cart"></i> Admisi&oacute;n</button>
                <button type="button" class="ci-btn-sm ci-btn-sm--green" data-toggle="modal" data-target="#modal-info"><i class="fa fa-check"></i> Forzar entregado</button>
                <button type="button" class="ci-btn-sm ci-btn-sm--red" data-toggle="modal" data-target="#modal-danger"><i class="fa fa-times"></i> Forzar no entregado</button>
              </div>
            </div>
            <%end if%>
          </form>
          <script>
            function ciCopiarGuia(btn) {
              var t = document.getElementById('ci-nroguia').innerText;
              if (navigator.clipboard) navigator.clipboard.writeText(t).then(function () {
                btn.innerHTML = '<i class="fa fa-check"></i>';
                setTimeout(function () { btn.innerHTML = '<i class="fa fa-clone"></i>'; }, 1500);
              });
            }
          </script>
        <%end if%>
        </section>
      </div><!-- /.content-wrapper -->

<div class="modal modal-info fade" id="modal-info">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal" aria-label="Close">
				<span aria-hidden="true">&times;</span></button>
				<h4 class="modal-title">ENTREGADO</h4>
				</div>
				<div class="modal-body">
				 
					Recibio:
					<select name="motivoSI" id="motivoSI"  >
						<%if rs("tipoEntrega")="016" then%>
							<!--<option value="">Seleccione</option>-->
							<!--<option value="TITULAR">TITULAR</option>-->
							<option value="RECEPTOR DEFINIDO">RECEPTOR DEFINIDO</option> 
						<%else%>
							<option value="">Seleccione</option>
							<option value="TITULAR">TITULAR</option>
							<option value="SECRETARIA">SECRETARIA</option>
							<option value="COMPANERO TRABAJO">COMPANERO TRABAJO</option>
							<option value="PERSONAL DOMESTICO">PERSONAL DOMESTICO</option>
							<option value="PARIENTE">PARIENTE</option>
							<option value="GUARDIA DE SEGURIDAD">GUARDIA DE SEGURIDAD</option>
							<option value="PORTERO">PORTERO</option>
							<option value="OTRO">OTRO</option>
							<option value="RECEPTOR DEFINIDO">RECEPTOR DEFINIDO</option> 
						<%end if%>
					</select>
					<br><br>
					Comentarios:
					<input type="text" id="comentariosSI" name="comentariosSI" maxlength="100" />
				
				
				
				</div>
				<div class="modal-footer">
				<button type="button" class="btn btn-success pull-left" data-dismiss="modal">Cerrar</button>
				<button type="button" class="btn btn-success" onclick="return Finalizar(4)">Grabar</button>
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal modal-danger fade" id="modal-danger">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">&times;</span></button>
					<h4 class="modal-title">NO ENTREGADO</h4>
					</div>
					<div class="modal-body">
						<%
						set rM = conn.execute("select * from Pedido_Estados_NoEntrega  where id not in(11)")
						if not session("Cliente_Master") then set rM = conn.execute("select * from Pedido_Estados_NoEntrega  where id not in(2,11)") 
						%>
						Motivo:
						<select name="motivoNO" id="motivoNO" >
							<option value="">Seleccione</option>
							<%while not rM.eof%>
								<option value="<%=rM("ID")%>"><%=rM("Motivo")%></option>
								<%rM.movenext
							wend%>
							<!--<option value="FALTAN DATOS">FALTAN DATOS</option>
							<option value="ZONA NO ATENDIDA">ZONA NO ATENDIDA</option>
							<option value="NO EXISTE NUMERO">NO EXISTE NUMERO</option>
							<option value="NO EXISTE CALLE">NO EXISTE CALLE</option>
							<option value="SE MUDO">SE MUDO</option>
							<option value="TIT DESCONOCIDO">TIT DESCONOCIDO</option>
							<option value="SE NEGO A RECIBIR">SE NEGO A RECIBIR</option>
							<option value="DOS VISITAS">DOS VISITAS</option>
							<option value="VACACIONES">VACACIONES</option>
							<option value="FALLECIO TITULAR">FALLECIO TITULAR</option>
							<option value="ZONA PELIGROSA">ZONA PELIGROSA</option>
							<option value="PEDIDOS POR NX">PEDIDOS POR NX</option>-->
						</select>
						<%set rM = nothing%>
						<br><br>
						Comentarios:
						<input type="text" id="comentariosNO" name="comentariosNO" maxlength="100" />
						
					</div>
					<div class="modal-footer">
					<button type="button" class="btn btn-danger pull-left" data-dismiss="modal">Cerrar</button>
					<button type="button" class="btn btn-danger" onclick="return Finalizar(5)">Grabar</button>
					
					
					
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal modal-warning fade" id="modal-admision">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">&times;</span></button>
					<h4 class="modal-title">ENVIAR A ADMINSION?</h4>
					</div>
					 
					<div class="modal-footer">
					<button type="button" class="btn btn-danger pull-left" data-dismiss="modal">Cerrar</button>
					<button type="button" class="btn btn-success" onclick="return Finalizar(1)">Grabar</button>
					
					
					
				</div>
			</div>
		</div>
	</div>