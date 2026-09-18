<%
Permisos(77)

if PER_Alta then url_nuevo = "estudios-archivos-nuevo/"

cantidadReg = 0
if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	
	if request("archivo")<>"" then
		vf = split( request("archivo")&",", ",")	
		narchivo = "C:\ASP\nhz.com.ar\compservice\si\FTP_TARJETANARANJA\" &  replace(vf(i),"/","\") 
		 
		arch = "tarjetaNaranja"
		'***************************************************************************************************
		if arch = "tarjetaNaranja" then
			 vFile = split( request("archivo") , "/")
			narchivo = "C:\ASP\nhz.com.ar\compservice\si\FTP_TARJETANARANJA\" & vFile(2) 
		
		 	
			Set fs=Server.CreateObject("Scripting.FileSystemObject")
			Set f=fs.OpenTextFile(narchivo, 1)

			encabezado = 1 '--> no tiene encabezado
			do while f.AtEndOfStream = false
				linea = f.ReadLine
				if encabezado>0 then
						
					vlinea = split(linea, ";")
					 
					if vlinea(1)<>"" then	
						response.write   "---------------------------------------------------------------------------------------------------------------------------------------------->" & linea  &  "<br>"
						 

						
						Cmd.execute,,adexecutenorecords
						
						cantidadReg = cantidadReg + 1
					end if
						
				end if
				encabezado = encabezado + 1
			loop

				f.Close
			Set f=Nothing
			Set fs=Nothing
			 
			
			Set Cmd = Server.CreateObject("ADODB.Command")
			Cmd.Activeconnection = conn
			Cmd.CommandText = "Archivos_Procesar_Alta"
			Cmd.CommandType = 4
								
			Cmd.parameters.refresh
			 
			Cmd(1) = 7 'cliente narajna
			Cmd(2) = vFile(2)
			Cmd(3) = 0
			 
			Cmd.execute,,adexecutenorecords
						
			'conn.execute("exec Procesar_Naranja")
			'response.redirect  "../rutas/"
		end if
		
		if arch = "xls" then
			Set fs=Server.CreateObject("Scripting.FileSystemObject")
			Set f=fs.OpenTextFile(narchivo, 1)

			encabezado = 1 '--> no tiene encabezado
			do while f.AtEndOfStream = false
				linea = f.ReadLine
				if encabezado>0 then
						
					vlinea = split(linea, ";")
					 
					if vlinea(1)<>"" then	
						'response.write   "---------------------------------------------------------------------------------------------------------------------------------------------->" & linea  &  "<br>"
						Set Cmd = Server.CreateObject("ADODB.Command")
						Cmd.Activeconnection = conn
						Cmd.CommandText = "Solicitudes_TarjetaNaranja_CSV"
						Cmd.CommandType = 4
											
						Cmd.parameters.refresh
						
						'Primera Version'
						'Cmd(1) = replace(vlinea(1),",",".")
						'Cmd(2) = replace(vlinea(8),",",".")
						'Cmd(3) = replace(vlinea(22),",",".")
						'Cmd(4) = replace(vlinea(18),",",".")
						'Cmd(5) = replace(vlinea(28),",",".")						
						'Primera Version'
						
						'Segunda Version'
						Cmd(1) = replace(vlinea(21),",",".")
						Cmd(2) = replace(vlinea(4),",",".")
						Cmd(3) = replace(vlinea(12),",",".")
						Cmd(4) = replace(vlinea(5),",",".")
						Cmd(5) = replace(vlinea(6),",",".")	
						Cmd(6) = linea				
						'Segunda Version'

						
						Cmd.execute,,adexecutenorecords
						
						cantidadReg = cantidadReg + 1
					end if
						
				end if
				encabezado = encabezado + 1
			loop

				f.Close
			Set f=Nothing
			Set fs=Nothing
		 end if	
		'***************************************************************************************************
		
	end if
		
end if  

%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  
   
  
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1> Importar <%if cantidadReg>0 then%>Se importaron <%=cantidadReg%> registros!<%end if%>
      <!--<small>advanced tables</small>--> 
    </h1>	
    
  </section>
  
  <!-- Main content -->
  <section class="content table-custome1">
   
	
	
	<!---------------------------------------------------------------------------------------------->
	<div class="row">
		<div class="col-xs-12 col-lg-12">
			<a onclick="window.open('UPL_Uploads_Altamodi.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=500px,height=100px')">Importar Naranja</a>
		</div> 
	</div>
	<div class="row">
		<div class="col-xs-12 col-lg-12">
		
		<!-- general form elements disabled -->
		  <div class="box box-warning">			
			 
				<div class="box-body body-form">
					
					<form role="form"  method="post" id="formABM"> 
						<div class="form-group">
							<div class="row">
								<div class="col-xs-12 col-sm-12">
										
									<!-- start upload item -->							

									<div class="upload--wrapper form_col">

										<div class="upload--lead">Subir archivo <span class="upload--lead-span">(<strong>TARJETA NARANJA</strong>)</span></div>
										<div class="upload--file-data">

											<div class="upload--preview-wrapper">
												<img class="upload--preview" alt="" src="">
												<span></span>
												<a data-uploaded-full-view="" target="_blank"></a>
											</div>
											
											<ul class="upload--file-infolist">
												<li>Tipo de archivo: <strong>.csv</strong></li>
												<li>Peso m&aacute;ximo: <strong>10 Mb</strong></li>
												<li>Recomendamos: El archivo <strong>no deber&iacute;a superar los 5 Mb</strong></li>
											</ul>

										</div>

										<span class="btn btn-success fileinput-button">
											<i class="fa fa-plus" aria-hidden="true"></i>
											<span>Agregar archivo</span>
											<input type="file" name="upfile" class="upload--file" 
											data-file-path="235"
											data-file-type="doc"
											data-file-accept="."
											data-file-maxsize="10" />
										</span>
										<button type="button" class="btn btn-danger upload--delete-file disabled">
											<i class="fa fa-trash" aria-hidden="true"></i>
											<span>Borrar</span>
										</button>

										<input type="hidden" name="Archivo" class="upload--file-save" value="" />

										<div class="loaderbar-progress blue" style="display: none;">
											<span class="progress-bar"></span>
										</div>

										<div class="upload--drag-and-drop-zone">
											<div>
												Puede soltar el archivo aquí para cargarlo.
											</div>
										</div>

									</div>

								
									<!-- end upload item -->
									
								</div>	
							</div>
						</div>
						
					
						<input type="hidden" name="boton" value="ACEPTAR">
						<input type="hidden" name="ID_Item" id="ID_Item">
						<input type="hidden" name="storageDataUpload" id="storageDataUpload" value="" style="width:500px;">
						
						<div class="box-footer">
							<div style="display:none" id="aguardeDiv">Espere por favor.....</div>
							<button type="submit" class="btn btn-primary" onclick="document.getElementById('aguardeDiv').style.display = 'block'")">Guardar</button>
						</div>

					</form>
					 

				</div><!-- /.box-body -->		
			 
		  </div><!-- /.box -->

		</div><!--/.col (right) -->

	
	<!---------------------------------------------------------------------------------------------->
				
  </section>
  <!-- /.content -->
   
</div>
<!-- /.content-wrapper --> 