<%


PER_Alta = false


 
if session("TEC_Modo") = 1 then
	session("TEC_EstadoID_Lista")  = ""
	session("TEC_EstadoTrackID_Lista") = ""
	Permisos(1072)
	tit = " - Activos"
end if

'if session("TEC_Modo") = 2 then 
'	session("TEC_EstadoID_Lista")  = ""
'	session("TEC_EstadoTrackID_Lista") = ""
'	Permisos(70)
'	tit = " - Scaneados"
'end if
'if session("TEC_Modo") = 3 then 
'	session("TEC_EstadoID_Lista")  = ""
'	session("TEC_EstadoTrackID_Lista") = ""
'	Permisos(71)
'	tit = " - Exportados"
'end if
'if session("TEC_Modo") = 4 then 
'	session("TEC_EstadoID_Lista")  = ""
'	session("TEC_EstadoTrackID_Lista") = ""
'	Permisos(73)
'	tit = " - Cerrados"
'end if

'if session("TEC_Modo") = 22 then 
'	session("TEC_EstadoID_Lista")  = ""
'	session("TEC_EstadoTrackID_Lista") = ""
'	Permisos(72)
'	tit = " - Finalizados - NO ENTREGADOS"
'
'	url_exportar = "EXP_Exportar_Lista.asp"
'	url_exportar_Titulo = "Exportar Servicios"
'end if
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/telecom.png" width="100px" > Envios <%=tit%> 
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- #include file="Botones.asp" -->
  </section>
  
  <!-- Main content -->
  <section class="content table-custome1"> 
	<% 
		if session("TEC_Modo") <> 22 then%>
		<div class="row">
			<div class="col-xs-12">
				<div class="box"> 
					<div class="form-group">	
					<form role="form"  method="post" id="formABM"> 
						<input type="hidden" name="boton" value="ACEPTAR">
						<div class="row">
							<div class="col-xs-12 col-sm-12"> 
								 &nbsp;
							</div>
						</div>
						<div class="row">	
							
							<div class="col-xs-12 col-sm-1" >
								<label>Nro de Guia</label> 
								<input type="text" class="form-control" name="fil_NroGuia" id="fil_NroGuia" maxlength="20" placeholder="ingrese nro de guia ..." value="<%=session("TEC_FIL_NroGuia")%>" />
							</div>
							
							 
							
							<div class="col-xs-12 col-sm-1">
								<label>Destinatario</label>
								<input type="text" class="form-control" name="fil_Destinatario" id="fil_Destinatario" maxlength="50" placeholder="ingrese destinatario ..." value="<%=session("TEC_FIL_Destinatario") %>"  />
							</div>
							<div class="col-xs-12 col-sm-1">
								<label>Estado</label>
								<input type="text" class="form-control" name="fil_Estado" id="fil_Estado" maxlength="50" placeholder="ingrese estado ..." value="<%=session("TEC_FIL_Estado") %>"  />
							</div>
							<div class="col-xs-12 col-sm-2">
								<label>Carga</label>
								<input type="date" class="form-control" name="fil_FechaCarga" id="fil_FechaCarga" tabindex="1" value="<%=session("TEC_FIL_FechaCarga_Val")%>"  />
							</div>
							<div class="col-xs-12 col-sm-2">
								<label>Finalizado</label>
								<input type="date" class="form-control" name="fil_FechaFinalizado" id="fil_FechaFinalizado" tabindex="1" value="<%=session("TEC_FIL_FechaFinalizado_Val")%>"  />
							</div>
							<%if session("TEC_Modo") = 4 then 
								set rPe = conn.execute("select distinct periodo from cierres order by periodo desc")%>
								<div class="col-xs-12 col-sm-1">
									<label>Cierre</label>
									<select class="form-control" name="fil_Cierre" id="fil_Cierre" maxlength="50"    >
										<option value="" <%if ""=cstr(session("TEC_FIL_Cierre")) then%> selected <%end if%>>Seleccione</option>
										<%while not rPe.eof%>
											<option value="<%=rPe("periodo")%>" <%if cstr(rPe("periodo"))=cstr(session("TEC_FIL_Cierre")) then%> selected <%end if%>><%=rPe("periodo")%></option>
											<%rPe.movenext
										wend%>
									</select>
								</div>
							
								<%set rPe = nothing
							end if%>
							<div class="col-xs-12 col-sm-2">
								 
								<button style="margin-top:22px" type="submit" class="btn btn-primary">Filtrar</button>
								
								<%if session("VE_FIL_Exportar") then%><button style="margin-top:22px" type="button" class="btn btn-warning" onclick="window.open('TEC_Exportar_Reporte.asp')">Exportar</button><%end if%>
								 
							</div>
						</div>
					</div>
					</form>
				</div>
			</div>
		</div>
	
		<%end if
	 %>
	<div class="row">
	  <div class="col-xs-12">
		<div class="box">
		  <div class="box-body">
			<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  > 
			  <thead>
				<tr>
				  <th>ID</th>
				  <th>GUIA</th>
				  <th>Lote</th>
				  <th>Fecha Carga</th>				  
				  <th>Direccion</th>
				  <th>Destinatario</th>
				  <th>Asignado</th>
				  <th>Estado</th>
				  <th>Finalizado</th>
				  <%if  not session("Cliente_Master") then%>
						<th>Ret</th>
				  <%else%>
						<th>Dif</th>
				  <%end if%>
				  <th>Cierre</th>
				  <th></th> 
			     <th></th> 				  
				</tr>
			  </thead> 
	  
			</table>
		  </div>
		  <!-- /.box-body --> 
		</div>
		<!-- /.box --> 
		
	  </div>
	  <!-- /.col --> 
	</div>
	<!-- /.row --> 
  </section>
  <!-- /.content -->
  
