<%
response.ContentType = "charset=iso-8859-1"

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("SolicitudID")<>"" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "Solicitudes_Eventuales_Asignacion"
		Cmd.CommandType = 4
								
		Cmd.parameters.refresh			
		Cmd(1) = request("SolicitudID")
		Cmd(2) = request("UsuarioAsignado")
		Cmd(3) = request("sol_Precio")
								
		Cmd.execute,,adexecutenorecords	
	end if
	
end if
%>
    <style>
      #right-panel {
        font-family: 'Roboto','sans-serif';
        line-height: 30px;
        padding-left: 10px;
        margin-bottom: 20px;
      }

      #right-panel select, #right-panel input {
        font-size: 15px;
      }

      #right-panel select {
        width: 100%;
      }

      #right-panel i {
        font-size: 12px;
      }
      #directions-panel {
        margin-top: 10px;
        background-color: #FFEE77;
        padding: 10px;
        overflow: scroll;
        height: 100px;
      }

      #map {
        width: 100%;
        height: 400px;
        position: relative;
      }
    </style>
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
        <img src="https://coordint.hql.com.ar/upload/tnaranja.png" width="100px" > Asignaciones
      </h1>
    </section>
	
	<section class="content">
	   
		<div class="row">
			<div class="col-md-12">
			
				<div id="right-panel">
					<div>
						<%set rs=conn.execute("select * from solicitudes_eventuales where estadoID=1")%>
						<select id="desdehasta" onchange="CargarSolicitud(this)" >
						 <option value="0||||||||||">Seleccione</option>
						 <%while not rs.eof%>
						  <option value="<%=rs("id")%>||<%=rs("sol_paquete")%>||<%=rs("sol_km")%>||<%=rs("sol_precio")%>||<%=rs("r_map_ad_address")%>||<%=rs("d_map_ad_address")%>">Desde <%=rs("r_map_ad_address")%> hasta <%=rs("d_map_ad_address")%></option>  
							<%rs.movenext
						  wend%>			  
						</select>
						<input type="hidden" id="start" value="" />
						<input type="hidden" id="end" value="" />
						
						<input type="submit" id="submit" value="Verificar Datos">
						
					</div>
					<div id="directions-panel"></div>
				</div>
			</div>
		</div>
		<div class="row">
			<div class="col-md-12">
				<!-- ACA TENDRIA QUE ESTAR EL MAPA-->
				<div id="map"></div>
			</div>
		</div>
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM"> 
					<input type="hidden" name="boton" value="ACEPTAR">
					<input type="hidden" id="SolicitudID" name="SolicitudID"  > 
					
					<div class="form-group">
						
						<div class="row">									
							<div class="col-xs-12 col-sm-3">
								<label>Paquete</label>
								<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" readonly required />
							</div>
							<div class="col-xs-12 col-sm-3">
								<label>Precio $</label>
								<input type="text" class="form-control" name="sol_Precio" id="sol_Precio" required />
							</div>
														
							<div class="col-xs-12 col-sm-6">
								<label>Usuario</label>
								<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="">Seleccione Mensajero</option>
									<%set pa=conn.execute("select * from usuarios ")
									while not pa.eof%>
										<option value="<%=pa("usuarioID")%>"><%=pa("Nombre")%>&nbsp;<%=pa("apellido")%></option>
									<%pa.movenext
									wend%>
								</select>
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
	</section>
	

</div>

    
  