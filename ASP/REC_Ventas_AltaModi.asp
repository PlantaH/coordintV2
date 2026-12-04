<%	
backURL = Application("Dominio")  & "enviosrecupero/" & session("REC_Modo") & "//"

ID = request("ID")
pN = request("pN") 
 

if request.ServerVariables("REQUEST_METHOD")="POST" and request("esteModo")="GUARDAR" then
	 
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Recupero_Modi"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh			
	Cmd(1) = request("ID")
	Cmd(2) = request("map_ad_cityname")
	Cmd(3) = request("map_ad_countryNameShort")		
	Cmd(4) = request("map_ad_countryNameLong")
	Cmd(5) = request("map_ad_lat")	
	Cmd(6) = request("map_ad_lng")	
	Cmd(7) = request("map_ad_address")	
	Cmd(8) = request("observaciones")
	Cmd(9) = request("Fecha_Retiro")
	Cmd(10) = request("Turno_Retiro")
	
	Cmd(11) = request("TELEFONO1")
	Cmd(12) = request("TELEFONO2")
	Cmd(13) = request("TELEFONO3")
	Cmd(14) = request("TELEFONO4")
	Cmd(15) = request("MAIL")
	
	    
	Cmd.execute,,adexecutenorecords
					
	 
end if

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("esteModo")="CONTACTO" then 
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Recupero_CambioEstado"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh			
	Cmd(1) = request("ID")
	Cmd(2) = request("map_ad_cityname")
	Cmd(3) = request("map_ad_countryNameShort")		
	Cmd(4) = request("map_ad_countryNameLong")
	Cmd(5) = request("map_ad_lat")	
	Cmd(6) = request("map_ad_lng")	
	Cmd(7) = request("map_ad_address")	
	Cmd(8) = request("observaciones")
	Cmd(9) = request("Fecha_Retiro")
	Cmd(10) = request("Turno_Retiro")
	Cmd(11) = 2
	Cmd(12) = request("TELEFONO1")
	Cmd(13) = request("TELEFONO2")
	Cmd(14) = request("TELEFONO3")
	Cmd(15) = request("TELEFONO4")
	Cmd(16) = request("MAIL")
	Cmd.execute,,adexecutenorecords
	
	response.redirect backURL 
end if

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("esteModo")="COORDINADO" then 
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Solicitudes_Recupero_CambioEstado"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh			
	Cmd(1) = request("ID")
	Cmd(2) = request("map_ad_cityname")
	Cmd(3) = request("map_ad_countryNameShort")		
	Cmd(4) = request("map_ad_countryNameLong")
	Cmd(5) = request("map_ad_lat")	
	Cmd(6) = request("map_ad_lng")	
	Cmd(7) = request("map_ad_address")	
	Cmd(8) = request("observaciones")
	Cmd(9) = request("Fecha_Retiro")
	Cmd(10) = request("Turno_Retiro")
	Cmd(11) = 3
	
	Cmd(12) = request("TELEFONO1")
	Cmd(13) = request("TELEFONO2")
	Cmd(14) = request("TELEFONO3")
	Cmd(15) = request("TELEFONO4")
	Cmd(16) = request("MAIL")
	
	Cmd.execute,,adexecutenorecords
	
	response.redirect backURL 
end if

 
		

