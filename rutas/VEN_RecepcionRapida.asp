<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0
MensajeError = ""
MensajeErrorNoEncontro = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	
		codSeg = request("sol_Paquete")
		if request("EmpresaID") = 7 then
			set rE = conn.execute("select * from Solicitudes where Guia_Numero+ Guia_Codigo='" &  request("sol_Paquete") & "' and Historico=0")
			
			if not rE.eof then codSeg = rE("codSeg")			 
		end if
		 
		set rE = conn.execute("select * from Solicitudes where codSeg='" &  codSeg & "' and Historico=0")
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
			conn.execute("insert into Solicitudes_Log_No_Encontradas (codSeg,guia) values('" & codSeg & "','" & request("sol_Paquete")  & "')")		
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
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
       Recepcion de guias
      </h1>
    </section>
	
	<section class="content">
	    
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				<%if MensajeErrorNoEncontro="" then%>				
				<form role="form"  method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true; "> 
				<%end if%>
					<input type="hidden" name="boton" value="ACEPTAR"> 
					<input type="hidden" name="EmpresaID" id="EmpresaID"  value="7"> 
					
					 
					<div class="form-group"  style="background-color:#E3FCBB; font-size:20px">
						
						<div class="row">
							<div class="col-xs-12 col-sm-6">
								<label><!--Leidas hoy:--> Entregadas hoy: </label>
								 
								<strong style="color:red"><%=CantHistoricoEntregadas%></strong>
							</div>	
							<div class="col-xs-12 col-sm-6">
								<label><!--Leidas hoy:--> No Entregadas hoy: </label>
								 
								<strong style="color:red"><%=CantHistoricoNoEntregadas%></strong>
							</div>
						</div>
					</div>
					<div class="form-group">
						
						<div class="row">									
							
							<!--<div class="col-xs-12 col-sm-3">
								<label>Empresa</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select * from Clientes where ID in (7)")
									while not pa.eof%>
										<option value="<%=pa("ID")%>" <%if cint(ClienteID)=cint(pa("ID")) then%> selected <%end if%>><%=pa("Nombre")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>-->
														
							<div class="col-xs-12 col-sm-2">
								<label>Estado</label>
								<select name="EstadoID" id="EstadoID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select * from estados where id in (4,5)")
									while not pa.eof%>
										<option value="<%=pa("id")%>" <%if cint(EstadoID)=cint(pa("id")) then%> selected <%end if%>><%=pa("estado")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Guia</label>
								<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" value="<%=sol_Paquete%>" required <%if MensajeErrorNoEncontro<>"" then%> style="display:none" <%end if%>  />
							</div>
							 
							<div class="col-xs-12 col-sm-7">
								<br>
								<strong style="color:red; font-size:16px"><%=msj%><strong>
							</div>
							 
							<div class="box-footer">
							 <%if MensajeErrorNoEncontro="" then%>
								 <button type="submit" class="btn btn-primary">Finalizar</button>
							<%else%>
								&nbsp;<hr>
							<%end if%> 
							</div>
							
						</div>
					</div>
					<%if MensajeErrorNoEncontro="" then%>
				   </form>
				   <%end if%> 
				</div>
								
			</div>
		</div>
		<%if MensajeError<>"" then%>
		<div class="alert alert-warning alert-dismissible"> 
			<h5 style="color: black; font-size:22px; font-weight:bold;"><i class="fa fa-exclamation-triangle"></i> Atencion!</h5>
			<h5 style="color: black; font-size:18px; font-weight:bold;"><%=MensajeError%></h5>
			<button class="btn btn-block btn-danger btn-lg" onclick="window.location='VEN_RecepcionRapida_Cambio.asp?sol_Paquete=<%=sol_Paquete%>&cambiarEstadoID=<%=cambiarEstadoID%>&modo=0'">Cambiar estado y finalizar</button>&nbsp;
			<button class="btn btn-block btn-success btn-lg" onclick="window.location='VEN_RecepcionRapida_Cambio.asp?sol_Paquete=<%=sol_Paquete%>&cambiarEstadoID=<%=cambiarEstadoID%>&modo=1'">Finalizar sin cambiar estado</button>
		</div>
		<%end if%>
		
		<%if MensajeErrorNoEncontro<>"" then%>
		<div class="alert alert-danger alert-dismissible"> 
			<h5 style="color: black; font-size:22px; font-weight:bold;"><i class="fa fa-exclamation-triangle"></i> Atencion!</h5>
			<h5 style="color: black; font-size:18px; font-weight:bold;"><%=MensajeErrorNoEncontro%></h5>
			<button class="btn btn-block btn-danger btn-lg" onclick="window.history.back()">Volver</button>&nbsp;			
		</div>
		<%end if%>
		
		
		
		
	</section>
	

</div>
 