<%if session("TEC_Modo") = 22 then 
	Cod16 = 0
	set rs = conn.execute("select  left(replace((convert(varchar(max),linea)),'ï»¿',''),3) as linea, count(*)  as cantidad from Solicitudes where estadoID in (4,5,7) and exportado=0 and historico=1 and (left(replace((convert(varchar(max),linea)),'ï»¿','') ,3) = '016' or campo1='016') group by left(replace((convert(varchar(max),linea)),'ï»¿','') ,3)")
	if not rs.eof then Cod16 = rs("cantidad")

	Cod17 = 0
	set rs = conn.execute("select  left(replace((convert(varchar(max),linea)),'ï»¿',''),3) as linea, count(*)  as cantidad from Solicitudes where estadoID in (4,5,7) and exportado=0 and historico=1 and (left(replace((convert(varchar(max),linea)),'ï»¿','') ,3) = '017' or campo1='017') group by left(replace((convert(varchar(max),linea)),'ï»¿','') ,3)")
	if not rs.eof then Cod17 = rs("cantidad")

	ParaCerrar = 0
	set rs = conn.execute("select count(*) as cantidad from Solicitudes where exportado=1 and historico=1 and cierreID=0")
	if not rs.eof then ParaCerrar = rs("cantidad")
	set rs = nothing%>
   <!-- Main content -->
  <section class="content table-custome1">
   
	
	
	<!---------------------------------------------------------------------------------------------->
	
	<div class="row">
		<div class="col-xs-12 col-lg-12">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">			
			 
				<div class="box-body body-form">
					
					 
						<div class="form-group">
							<div class="row">
								<div class="col-xs-12 col-sm-12">
										
									<!-- start upload item -->							
									<form id="frmCerrar" action="EXP_Cerrar.asp">
									<div class="upload--wrapper form_col">

										<div class="upload--lead">Exportar archivo <span class="upload--lead-span">(<strong>TARJETA NARANJA</strong>)</span></div>
										<div class="upload--file-data">
 
											
											<ul class="upload--file-infolist">
											
												<%if Cod16<>0 then%><a href="EXP_Exportar_File.asp?tipo=016" target="_blank"><%end if%><input type="button" value="EXPORTAR COD 16: <%=Cod16%> registros" /><%if Cod16<>0 then%></a><%end if%>
											&nbsp;	&nbsp;
												<%if Cod17<>0 then%><a href="EXP_Exportar_File.asp?tipo=017" target="_blank"><%end if%><input type="button" value="EXPORTAR COD 17: <%=Cod17%> registros" /><%if Cod17<>0 then%></a><%end if%>
											&nbsp;	&nbsp;
												<%if Cod16=0 and Cod17=0 then%>	
													
													<select name="mes">
														<%for i=1 to 12%>
														<option value="<%=i%>" <%if i=month(date) then response.write " selected " end if%>><%=right(i+100,2)%></option>
														<%next%> 
													</select>
													
													<select name="ano">
														<option value="<%=year(date)%>" selected><%=year(date)%></option>
														<option value="<%=year(date)+1%>"><%=year(date)+1%></option>
													</select>
													
													<button class="btn-danger" onclick="CerrarPeriodo();return false;">CERRAR PERIODO - REGISTROS <%=ParaCerrar%></button>
												<%end if%>
											</ul>

										</div>

										 

									</div>
									</form>
								
									<!-- end upload item -->
									
								</div>	
							</div>
						</div>
						
					
						 
					
					 

				</div><!-- /.box-body -->		
			 
		  </div><!-- /.box -->

		</div><!--/.col (right) -->

	
	<!---------------------------------------------------------------------------------------------->
				
  </section>
  <!-- /.content -->
  <%end if%>
   
</div>
<!-- /.content-wrapper --> 