<%
Permisos(72)
    
if not PER_Alta then response.end

Cod16 = 0
set rs = conn.execute("select  left(replace((convert(varchar(max),linea)),'ï»¿',''),3) as linea, count(*)  as cantidad from Solicitudes where estadoID in (4,5,7) and exportado=0 and historico=1 and (left(replace((convert(varchar(max),linea)),'ï»¿','') ,3) = '016' or campo1='016') group by left(replace((convert(varchar(max),linea)),'ï»¿','') ,3)")
if not rs.eof then Cod16 = rs("cantidad")

Cod17 = 0
set rs = conn.execute("select  left(replace((convert(varchar(max),linea)),'ï»¿',''),3) as linea, count(*)  as cantidad from Solicitudes where estadoID in (4,5,7) and exportado=0 and historico=1 and (left(replace((convert(varchar(max),linea)),'ï»¿','') ,3) = '017' or campo1='017') group by left(replace((convert(varchar(max),linea)),'ï»¿','') ,3)")
if not rs.eof then Cod17 = rs("cantidad")

ParaCerrar = 0
set rs = conn.execute("select count(*) as cantidad from Solicitudes where exportado=1 and historico=1 and cierreID=0")
if not rs.eof then ParaCerrar = rs("cantidad")
set rs = nothing
%>
<!-- Right side column. Contains the navbar and content of the page -->


<div class="content-wrapper"> 
  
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
   
</div>
<!-- /.content-wrapper --> 