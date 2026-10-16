<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0

conn.execute("delete from enviosbase where NroGuia='ï»¿Nro Guia'")

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	 
		if request("EmpresaID") = 7 then
		
			if request("ModoPost")="TEST" then
				 
				MensajeError = "Guia " & request("sol_Paquete")  
				 
			end if
			
			if request("ModoPost")="FILE" then
				if request("ModoGuia") = "GUIA" then
					set rE = conn.execute("select NroGuia,remito as codSeg_Empresar ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))   as FechaControlAPI from Enviosbase where NroGuia='" &  request("sol_Paquete") & "' and Historico=0")
				else
					set rE = conn.execute("select NroGuia,remito as codSeg_Empresar ,isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127))   as FechaControlAPI from Enviosbase where Remito='" &  request("sol_Paquete") & "' and Historico=0")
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
					MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada, no existe o ya fue asignada a otro usuario."
				end if		
				set rE = nothing
			end if
			
			if request("ModoPost")="API" then
				set rE = conn.execute("select * from Solicitudes_API where Guia_Numero+ Guia_Codigo='" &  request("sol_Paquete") & "' and exportado=0")
				if not rE.eof then 
					sucursal = rE("campo21")
					if len(sucursal) = 9 then sucursal = Mid(sucursal,5,4) 
			
					conn.execute("exec Solicitudes_TarjetaNaranja_API " & rE("id") & "," & session("UsuarioID"))
					
					set rE = conn.execute("select id,codSeg_Empresar , isnull(STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaControl,127)) as FechaControlAPI,codSeg from Solicitudes where Guia_Numero+ Guia_Codigo='" &  request("sol_Paquete") & "' and Historico=0")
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
			'set rE = conn.execute("select * from Solicitudes where codSeg='" &  request("sol_Paquete") & "' and Historico=0")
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
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>Asignacion de guias</h1>
    </section>
	
	<section class="content">
	    
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true; "> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					<input type="hidden" name="EmpresaID" id="EmpresaID"  value="7"> 
					<input type="hidden" name="ModoPost" id="ModoPost"  value="FILE">
					<div class="form-group">
						
						<div class="row">									
							
							<!--<div class="col-xs-12 col-sm-1">
								<label>Tipo</label>
								<select name="ModoPost" id="ModoPost" class="form-control" required data-bv-notempty-message="El campo es requerido">
									 <option value="FILE" <%if request("ModoPost")="FILE" then%> selected <%end if%>>FILE</option>
									<option value="TEST" <%if request("ModoPost")="TEST" then%> selected <%end if%>>TEST</option>
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Empresa</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select * from Clientes where ID in (7)")
									while not pa.eof%>
										<option value="<%=pa("ID")%>" <%if cint(ClienteID)=cint(pa("ID")) then%> selected <%end if%>><%=pa("Nombre")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>-->
							
							<div class="col-xs-12 col-sm-1">
								<label>Tipo</label>
								<select name="ModoGuia" id="ModoGuia" class="form-control" required data-bv-notempty-message="El campo es requerido">
									 <option value="GUIA" <%if request("ModoGuia")="GUIA" then%> selected <%end if%>>GUIA</option>
									<option value="REMITO" <%if request("ModoGuia")="REMITO" then%> selected <%end if%>>REMITO</option>
								</select>
							</div>
							<div class="col-xs-12 col-sm-2">
								<label>Mensajero</label>
								<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="">Seleccione Mensajero</option>
									<%
									'set pa=conn.execute("select * from usuarios where estado=1 and master=0 order  by apellido,nombre ")
									set pa=conn.execute("select us.usuarioID,us.apellido,us.nombre, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from Solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112))  as cantidadAsignadas  from usuarios us where us.estado=1 and us.master=0 order  by us.apellido,us.nombre ")
									while not pa.eof%>
										<option  style="font-size:18px" value="<%=pa("usuarioID")%>" <%if cint(usuarioID)=cint(pa("usuarioID")) then%> selected <%end if%>><%=pa("apellido")%>&nbsp;<%=pa("Nombre")%>&nbsp;-&nbsp;Asignadas:<%=pa("cantidadAsignadas")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Guia o remito</label>
								<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" required />
							</div>
							<div class="col-xs-12 col-sm-6">
								<br>
								<strong ><%=msj%><strong>
							</div>
							 
							<div class="box-footer">
								 <button type="submit" class="btn btn-primary">Asignar</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<%if MensajeError<>"" then%>
		<div class="alert alert-warning alert-dismissible"> 
			<h5 style="color: black; font-size:22px; font-weight:bold;"><i class="fa fa-exclamation-triangle"></i> Atencion!</h5>
			<h5 style="color: black; font-size:18px; font-weight:bold;"><%=MensajeError%></h5> 
		</div>
		<%end if%>
		
		
		 
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
					<table width="100%" class="table" border="1">
						<tr style="background-color:#D9624C">
							<td width="80%">Mensajero</td>
							<td>Asignaciones actuales</td>
						</tr>
						<%
						totalAsignadasHoy=0
						set rAs = conn.execute("select * from(select us.nombre,us.apellido, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112)) as cantidadAsignadas from usuarios us where us.estado=1 and us.master=0 ) as t where cantidadAsignadas>0 order  by cantidadAsignadas desc , apellido,nombre ")
						while not rAs.eof
							totalAsignadasHoy = totalAsignadasHoy + rAs("cantidadAsignadas")%>
							<tr>
								<td><%=rAs("apellido")%>&nbsp;<%=rAs("nombre")%></td>
								<td><%=rAs("cantidadAsignadas")%><%if rAs("apellido")="ZONA" and rAs("nombre")="NO ATENDIDA" then%> <a href="RPT_ZonaNoAtendida.asp" target="_blank">ver sucursales</a> <%end if%></td>
							</tr>
							<%rAs.movenext
						wend
						set rAs = nothing%>
						<tr style="background-color:#C7ABA5">
							<td>Total</td>
							<td><%=totalAsignadasHoy%></td>
						</tr>
					</table>	
				</div>
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
					<table width="100%" class="table" border="1">
						<tr style="background-color:#D9624C">
							<td width="20%">Guia</td>
							<td>Direccion</td>
						</tr>
						<%
						totalPendientes=0
						set rAs = conn.execute("select * from enviosbase where historico=0 order  by fechaCarga")
						while not rAs.eof 
							totalPendientes = totalPendientes + 1%>
							<tr>
								<td><%=rAs("nroguia")%></td>
								<td><%=rAs("domicilio")%>,<%=rAs("localidad")%>,<%=rAs("provincia")%></td>
							</tr>
							<%rAs.movenext
						wend
						set rAs = nothing%>
						<tr style="background-color:#C7ABA5">
							<td>Total</td>
							<td><%=totalPendientes%></td>
						</tr>
					</table>	
				</div>
			</div>
		</div>
		 
	</section>
	

</div>

    
  