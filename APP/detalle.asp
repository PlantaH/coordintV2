<!-- #include file="includes/conn.asp" -->
<!DOCTYPE html>

<%	
 
ID = request("ID")
  
 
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
	  
	
	response.redirect "listado.asp"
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

<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <title>Coordint S.R.L.</title>
  
  <!-- Estilos del sitio -->
  <link rel="stylesheet" href="estilos.css">

  <!-- Configuración PWA / WebApp Mobile -->
  <link rel="manifest" href="manifest.json">
  <meta name="theme-color" content="#0052cc">
  
  <!-- Soporte para iOS (Safari) -->
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
  <meta name="apple-mobile-web-app-title" content="Coordint">
  <link rel="apple-touch-icon" href="https://coordint.hql.com.ar/dist/img/logo.gif?v=0.0.3">

  <!-- Registro del Service Worker -->
  <script src="pwa-init.js" defer></script>
</head>
<body>

  <!-- #include file="includes/header.asp" -->

  <main>
    <h2 style="margin-bottom: 16px; font-size: 1.5rem;">Guía - <span><%=NroGuia%></span></h2>
	<form role="form"  method="post" id="formABM">
							
	<input type="hidden" name="boton" value="ACEPTAR">
	<input type="hidden" name="ID" value="<%=ID%>">
	<input type="hidden" name="EstadoID" value="<%=rs("estadoID")%>">
	<input type="hidden" id="Nuevo_EstadoID" name="Nuevo_EstadoID" value="">
	
	<input type="hidden" id="NoEntregaMotivo" name="NoEntregaMotivo" value="">
	<input type="hidden" id="NoEntregaComentarios" name="NoEntregaComentarios" value="">
	
	<input type="hidden" id="EntregaRecepcion" name="EntregaRecepcion" value="">
	<input type="hidden" id="EntregaComentarios" name="EntregaComentarios" value="">
	
    <div class="card" style="border-top: 4px solid #f59e0b;">
     
      <!-- Layout adaptativo usando CSS Grid responsivo -->
      <div class="grid-3col" style="display: grid; grid-template-columns: 1fr 2fr 1.5fr; gap: 16px; margin-bottom: 20px;">
        <div>
          <span style="font-size: 0.8rem; color: var(--text-muted); font-weight: bold;">GUIA</span>
          <h1 style="color: #1d4ed8; font-size: 2rem;"><%=NroGuia%></h1>
        </div>
        <div>
			<%
			if trim(rs("tel_area_code"))="" then												 
				tele = replace(rs("d_telefono")," ","")											 
				if left(tele,1) = "0" then tele = mid(tele,2,len(tele))											 
				if left(tele,1) = "0" then tele = mid(tele,2,len(tele))	
			
			end if	
			
			if trim(rs("tel_area_code"))<>"" then											 
				tele = replace(rs("tel_area_code")," ","")											 
				if left(tele,1) = "0" then tele = mid(tele,2,len(tele))	
				
				if left(rs("tel_area_number"),2) = "00" then 
					tele =tele &  mid(replace(rs("tel_area_number")," ","")	,3,len(rs("tel_area_number")))											 
				else
					tele = tele & 	rs("tel_area_number")								 
				end if 									 
			end if
			
			 
			if left(tele,2)<>"54" then tele = "549" & tele
			
			mwa = "Buenas tardes " & rs("d_nombre") &  ", me comunico del servicio de correo de Tarjeta Naranja. Tenemos una entrega en " & rs("d_map_ad_address") & ". Le recordamos que el envío no tiene costo a su cargo."
			
			%>
          <p><strong>Destinatario:</strong> <%=rs("d_nombre")%></p>
          <p><strong>Dirección:</strong> <%=rs("d_map_ad_address")%></p>
		  <p><strong>Depto:</strong> <%=rs("dir_piso")%></p>
          <p><strong>Teléfono:</strong> <%=tele%></p>
          <p><strong>Barrio:</strong> <%=rs("dir_barrio")%></p>
		  <p><%=rs("d_aclaraciones")%></p>
          <p style="margin-top: 8px;">
            <a href="https://wa.me/<%=tele%>?text=<%=mwa%>" style="color: #25d366; font-weight: bold; text-decoration: none;">💬 Enviar Whatsapp</a>
          </p>
        </div>
        <div>
          <p><strong>Remitente:</strong> <%=rs("r_nombre")%></p>
          <p><strong>Estado:</strong>  <%=rs("estado")%></p>
        </div>
      </div>
	<%if rs("estadoID")=2 or rs("estadoID")=3 then%>
      <div class="form-group" style="margin-bottom: 20px;">
        <%if rs("estadoID")=2 then%>
		<label>Comentarios Retiro:</label>
        <input type="text" class="form-control" name="motivo" maxlength="500" required value="-">
		<%end if%>
		<%if rs("estadoID")=3 then%>
		<label>Comentarios Entrega:</label>
        <input type="text" class="form-control" name="motivo" maxlength="500" required placeholder="Complete con el DNI de quien recibe el envio">
		<%end if%>
      </div>
	<%end if%>
      <!-- Botones de Acción adaptables para celular -->
      <div class="actions-row" style="display: flex; justify-content: flex-end; gap: 12px;">
        <button class="btn btn-success" onclick="openModal('modalEntregado')">☑ ENTREGADO</button>
        <button class="btn btn-danger" onclick="openModal('modalNoEntregado')">✖ NO ENTREGADO</button>
      </div>
    </div>
	
	</form>
  </main>

  <!-- Modal ENTREGADO -->
  <div id="modalEntregado" class="modal-overlay">
    <div class="modal-content">
      <h3 style="margin-bottom: 16px;">ENTREGADO</h3>
      <div class="form-group">
        <label>Recibió:</label>
        <select name="motivoSI" id="motivoSI"  >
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
        </select>
      </div>
      <div class="form-group">
        <label>Comentarios:</label>
        <input type="text" id="comentariosSI" name="comentariosSI" maxlength="100" />
      </div>
      <div style="display: flex; justify-content: space-between; gap: 10px; margin-top: 20px;">
        <button class="btn btn-success" onclick="closeModal('modalEntregado')">Cerrar</button>
        <button class="btn btn-success" onclick="return Finalizar(4)">Grabar</button>
      </div>
    </div>
  </div>

  <!-- Modal NO ENTREGADO -->
  <div id="modalNoEntregado" class="modal-overlay">
    <div class="modal-content">
      <h3 style="margin-bottom: 16px;">NO ENTREGADO</h3>
      <div class="form-group">
        <%
		set rM = conn.execute("select * from Pedido_Estados_NoEntrega  where id not in(11)")
		if not session("Cliente_Master") then set rM = conn.execute("select * from Pedido_Estados_NoEntrega  where id not in(2,11)") 
		%>
		<label>Motivo:</label>
		<select name="motivoNO" id="motivoNO" >
			<option value="">Seleccione</option>
			<%while not rM.eof%>
				<option value="<%=rM("ID")%>"><%=rM("Motivo")%></option>
				<%rM.movenext
			wend%>
        </select>
		<%set rM = nothing%>
      </div>
      <div class="form-group">
        <label>Comentarios:</label>
        <input type="text" id="comentariosNO" name="comentariosNO" maxlength="100" />
      </div>
      <div style="display: flex; justify-content: space-between; gap: 10px; margin-top: 20px;">
        <button class="btn btn-danger" onclick="closeModal('modalNoEntregado')">Cerrar</button>
        <button class="btn btn-danger" onclick="return Finalizar(5)">Grabar</button>
      </div>
    </div>
  </div>

  <script>
    function openModal(id) {
      document.getElementById(id).classList.add('open');
    }
    function closeModal(id) {
      document.getElementById(id).classList.remove('open');
    }
	
	function Finalizar(estadoID){
		 
		document.getElementById("Nuevo_EstadoID").value = estadoID
		
		if (estadoID == 1){
			 
		}
		
		
		if (estadoID == 4){
			if (document.getElementById("motivoSI").value == ''){
				alert('seleccione el receptor')
				return false
			}
			document.getElementById("EntregaRecepcion").value = document.getElementById("motivoSI").value
			document.getElementById("EntregaComentarios").value = document.getElementById("comentariosSI").value
			 
		}
		
		
		if (estadoID == 5){
			if ( document.getElementById("motivoNO").value == ''){
				alert('seleccione el motivo')
				return false
			}
			document.getElementById("NoEntregaMotivo").value = document.getElementById("motivoNO").value
			document.getElementById("NoEntregaComentarios").value = document.getElementById("comentariosNO").value
			 
		}
		
	 
		document.getElementById("formABM").submit()
		
		return true
	}		

			 
         
  </script>

</body>
</html>