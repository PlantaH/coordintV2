<%	
backURL = Application("Dominio")  & "bannersofertas/"
ID = request("ID")
pN = request("pN") 
 

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
		
	'***************************************************************************************************
	if request("Habilitado")="on" then
		Habilitado = 1
	else
		Habilitado = 0
	end if
		
	if request("ID") = "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "BAN_Banners_Ofertas_Alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh		
		Cmd(1) = Habilitado	
		Cmd(2) = request("Link") 
		Cmd(3) = request("storageDataUpload")
					
		Cmd.execute,,adexecutenorecords	
		
		response.redirect backURL 
	else
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "BAN_Banners_Ofertas_Modi"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("ID")		
		Cmd(2) = Habilitado	
		Cmd(3) = request("Link") 
		Cmd(4) = request("storageDataUpload")
														
		Cmd.execute,,adexecutenorecords	
	end if
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
	sSql = "select * from Banners_Ofertas where ID = " & ID
	set rs=conn.execute(sSql)
		
	ID		= rs("ID")	
	 
	Link = rs("Link")
	
	Banner = rs("Banner")
	 
	
	if rs("Habilitado") then
		Habilitado = " checked "
	else
		Habilitado = ""
	end if	
	 
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Banners Ofertas
            <!--<small>advanced tables</small>-->
          </h1>
          <!-- include file="botones.asp" -->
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
							<input type="hidden" name="storageDataUpload" id="storageDataUpload" value="<%=Banner%>">
							
							<div class="row">
								
								
								<div class="col-xs-12 col-lg-8">
									<div class="form-group">								
										<label>Link</label>
										<input type="text" class="form-control" name="Link" id="Link" maxlength="200" placeholder="" value="<%=Link%>" />
									</div>
								</div>

								<div class="col-xs-12 col-lg-4">
									<div class="form-group">
										<%if ID<>"" then%>
											<div class="form-img-saved">								
												<img src="./upload/bannersoferta/thumb/<%=Banner%>" id="FotoTumb" class="datatable-img-list" alt="">
												<span onclick="$('#storageDataUpload').val(''); $('#FotoTumb').attr('src','');" class="form-img-delete">
													<i class="fa fa-trash-o table-item-delete"></i> 
													<small>borrar banner</small>
												</span>
											</div>
										<%end if%>
									</div>
								</div>
							</div>			
							
							<div class="form-group">
								<div class="form-check-radio-wrapper">
									<label>Habilitado</label>
									<input type="checkbox" class="flat-blue <%=Habilitado%>" id="Habilitado" name="Habilitado" <%=Habilitado%>>
								</div>
							</div>
							
							
							<div class="box-footer">
								<button type="submit" class="btn btn-primary">Guardar</button>
								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
						  </form>
						  
						  
						</div><!-- /.box-body -->		
					<%end if%>
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
				
				<%''if ID = "" then%>
					<div class="col-xs-12 col-lg-12">
						<!-- general form elements disabled -->
						<div class="box box-warning">
							<div class="box-body body-form">
								<h2 class="lead">Subir Banner <span class="lead-span">(<strong>620px</strong> largo - <strong>340px</strong> alto)</span></h2>
								<ul class="lead-recommend-note">
									<li>Tipo de imagen: <strong>JPG</strong></li>
									<li>Recomendamos: La imagen <strong>no deber&iacute;a superar los 200 Kb</strong> <a href="<%=Application("url_optimizar_jpg")%>" target="_blank"><i class="fa fa-cog" aria-hidden="true"></i> optimizar online</a></li>
								</ul>

								<!-- The file upload form used as target for the file upload widget -->
								<%
								''Por parametro se pasa 
								''Carpeta donde se guarda la imagen y sus versiones, (si no existe se crea en el momento): data-file-set-type=""  
								''Tabla de la DDBB en donde se debe guardar: data-file-db-table="" 
								''ID de referencia para el grabado en DDBB: data-file-db-id=""
								%>
								<form class="js--fileupload" data-file-set-type="bannersoferta" method="POST" enctype="multipart/form-data">

									<!-- The fileupload-buttonbar contains buttons to add/delete files and start/cancel the upload -->
									<div class="fileupload-buttonbar">
										<div>
											<!-- The fileinput-button span is used to style the file input field as button -->
											<span class="btn btn-success fileinput-button">
													<i class="glyphicon glyphicon-plus"></i>
													<span>Agregar banner...</span>
													<input type="file" name="files[]" multiple>
											</span>
											<button type="submit" class="btn btn-primary start">
													<i class="glyphicon glyphicon-upload"></i>
													<span>Iniciar subida</span>
											</button>
											<button type="reset" class="btn btn-warning cancel">
													<i class="glyphicon glyphicon-ban-circle"></i>
													<span>Cancelar subida</span>
											</button>
											<button type="button" class="btn btn-danger delete temp-display-none">
													<i class="glyphicon glyphicon-trash"></i>
													<span>Borrar</span>
											</button>
											<input type="checkbox" class="toggle temp-display-none">
											<!-- The global file processing state -->
											<span class="fileupload-process"></span>
										</div>
										<!-- The global progress state -->
										<div class="fileupload-progress fade">
												<!-- The global progress bar -->
												<div class="progress progress-striped active" role="progressbar" aria-valuemin="0" aria-valuemax="100">
														<div class="progress-bar progress-bar-success" style="width:0%;"></div>
												</div>
												<!-- The extended global progress state -->
												<div class="progress-extended">&nbsp;</div>
										</div>
									</div>

									<div class="js--drag-zone drag-and-drop-zone">
										<div>
											Puede soltar el banner aqu&iacute; para cargarlo.
										</div>
									</div>
									
									<div class="fileupload-buttonbar">
										<div>
											<!-- The table listing the files available for upload/download -->
											<table role="presentation" class="table table-striped"><tbody class="files"></tbody></table>
										</div>
									</div>
								</form>
							</div><!-- /.box-body -->
						</div>
					</div>
					
					<!-- The blueimp Gallery widget -->
					<div id="blueimp-gallery" class="blueimp-gallery blueimp-gallery-controls" data-filter=":even">
						<div class="slides"></div>
						<h3 class="title"></h3>
						<a class="prev">‹</a>
						<a class="next">›</a>
						<a class="close">×</a>
						<a class="play-pause"></a>
						<ol class="indicator"></ol>
					</div>

				<%''end if%>

			</div>   <!-- /.row -->
			<!--</section>--><!-- /.content -->
		 
		 
      </div><!-- /.content-wrapper -->

