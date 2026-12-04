<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	 
		if request("EmpresaID") = 7 then
		
			if request("ModoPost")="TEST" then
				 
					MensajeError = "Guia " & request("sol_Paquete")  
				 
			end if
			
			if request("ModoPost")="EXT" then
				set rE = conn.execute("select codSeg_Empresar ,STUFF(CONVERT(VARCHAR(50),FechaControl, 127) ,20,4,'') as FechaControlAPI from Solicitudes where usuarioid=" & session("UsuarioID") &" and Guia_Numero+ Guia_Codigo='" &  request("sol_Paquete") & "' and Historico=0")
				if not rE.eof then
					Set Cmd = Server.CreateObject("ADODB.Command")
					Cmd.Activeconnection = conn
					Cmd.CommandText = "Solicitudes_Asignacion_Externa"
					Cmd.CommandType = 4
											
					Cmd.parameters.refresh			
					Cmd(1) = request("UsuarioAsignado")
					Cmd(2) = request("sol_Paquete")
					Cmd(3) = request("EmpresaID")
											
					Cmd.execute,,adexecutenorecords	
					msj = "Guia " & request("sol_Paquete") & " asignada."					
					 
				else
					MensajeError = "Error. Guia " & request("sol_Paquete") & " finalizada, no existe o ya fue asignada a otro usuario."
				end if		
				set rE = nothing
			end if
			 
		 
		end if
	end if
	
	usuarioID = request("UsuarioAsignado")
end if
%>
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1><img src="https://coordint.hql.com.ar/upload/tnaranja.png" width="100px" > Asignacion externa</h1>
    </section>
	
	<section class="content">
	    
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true; "> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					<input type="hidden" name="EmpresaID" id="EmpresaID"  value="7"> 
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-1">
								<label>Modo</label>
								<select name="ModoPost" id="ModoPost" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="EXT" <%if request("ModoPost")="EXT" then%> selected <%end if%>>Externa</option>
								</select>
							</div>
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Usuario</label>
								<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="">Seleccione Mensajero</option>
									<%									
									set pa=conn.execute("select us.usuarioID,us.apellido,us.nombre, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from Solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112))  as cantidadAsignadas  from usuarios us where us.estado=1 and us.master=0 and us.AsignadorExternoID=" & session("UsuarioID") & " order  by us.apellido,us.nombre ")
									while not pa.eof%>
										<option  style="font-size:18px" value="<%=pa("usuarioID")%>" <%if cint(usuarioID)=cint(pa("usuarioID")) then%> selected <%end if%>><%=pa("apellido")%>&nbsp;<%=pa("Nombre")%>&nbsp;-&nbsp;Asignadas:<%=pa("cantidadAsignadas")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Paquete</label>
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
			<div class="col-md-6">
			
				<div class="box-body body-form">
					<table width="100%" class="table" border="1">
						<tr style="background-color:#F39C12">
							<td>Usuario</td>
							<td>Asignadas hoy</td>
						</tr>
						<%set rAs = conn.execute("select * from(select us.usuarioid, us.nombre,us.apellido, (select count( convert(varchar,FechaAsignado,112) ) as cantidadAsignadas from Solicitudes where UsuarioID=us.UsuarioID and convert(varchar,FechaAsignado,112) = convert(varchar,getdate(),112)) as cantidadAsignadas from usuarios us where us.estado=1 and us.master=0 ) as t where cantidadAsignadas>0 and usuarioID=" &session("UsuarioID")  &"  order  by cantidadAsignadas desc , apellido,nombre ")
						while not rAs.eof%>
							<tr>
								<td><%=rAs("apellido")%>&nbsp;<%=rAs("nombre")%></td>
								<td><%=rAs("cantidadAsignadas")%></td>
							</tr>
							<%rAs.movenext
						wend
						set rAs = nothing%>
					</table>	
				</div>
			</div>
		</div>
		 
	</section>
	

</div>

    
  