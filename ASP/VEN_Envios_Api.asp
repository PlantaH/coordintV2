<%


PER_Alta = false


 
Permisos(75) 

if session("Cliente_Master") and session("API_ConProblemas") = "0" then
	url_exportar = "VEN_Exportar_Lista.asp"
	url_exportar_Titulo = "Exportar " & CantidadTN & " Servicios"
	
	url_purgar = "" '"VEN_Purgar_Lista.asp"
	url_purgar_Titulo =  "" '"Purgar " & CantidadTN & " Servicios"
	url_purgar_confirmar =  "" '"Desea borrar definitivamente los " & CantidadTN & " Servicios?"
end if	
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1><img src="https://coordint.hql.com.ar/upload/tnaranja.png" width="100px" >  Envios API Naranja Pendientes <%if session("API_ConProblemas") = "1" then%>CON PROBLEMAS<%end if%>
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- #include file="Botones.asp" -->
  </section>
  
  
  <!-- Main content -->
  <section class="content table-custome1">
  <%if session("API_ConProblemas") = "1" then%>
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
							
							<div class="col-xs-12 col-sm-2" >
								<label>Nro de Guia</label> 
								<input type="text" class="form-control" name="fil_NroGuia_CP" id="fil_NroGuia_CP" maxlength="20" placeholder="ingrese nro de guia ..." value="<%=session("VEN_FIL_NroGuia_CP")%>" />
							</div>
												 
							<div class="col-xs-12 col-sm-1" >
								<label>Codigo</label> 
								<input type="text" class="form-control" name="fil_Codigo_CP" id="fil_Codigo_CP" maxlength="20" placeholder="ingrese Codigo ..." value="<%=session("VEN_FIL_Codigo_CP")%>" />
							</div>
							
							<div class="col-xs-12 col-sm-1" >
								<label>Pack</label> 
								<input type="text" class="form-control" name="fil_Pack_CP" id="fil_Pack_CP" maxlength="20" placeholder="ingrese pack ..." value="<%=session("VEN_FIL_Pack_CP")%>" />
							</div>
							 
							
							<div class="col-xs-12 col-sm-2">
								<label>Destinatario</label>
								<input type="text" class="form-control" name="fil_Destinatario_CP" id="fil_Destinatario_CP" maxlength="50" placeholder="ingrese destinatario ..." value="<%=session("VEN_FIL_Destinatario_CP") %>"  />
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Direccion</label>
								<input type="text" class="form-control" name="fil_Direccion_CP" id="fil_Direccion_CP" maxlength="50" placeholder="ingrese direccion ..." value="<%=session("VEN_FIL_Direccion_CP") %>"  />
							</div>
							
							<div class="col-xs-12 col-sm-2">
								<label>Fecha Carga</label>
								<input type="text" class="form-control" name="fil_FechaCarga_CP" id="fil_FechaCarga_CP" maxlength="50" placeholder="ingrese aaaa/mm/dd" value="<%=session("VEN_FIL_FechaCarga_CP") %>"  />
							</div>
							
							<div class="col-xs-12 col-sm-2">
								 
								<button style="margin-top:22px" type="submit" class="btn btn-primary">Filtrar</button>
								
								  
							</div>
						</div>
					</div>
					</form>
				</div>
			</div>
		</div>
  
  <%end if%>
	<%if session("API_ConProblemas") = "0" then%>
		
		<div class="row">
		  <div class="col-xs-6">
			<div class="box">
			  <div class="box-body">
			   
			   <%'if session("Cliente_Master") then
			   set rIf = conn.execute("SELECT count(*) as cant, s.campo1 ,s.tipoEn   FROM  v_Solicitudes_API s where s.exportado=0 and s.ConProblema=0 and campo1='PLA01' group by s.campo1 ,s.tipoEn ")
			   while not rIf.eof %>
				<a href="enviosapi/<%=session("API_ConProblemas")%>/DEB/"><button class="btn btn-block btn-primary btn-small">PLA01 - <%=rIf("tipoEn")%>: <%=rIf("cant")%></button></a>
				<!--<button class="btn btn-block btn-warning btn-small" <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/mapainfoless/INFOLESS01/')"<%end if%>>VER EN MAPA</button>-->
				<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfolessv3/PLA01/<%=rIf("tipoEn")%>/0/0/')"<%end if%>>IMPRIMIR </button>
			   <%rIf.movenext
			   wend
			   set rIf = nothing
			   'end if%>
			   
			   <%set rIf = conn.execute("SELECT count(*) as cant, s.campo1 ,s.tipoEn   FROM  v_Solicitudes_API s where s.exportado=0 and s.ConProblema=0 and campo1='INFOLESS01' group by s.campo1 ,s.tipoEn")
			   while not rIf.eof %>
				<a href="enviosapi/<%=session("API_ConProblemas")%>/01/"><button class="btn btn-block btn-primary btn-small">INFOLESS01 - <%=rIf("tipoEn")%>: <%=rIf("cant")%></button></a>
				<!--<button class="btn btn-block btn-warning btn-small" <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/mapainfoless/INFOLESS01/')"<%end if%>>VER EN MAPA</button>-->
				<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfolessv3/INFOLESS01/<%=rIf("tipoEn")%>/0/0/')"<%end if%>>IMPRIMIR  </button>
			   <%rIf.movenext
			   wend
			   set rIf = nothing%>
			   
			   <%if   session("usuarioID")=1136 then%>
				   <%set rIf = conn.execute("SELECT count(*) as cant, s.campo1 ,s.tipoEn, s.cpfiltro FROM  v_Solicitudes_API s where s.exportado=0 and s.ConProblema=0 and campo1='INFOLESS01' group by s.campo1 ,s.tipoEn , s.cpfiltro")
				   while not rIf.eof %>
					<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfolessv3/INFOLESS01/<%=rIf("tipoEn")%>/<%=rIf("cpfiltro")%>/')"<%end if%>>IMPRIMIR CP:<%=rIf("cpfiltro")%> - CANT:<%=rIf("cant")%></button>
				   <%rIf.movenext
				   wend
				   set rIf = nothing%>
			   
			   <%end if%>
			  </div>
			 </div>
			</div>
			<div class="col-xs-6">
			<div class="box">
			  <div class="box-body">
			   <%set rIf = conn.execute("SELECT count(*) as cant, s.campo1 ,s.tipoEn FROM  v_Solicitudes_API s where s.exportado=0 and s.ConProblema=0 and campo1='INFOLESS02' group by s.campo1 ,s.tipoEn")
			   while not rIf.eof %>
				<a href="enviosapi/<%=session("API_ConProblemas")%>/02/"><button class="btn btn-block btn-primary btn-small">INFOLESS02 - <%=rIf("tipoEn")%>: <%=rIf("cant")%></button></a>
				<!--<button class="btn btn-block btn-warning btn-small" <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/mapainfoless/INFOLESS02/')"<%end if%>>VER EN MAPA</button>-->
				<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfolessv3/INFOLESS02/<%=rIf("tipoEn")%>/')"<%end if%>>IMPRIMIR</button>
			   <%rIf.movenext
			   wend
			   set rIf = nothing%>
			  </div>
			 </div>
			</div>
		</div>	
		
		<div class="row">
		  <div class="col-xs-4">
			<div class="box">
			  <div class="box-body">
			   <%set rIf = conn.execute("SELECT count(*) as cant FROM  Solicitudes_API s  where s.exportado=0 and s.ConProblema=0 and campo1='INFOLESS01'")
			   if not rIf.eof then%>
				<a href="enviosapi/<%=session("API_ConProblemas")%>/01/"><button class="btn btn-block btn-primary btn-small">INFOLESS01: <%=rIf("cant")%></button></a>
				<!--<button class="btn btn-block btn-warning btn-small" <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/mapainfoless/INFOLESS01/')"<%end if%>>VER EN MAPA</button>
				<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfoless/INFOLESS01/')"<%end if%>>IMPRIMIR</button>-->
			   <%end if
			   set rIf = nothing%>
			  </div>
			 </div>
			</div>
			<div class="col-xs-4">
			<div class="box">
			  <div class="box-body">
			   <%set rIf = conn.execute("SELECT count(*) as cant FROM  Solicitudes_API s  where s.exportado=0 and s.ConProblema=0 and campo1='INFOLESS02'")
			   if not rIf.eof then%>
				<a href="enviosapi/<%=session("API_ConProblemas")%>/02/"><button class="btn btn-block btn-primary btn-small">INFOLESS02: <%=rIf("cant")%></button></a>
				<!--<button class="btn btn-block btn-warning btn-small" <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/mapainfoless/INFOLESS02/')"<%end if%>>VER EN MAPA</button>
				<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfoless/INFOLESS02/')"<%end if%>>IMPRIMIR</button>-->
			   <%end if
			   set rIf = nothing%>
			  </div>
			 </div>
			</div>
			
			<div class="col-xs-4">
			<div class="box">
			  <div class="box-body">
			   <%set rIf = conn.execute("SELECT count(*) as cant FROM  Solicitudes_API s  where s.exportado=0 and s.ConProblema=0 and campo1='PLA01'")
			   if not rIf.eof then%>
				<a href="enviosapi/<%=session("API_ConProblemas")%>/DEB/"><button class="btn btn-block btn-primary btn-small">PLA01: <%=rIf("cant")%></button></a>
				<!--<button class="btn btn-block btn-warning btn-small" <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/mapainfoless/INFOLESS02/')"<%end if%>>VER EN MAPA</button>
				<button class="btn btn-block btn-danger btn-small"  <%if rIf("cant")>0 then%> onclick="window.open('https://nhz.com.ar/si/imprimirinfoless/INFOLESS02/')"<%end if%>>IMPRIMIR</button>-->
			   <%end if
			   set rIf = nothing%>
			  </div>
			 </div>
			</div>
		</div>	
	<%end if%>
		 
	<div class="row">
	  <div class="col-xs-12">
		<div class="box">
		  <div class="box-body">
			<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  > 
			  <thead>
				<tr>
				  <th>ID</th>
				  <th>GUIA</th>
				  <th>Lote / Sucursal</th>
				  <th>Fecha Carga</th>				  
				  
				  <th>Calle</th>
				  <th>Piso</th>
				  <th>CP</th>
				  
				  <th>Ciudad</th>
				  
				  <th>Destinatario</th>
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
  
 
   <!-- Main content -->
  <section class="content table-custome1">
   
	
	
	<!---------------------------------------------------------------------------------------------->
	<%if session("API_ConProblemas") = "1" then%>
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

										<div class="upload--lead">Exportar archivo <span class="upload--lead-span">(<strong>CON PROBLEMAS</strong>)</span></div>
										<div class="upload--file-data">
 
											
											<ul class="upload--file-infolist">
											
												<a href="EXP_Exportar_API.asp" target="_blank"><input type="button" value="EXPORTAR REGISTROS" /></a>
											 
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
	<%end if%>
	
	<!---------------------------------------------------------------------------------------------->
				
  </section>
  <!-- /.content -->
  
   
</div>
<!-- /.content-wrapper --> 