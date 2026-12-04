<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0
MensajeError = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	
		codSeg = request("sol_Paquete")
		if request("EmpresaID") = 7 then
			set rE = conn.execute("select * from Solicitudes where Guia_Numero+ Guia_Codigo='" &  request("sol_Paquete") & "' and Historico=1 and estadoID<>11")
			
			if not rE.eof then
				codSeg = rE("codSeg")		

							'''''
				set rE = conn.execute("select * from Solicitudes where codSeg='" &  codSeg & "'  and Historico=1  and estadoID<>11")
				if not rE.eof then
					
					if rE("estadoID") = 5  then
						if request("EstadoID") = "10" then
							Set Cmd = Server.CreateObject("ADODB.Command")
							Cmd.Activeconnection = conn
							Cmd.CommandText = "Solicitudes_Rezago"
							Cmd.CommandType = 4
													
							Cmd.parameters.refresh		 
							Cmd(1) = codSeg
							 
													
							Cmd.execute,,adexecutenorecords	
							msj = "Guia " & request("sol_Paquete") & " en rezago."
						end if
						
						if request("EstadoID") = "11" then
							Set Cmd = Server.CreateObject("ADODB.Command")
							Cmd.Activeconnection = conn
							Cmd.CommandText = "Solicitudes_ConProblema"
							Cmd.CommandType = 4
													
							Cmd.parameters.refresh		 
							Cmd(1) = codSeg
							 
													
							Cmd.execute,,adexecutenorecords	
							msj = "Guia " & request("sol_Paquete") & " en rezago."
						end if
					end if
					
					'''''''''''''''''''
					set rEt = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,'') as FechaAPI,NoEntregaMotivo from Solicitudes where ID=" & rE("ID") & " and codSeg_Empresar<>''")
					if not rEt.eof then
						apiRes = Servicio_NO_Entrega(rEt("codSeg_Empresar"),rEt("Comentarios"),rEt("FechaAPI"),1) 
						apiRes = apiRes & "-NO"
					end if
					set rEt = nothing
					''''''''''''''''''''''''					
					
				else
					msj = "Guia " & codSeg & " no se encontro."
				end if
				''''
			else
				msj = "Guia " & codSeg & " no esta en historico."
			end if
		end if
		
		
		set rE = nothing
	end if
	
	EstadoID = request("EstadoID")
end if
%>
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
        <img src="https://coordint.hql.com.ar/upload/tnaranja.png" width="100px" > Recepcion rápida
      </h1>
    </section>
	
	<section class="content">
	    
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM"> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Empresa</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select * from Clientes where ID in (7)")
									while not pa.eof%>
										<option value="<%=pa("ID")%>" <%if cint(ClienteID)=cint(pa("ID")) then%> selected <%end if%>><%=pa("Nombre")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
														
							<div class="col-xs-12 col-sm-3">
								<label>Estado</label>
								<select name="EstadoID" id="EstadoID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select * from estados where id in (10,11)")
									while not pa.eof%>
										<option value="<%=pa("id")%>" <%if cint(EstadoID)=cint(pa("id")) then%> selected <%end if%>><%=pa("estado")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Paquete</label>
								<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" value="<%=sol_Paquete%>" required />
							</div>
							<div class="col-xs-12 col-sm-3">
								<br>
								<%=msj%>
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary">Finalizar</button>
								 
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
			<button class="btn btn-block btn-danger btn-lg" onclick="window.location='VEN_RecepcionRapida_Cambio.asp?sol_Paquete=<%=sol_Paquete%>&cambiarEstadoID=<%=cambiarEstadoID%>&modo=0'">Cambiar estado y finalizar</button>&nbsp;
			<button class="btn btn-block btn-success btn-lg" onclick="window.location='VEN_RecepcionRapida_Cambio.asp?sol_Paquete=<%=sol_Paquete%>&cambiarEstadoID=<%=cambiarEstadoID%>&modo=1'">Finalizar sin cambiar estado</button>
		</div>
		<%end if%>
		
		
		
	</section>
	

</div>
 