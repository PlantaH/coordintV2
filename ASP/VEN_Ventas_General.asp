<%
PER_Alta = false
url_exportar = "EXP_Exportar_CodigoPostal.asp"
url_exportar_Titulo = "Exportar Por Codigo Postal"
url_exportar_2 = "VEN_Ventas_General_Reporte.asp"
url_exportar_2_Titulo = "Exportar Resultado"
Permisos(130)

'------------------------------------------------------------------
' Guías - filtros (diseño nuevo, mismos campos)
'------------------------------------------------------------------
Function gvH(v)
	gvH = Server.HTMLEncode("" & v)
End Function

' fecha guardada como aaaa/mm/dd -> aaaa-mm-dd para el calendario
fFechaInput = Replace("" & session("VEN_FIL_FechaCarga_G"), "/", "-")
fFechaTxt = ""
if Len("" & session("VEN_FIL_FechaCarga_G")) = 10 then
	fFechaTxt = Mid(session("VEN_FIL_FechaCarga_G"), 9, 2) & "/" & Mid(session("VEN_FIL_FechaCarga_G"), 6, 2) & "/" & Left(session("VEN_FIL_FechaCarga_G"), 4)
else
	fFechaTxt = "" & session("VEN_FIL_FechaCarga_G")
end if

opcionesEstadoG = ""
On Error Resume Next
set rEs = conn.execute("select id, estado from estados order by id")
if Err.Number = 0 then
	while not rEs.eof
		sel = ""
		if LCase(Trim("" & rEs("estado"))) = LCase(Trim("" & session("VEN_FIL_Estado_G"))) then sel = " selected"
		opcionesEstadoG = opcionesEstadoG & "<option value=""" & gvH(rEs("estado")) & """" & sel & ">" & gvH(rEs("estado")) & "</option>"
		rEs.movenext
	wend
	rEs.close
end if
set rEs = nothing
Err.Clear
On Error Goto 0

Function chipFiltro(titulo, valor, clave)
	if "" & valor = "" then
		chipFiltro = ""
	else
		chipFiltro = "<span class=""ci-fchip""><b>" & titulo & ":</b> " & gvH(valor) & " <a href=""VEN_Ventas_General.asp?quitar=" & clave & """ title=""Quitar filtro"">&times;</a></span>"
	end if
End Function
chips = chipFiltro("Gu&iacute;a", session("VEN_FIL_NroGuia_G"), "guia") & _
	chipFiltro("Destinatario", session("VEN_FIL_Destinatario_G"), "dest") & _
	chipFiltro("Direcci&oacute;n", session("VEN_FIL_Direccion_G"), "dir") & _
	chipFiltro("Estado", session("VEN_FIL_Estado_G"), "estado") & _
	chipFiltro("Cargada el", fFechaTxt, "fecha")
%>
<div class="content-wrapper ci-dash">

	<section class="ci-page-head">
		<div>
			<div class="ci-eyebrow">Env&iacute;os &middot; Consulta</div>
			<h1 class="ci-page-title">Gu&iacute;as</h1>
			<p class="ci-page-sub">Busc&aacute; cualquier gu&iacute;a por n&uacute;mero, destinatario, direcci&oacute;n, estado o fecha de carga.</p>
		</div>
	</section>

	<section class="content ci-content">

		<div class="ci-card" style="margin-bottom:16px">
			<form role="form" method="post" id="formABM">
				<input type="hidden" name="boton" value="ACEPTAR">
				<div class="ci-filters">
					<div>
						<label for="fil_NroGuia_G">Gu&iacute;a</label>
						<div class="ci-fi"><i class="fa fa-barcode"></i><input type="text" class="form-control" name="fil_NroGuia_G" id="fil_NroGuia_G" maxlength="20" placeholder="Nro de gu&iacute;a" value="<%=gvH(session("VEN_FIL_NroGuia_G"))%>"/></div>
					</div>
					<div>
						<label for="fil_Destinatario_G">Destinatario</label>
						<div class="ci-fi"><i class="fa fa-user-o"></i><input type="text" class="form-control" name="fil_Destinatario_G" id="fil_Destinatario_G" maxlength="50" placeholder="Nombre" value="<%=gvH(session("VEN_FIL_Destinatario_G"))%>"/></div>
					</div>
					<div>
						<label for="fil_Direccion_G">Direcci&oacute;n</label>
						<div class="ci-fi"><i class="fa fa-map-marker"></i><input type="text" class="form-control" name="fil_Direccion_G" id="fil_Direccion_G" maxlength="50" placeholder="Calle o n&uacute;mero" value="<%=gvH(session("VEN_FIL_Direccion_G"))%>"/></div>
					</div>
					<div>
						<label for="fil_Estado_G">Estado</label>
						<div class="ci-fi"><i class="fa fa-flag-o"></i>
							<select class="form-control" name="fil_Estado_G" id="fil_Estado_G">
								<option value="">Todos</option>
								<%=opcionesEstadoG%>
							</select>
						</div>
					</div>
					<div>
						<label for="fil_FechaCarga_G">Cargada el</label>
						<div class="ci-fi"><i class="fa fa-calendar"></i><input type="date" class="form-control" name="fil_FechaCarga_G" id="fil_FechaCarga_G" value="<%=gvH(fFechaInput)%>"/></div>
					</div>
					<div class="ci-filters__btns">
						<button type="submit" class="ci-btn-filter"><i class="fa fa-search"></i> Filtrar</button>
						<a class="ci-btn-clear" href="VEN_Ventas_General.asp?t=1"><i class="fa fa-times"></i> Limpiar</a>
					</div>
				</div>
				<%if chips <> "" then%>
				<div class="ci-chips">Filtrando por: <%=chips%></div>
				<%end if%>
			</form>
		</div>

		<div class="ci-card ci-card--table ci-lotes">
			<div class="ci-card__head">
				<h3><i class="fa fa-list"></i> Resultado <span class="ci-chip" id="ci-total-guias" style="margin-left:6px">&hellip;</span></h3>
			</div>
			<table id="tablaDatos" class="table ci-table ci-guias" style="width:100%">
				<thead>
					<tr>
						<th>ID</th>
						<th>Gu&iacute;a</th>
						<th>Sucursal</th>
						<th>Cargada</th>
						<th>Direcci&oacute;n</th>
						<th>Destinatario</th>
						<th>Mensajero</th>
						<th>Estado</th>
						<th>Finalizado</th>
						<th>Dif</th>
						<th>Cierre</th>
						<th></th>
					</tr>
				</thead>
			</table>
		</div>

	</section>

  <!-- /.content -->
  
<%if session("VEN_Modo") = 22 then 
	Cod16 = 0
	set rs = conn.execute("select  left(replace((convert(varchar(max),linea)),'ï»¿',''),3) as linea, count(*)  as cantidad from Solicitudes where estadoID in (4,5,7) and exportado=0 and historico=1 and (left(replace((convert(varchar(max),linea)),'ï»¿','') ,3) = '016'  or campo1='016') group by left(replace((convert(varchar(max),linea)),'ï»¿','') ,3)")
	if not rs.eof then Cod16 = rs("cantidad")

	Cod17 = 0
	set rs = conn.execute("select  left(replace((convert(varchar(max),linea)),'ï»¿',''),3) as linea, count(*)  as cantidad from Solicitudes where estadoID in (4,5,7) and exportado=0 and historico=1 and (left(replace((convert(varchar(max),linea)),'ï»¿','') ,3) = '017'  or campo1='017') group by left(replace((convert(varchar(max),linea)),'ï»¿','') ,3)")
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