if ID<>"" then
	
	sSql = "select *  from solicitudes_recupero where ID_ot = '" & ID & "'"
	set rs=conn.execute(sSql)
		
	 
	direccionMapa = replace(rs("direccion") , "/", " ") & " " & rs("Localidad") & " " & rs("provincia")
	
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
       <section class="content-header">
		<h1><img src="https://coordint.hql.com.ar/upload/conectta.png" width="100px" > Gestion Envios - <%=direccionMapa%> 
		  <!--<small>advanced tables</small>--> 
		</h1>	
		<!-- #include file="Botones.asp" -->
	  </section>

        <!-- Main content -->
		
		
			<section class="content">
			  <div class="row">
				<div class="col-xs-12 col-lg-12">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<%if MsjValidado<>"" then%>
						<div class="box-header">
						  <h3 class="box-title"><%=MsjValidado%></h3>			  
						</div><!-- /.box-header -->
					<%else%>
					 
						<div class="box-body body-form">
						  <form role="form"  method="post" id="formABM"> 
							<input type="hidden" name="boton" value="ACEPTAR">
							<input type="hidden" name="ID" value="<%=ID%>">
							<input type="hidden" name="pN" value="<%=pN%>">
							<input type="hidden"  id="EsteModo" name="EsteModo" value="">
							 
							<!--init map info --> 
							<input type="hidden" name="map_ad_cityname" id="map_ad_cityname" value="<%=rs("provincia")%>">
							<input type="hidden" name="map_ad_countryNameShort" id="map_ad_countryNameShort" value="AR">
							<input type="hidden" name="map_ad_countryNameLong" id="map_ad_countryNameLong" value="Argentina">
							<input type="hidden" name="map_ad_lat" id="map_ad_lat" value="<%=rs("map_ad_lat")%>">
							<input type="hidden" name="map_ad_lng" id="map_ad_lng" value="<%=rs("map_ad_lng")%>">
							<input type="hidden" name="map_ad_address" id="map_ad_address" value="<%=rs("map_ad_address")%>">
							<!--end map info -->
							
							<div class="form-group">
							
								<div class="row">	
									 <div class="col-xs-12 col-sm-6">
										<label>ID_OT</label>
										<input type="text" class="form-control" name="ID_OT" id="ID_OT" value="<%=rs("ID_OT")%>"  readonly />
									</div>
									<div class="col-xs-12 col-sm-6">
										<label>FECHA_CREACION_RELACIONADA</label>
										<input type="text" class="form-control" name="FECHA_CREACION_RELACIONADA" id="FECHA_CREACION_RELACIONADA" value="<%=rs("FECHA_CREACION_RELACIONADA")%>"  readonly />
									</div>
								</div>
								
								<div class="row">
									 <div class="col-xs-12 col-sm-3">
										<label>ID_CLIENTE</label>
										<input type="text" class="form-control" name="ID_CLIENTE" id="ID_CLIENTE" value="<%=rs("ID_CLIENTE")%>"  readonly />
									</div>
								 	<div class="col-xs-12 col-sm-6">
										<label>NOMBRE_CLIENTE</label>
										<input type="text" class="form-control" name="NOMBRE_CLIENTE" id="NOMBRE_CLIENTE" value="<%=rs("NOMBRE_CLIENTE")%>"  readonly />
									</div>								 
									<div class="col-xs-12 col-sm-3">
										<label>DNI</label>
										<input type="text" class="form-control" name="DNI" id="DNI" value="<%=rs("DNI")%>"  readonly />
									</div>
									
								</div>
							
								<div class="row">	 
									<div class="col-xs-12 col-sm-2">
									  <label>TELEFONO1</label>
									  <input type="text" class="form-control" name="TELEFONO1" id="TELEFONO1" value="<%=rs("TELEFONO1")%>"    />
									</div>
									<div class="col-xs-12 col-sm-2">
									  <label>TELEFONO2</label>
									  <input type="text" class="form-control" name="TELEFONO2" id="TELEFONO2" value="<%=rs("TELEFONO2")%>"    />
									</div>
								 	<div class="col-xs-12 col-sm-2">
									  <label>TELEFONO3</label>
									  <input type="text" class="form-control" name="TELEFONO3" id="TELEFONO3" value="<%=rs("TELEFONO3")%>"    />
									</div>
									<div class="col-xs-12 col-sm-2">
									  <label>TELEFONO4</label>
									  <input type="text" class="form-control" name="TELEFONO4" id="TELEFONO4" value="<%=rs("TELEFONO4")%>"    />
									</div>	
									<div class="col-xs-12 col-sm-4">
									  <label>EMAIL</label>
									  <input type="text" class="form-control" name="MAIL" id="MAIL" value="<%=rs("MAIL")%>"    />
									</div>	
									 
								</div>
								 
								
								<div class="row">
									<%
									DIRECCION = rs("DIRECCION")
									if rs("map_ad_address")<>"" then DIRECCION = rs("map_ad_address")
									%> 
								 	<div class="col-xs-12 col-sm-4">
										<label>LOCALIDAD</label>
										<input type="text" class="form-control" name="LOCALIDAD" id="LOCALIDAD" value="<%=rs("LOCALIDAD")%>"  readonly />
									</div>								 
									<div class="col-xs-12 col-sm-6">
										<label>DIRECCION</label>
										<input type="text" class="form-control" name="DIRECCION" id="DIRECCION" value="<%=DIRECCION%>"  readonly />
									</div>
									<div class="col-xs-12 col-sm-2">
										<label>CODIGO_POSTAL</label>
										<input type="text" class="form-control" name="CODIGO_POSTAL" id="CODIGO_POSTAL" value="<%=rs("CODIGO_POSTAL")%>"  readonly />
									</div>
									
								</div>
								
								<div class="row">	
									<div class="col-xs-12 col-sm-12">
									
										<%
										Latitud = rs("Latitud")
										Longitud = rs("Longitud")
										
										if rs("map_ad_lat")<>"" then  Latitud = rs("map_ad_lat")
										if rs("map_ad_lng")<>"" then  Longitud = rs("map_ad_lng")
										 
										
										%>

										<label>Ubicaci&oacute;n <i class="fa fa-map-marker" aria-hidden="true"></i></label>
										<div class="map--ad-imglink">
											<a href="#" data-toggle="modal" data-target="#gmapsModal" id="map_ad_imglink">
												<img src="https://maps.googleapis.com/maps/api/staticmap?markers=<%=Latitud%>,<%=Longitud%>&size=200x120&;zoom=14&key=<%=Application("GmapKey")%>" data-key="<%=Application("GmapKey")%>" alt="" />												 
											</a>
											<div class="map--ad-imglink-latlong">
												<span>Latitud: <strong id="map_ad_latlink"><%=Latitud%></strong></span>
												<span>Longitud: <strong id="map_ad_lnglink"><%=Longitud%></strong></span>
											</div>
										</div>

									</div>
								</div>		
								<div class="row">								
									<div class="col-xs-6 col-sm-3">
										<label>Fecha Retiro</label>
										<input type="date" class="form-control" name="Fecha_Retiro" id="Fecha_Retiro" tabindex="1" value="<%=rs("Fecha_Retiro")%>"   />										
									</div>
									<div class="col-xs-6 col-sm-3">
										<label>Turno Retiro</label>
										<input type="text" class="form-control" name="Turno_Retiro" id="Turno_Retiro" value="<%=rs("Turno_Retiro")%>"    />
									</div>
								</div>
								<div class="row">
									 
								 	<div class="col-xs-12 col-sm-12">
										<label>OBSERVACIONES</label>
										<textarea class="form-control" name="OBSERVACIONES" rows="6"><%=rs("OBSERVACIONES")%></textarea>
									 
									</div>		
									
								</div> 
							</div>
							<%
							set rE = conn.execute("select ITEMS_ID, TIPO_EQUIPO, gama, NUMERO_SERIE,contrato from Solicitudes_Recupero where id_ot='" & ID & "'")
							if not rE.eof then%>
							<div class="row">
							  <div class="col-xs-12">
								<div class="box">
								  <div class="box-body">
									<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  > 
									  <thead>
										<tr>
										  <th>ITEMS_ID</th>
										  <th>TIPO_EQUIPO</th>
										  <th>GAMA</th>
										  <th>NUMERO_SERIE</th>				  
										  <th>CONTRATO</th>
										 </tr>
									  </thead> 
									  <%while not rE.eof%>
										<tr>
										  <td><%=rE("ITEMS_ID")%></td>
										  <td><%=rE("TIPO_EQUIPO")%></td>
										  <td><%=rE("GAMA")%></td>
										  <td><%=rE("NUMERO_SERIE")%></td>				  
										  <td><%=rE("CONTRATO")%></td>
										 </tr>
										<%rE.movenext
									  wend%>
							  
									</table>
								  </div>
								  <!-- /.box-body --> 
								</div>
								<!-- /.box --> 
								
							  </div>
							  <!-- /.col --> 
							</div>
							<%end if
							set rE = nothing%>
				  
							<div class="box-footer">
								<!--
								<%if session("Cliente_Master") then%>
								<button type="submit" class="btn btn-danger"  onclick="return CancelarServicio()">Cancelar Servicio</button>
								<input type="hidden" name="MODO_ESTADO_CANCELA" id="MODO_ESTADO_CANCELA" value="">
								<%end if%>
								--> 
								 
								<%if session("Cliente_Master") and  estadoID="2"    then
									set pa=conn.execute("select  us.telefono  from usuarios us where us.usuarioID=" & usuarioID & " and  us.telefono<>'' ")
									if not pa.eof then 
										tele = pa("telefono")
										mwa = "*Tenes un envio para retirar en " & estaDireccionRetiro & " El " & Fecha_Retiro & " a las " & Horario_Retiro &  " Entra para indicar que estas en camino https://nhz.com.ar/si/ *" %>		
										<i class="fa fa-whatsapp" style="color:green"></i>
										<a class="text-decoration-none" href="https://wa.me/<%=tele%>?text=<%=mwa%>" style="color:green" target="_blank">Enviar Whatsapp</a>
									<%end if
								end if%>
								
								
								<%if rs("estadoID")="1" then%>
								<button type="submit" class="btn btn-danger"  onclick="return CambiarEstado('CONTACTO')">CONTACTADO</button>							 
								<%end if%>
								
								<%if rs("estadoID")="2" then%>
								<button type="submit" class="btn btn-success"  onclick="return CambiarEstado('COORDINADO')">COORDINADO</button>							 
								<%end if%>
								
								<%if estadoID="12" then%>
								<button type="submit" class="btn btn-info"  onclick="return CambiarEstado('')">Retirado</button>
								<input type="hidden" name="MODO_ESTADO" value="R">
								<%end if%>
								
								<%if estadoID="3" then%>
								<button type="submit" class="btn btn-success"  onclick="return CambiarEstado('4')">Entregado</button>
								<button type="submit" class="btn btn-danger"  onclick="return CambiarEstado('5')">No Entregado</button>
								<input type="hidden" name="MODO_ESTADO" value="E">
								<input type="hidden" name="MODO_Entregado" id="MODO_Entregado" value="">
								<%end if%>
								
								<%if (estadoID="4" or  estadoID="5"  or  estadoID="6") and historico=0 then%>
								<button type="submit" class="btn btn-info"  onclick="return CambiarEstado('')">Finalizado</button>
								<input type="hidden" name="MODO_ESTADO" value="F">
								<%end if%>
								
								<%if session("Cliente_Master")   then%>								
									<button type="submit" class="btn btn-info"  onclick="return CambiarEstado('GUARDAR')" >GUARDAR</button>
								<%end if%>
								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
							
							
						  </form>
						  
						   
						  </div><!-- /.box -->
						</div><!-- /.box-body -->		
					<%end if%>
					
					
					
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			<!--</section>--><!-- /.content -->
		 
		 
      </div><!-- /.content-wrapper -->

	 
<!-- Modal Mapa -->
	<div class="modal fade" id="gmapsModal" tabindex="-1" role="dialog" aria-labelledby="gmapsModalLabel" aria-hidden="true">

		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
					<h4 class="modal-title" id="myModalLabel">Ubicar en el mapa</h4>
				</div>
 
				<div class="modal-body" id="mapAdLocation">

					<div class="map--ad-search-bar">
							<div class="input-group col-md-12">
									<input type="text" id="map_ad_search_bar" class="form-control input-lg" placeholder="Buscar" value="<%=direccionMapa%>" />
									<span class="input-group-btn">
											<button class="btn btn-info btn-lg" type="button">
													<i class="glyphicon glyphicon-search"></i>
											</button>
									</span>
							</div>
					</div>

					<div class="map--ad-search-mapwindow" id="mapPunInt"></div>

				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Cerrar</button> 
				</div>
			</div>
		</div>
	</div>
	<!-- -->
