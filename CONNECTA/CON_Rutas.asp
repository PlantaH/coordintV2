<%
response.ContentType = "charset=iso-8859-1"

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	vR = split(request("waypoints") , ",")
	
	
	sSql = "UPDATE [dbo].[Solicitudes_recupero] "
	sSql = sSql & "SET  estadoID=4 "
	sSql = sSql & ",usuarioID =" & request("UsuarioAsignado") & " "
	sSql = sSql & ",FechaAsignado = getdate() "
	sSql = sSql & "WHERE ( [ID_OT]	in (" & request("waypoints") & ")) "
	'response.write "------------------------------------------------------------------------------------------------------------------------------------------->" & 	sSql & "<br>"	
	conn.execute(sSql)
	'response.end
	
	for i=0 to 0' ubound(vR) 
		 
	 	
		if vR(i)<>"" then
			Set Cmd = Server.CreateObject("ADODB.Command")
			Cmd.Activeconnection = conn
			Cmd.CommandText = "Solicitudes_Recupero_Asignacion"
			Cmd.CommandType = 4
									
			Cmd.parameters.refresh			
			Cmd(1) = vR(i)
			Cmd(2) = request("UsuarioAsignado") 
			'response.write "------------------------------------------------------------------------------------------------------------------------------------------->" & 	 vR(i) & "<br>"					
			'Cmd.execute,,adexecutenorecords	
			'response.write "------------------------------------------------------------------------------------------------------------------------------------------->Asigno: " & 	 vR(i) & "<br>"					
			
		end if
	next
	
	response.redirect Application("Dominio")  & "enviosrecupero/2//"

	 
	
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
        background-color: #F8F4E0;
        padding: 10px;
        overflow: scroll;
        height: 400px;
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
      <h1><img src="https://coordint.hql.com.ar/upload/conectta.png" width="100px" > Asignar Recupero
      <!--<small>advanced tables</small>--> 
    </h1>
    </section>
	
	<section class="content">
		 <form role="form"  method="post" id="formABM"> 
		<div class="row">
			<div class="col-md-12">
			
				<div id="right-panel">
					<div>
						<b>Saliendo desde:</b> <br>
						 
						<select id="start">
						 
						  <option value="Irala 1950, Buenos Aires, Argentina">Irala 1950, Buenos Aires, Argentina</option>  
									  
						</select>
						<br>
						<b>Entregas:</b> <br>
						<i>(Ctrl+Click or Cmd+Click para selecccion multiple )</i> <br>
						
						<select multiple id="waypoints" name="waypoints" style="height:150px">
						  <%set rs=conn.execute("select  distinct  id_ot,map_ad_address from Solicitudes_recupero where map_ad_address<>''   ")%>
						  <%while not rs.eof%>
							  <option value="<%=rs("id_ot")%>" selected="selected"><%=rs("map_ad_address")%></option>
							  <%rs.movenext
						  wend%>
						</select>
						
						<input type="button" id="submit" value="Generar Recorrido">
						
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
				 
					<input type="hidden" name="boton" value="ACEPTAR">
					 
					
					<div class="form-group">
						
						<div class="row">									
							 
														
							<div class="col-xs-12 col-sm-10">
								<label>Usuario</label>
								<select name="UsuarioAsignado" id="UsuarioAsignado" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="">Seleccione Mensajero</option>
									<%set pa=conn.execute("select * from usuarios where recupero=1 and estado=1")
									while not pa.eof%>
										<option value="<%=pa("usuarioID")%>"><%=pa("Nombre")%>&nbsp;<%=pa("apellido")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
							 
							 <div class="col-xs-12 col-sm-2">
								<label>Kilometros</label>
								<input type="text" class="form-control" name="Kilometros" id="Kilometros" maxlength="50" placeholder="ingrese el nombre ..." required  />
							</div>
							
							<div class="box-footer">
								<button type="submit" class="btn btn-primary">Asignar</button>
								 
							</div>
						</div>
					</div>
				   
				</div>
								
			</div>
		</div> 
		</form>
	</section>
	

</div>

    
  