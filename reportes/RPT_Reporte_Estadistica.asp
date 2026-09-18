
<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0
MensajeError = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	
end if
%>
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
        Reporte Estadistica
      </h1>
    </section>
	
	<section class="content">
	    
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							 
							<div class="col-xs-12 col-sm-12">
								<label>Control Acceso</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									 
										<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
									 
								</select>
							</div>
							 
							 
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">							
								 
								 <button type="submit" class="btn btn-primary" onclick="imprimirAccesoNaranja()">Ver Detalle</button>
								 <button type="submit" class="btn btn-primary" onclick="exportarAccesoNaranja()">Expotar Detalle</button>
								 <button type="submit" class="btn btn-primary" onclick="eliminarAccesoNaranja()">Eliminar Informacion</button>
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							 
							<div class="col-xs-12 col-sm-3">
								<label>Empresa</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									 
										<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
									 
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Tipo</label>
								<select name="Tipo" id="Tipo" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="G" <%if "G"=cstr(request("Tipo")) then%> selected <%end if%>>General</option>
									<option value="R" <%if "R"=cstr(request("Tipo")) then%> selected <%end if%>>Repartidores</option>	
									<option value="S" <%if "S"=cstr(request("Tipo")) then%> selected <%end if%>>General x subtipo</option>									
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Cierre</label>
								<select name="Cierre" id="Cierre" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select distinct Periodo from Cierres order by Periodo desc")
									while not pa.eof%>
										<option value="<%=pa("Periodo")%>"><%=pa("Periodo")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporte()">Imprimir</button>
								 
								 <button type="submit" class="btn btn-primary" onclick="exportarReporte()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		 
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioGeneral" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte Repartidores </label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteServiciosGeneral()">Imprimir</button>
								  
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMxDia" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-2">
								<label>Empresa</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							<div class="col-xs-12 col-sm-2">
								<label>Tipo</label>
								<select name="Tipo" id="Tipo" class="form-control" >
									<option value="">Todos</option>
									<%set pa=conn.execute("select *	from RPT_Lista_Tipo order by tipo")
									while not pa.eof%>
										<option value="<%=pa("tipo")%>"><%=pa("tipo")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div>  
							
							<div class="col-xs-12 col-sm-2">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReportexDia()">Imprimir</button>
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReportexDia()">Expotar Detalle</button>
								  <button type="submit" class="btn btn-primary" onclick="exportarReportexDia_extendido()">Expotar Extendido</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioxDia" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte por tipo de servicio</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteServiciosxDia()">Imprimir</button>
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReporteServiciosxDia()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMxDiaSubTipo" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							 
							 
							<div class="col-xs-12 col-sm-2">
								<label>Reporte por subtipo</label>
								<select name="Tipo" id="Tipo" class="form-control" >
									<option value="">Todos</option>
									<%pa.movefirst
									while not pa.eof%>
										<option value="<%=pa("tipo")%>"><%=pa("tipo")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div> 
							<div class="col-xs-12 col-sm-2">
								<label></label>
								<select name="subTipoEnvio" id="subTipoEnvio" class="form-control"  >
									<%set pa=conn.execute("select * from RPT_Lista_SubTipo order by subTipoEnvio")
									while not pa.eof%>
										<option value="<%=pa("subTipoEnvio")%>"><%=pa("subTipoEnvio")%></option>
									<%pa.movenext
									wend%>
								</select>
							</div> 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							 <div class="col-xs-12 col-sm-2">
								<br>
								&nbsp;
							</div>
							 
							 
							<div class="box-footer">
							 
								<button type="submit" class="btn btn-primary" onclick="abrirReportexDiaSubTipo()">Imprimir</button>
								 
								 <button type="submit" class="btn btn-primary" onclick="exportarReportexDiaSubTipo()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioxDiaApi" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte por tipo de fecha carga /fecha ingreso API</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteServiciosxDiaApi()">Imprimir</button>
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReporteServiciosxDiaApi()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioxDiaApiLog" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte por Log API</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteServiciosxDiaApiLog()">Imprimir</button>
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReporteServiciosxDiaApiLog()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioxCodigoPostal" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte por Codigo Postal</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteServiciosxCodigoPostal()">Imprimir</button>
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReporteServiciosxCodigoPostal()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioxCambioEstado" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte por cambio de estado</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteServiciosxCambioEstado()">Imprimir</button>
								 
								  <!--<button type="submit" class="btn btn-primary" onclick="exportarReporteServiciosxDiaApi()">Expotar Detalle</button>-->
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABMServicioDatosGenerales" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							<div class="col-xs-12 col-sm-3">
								<label>Reporte de Datos Generales</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<option value="7" <%if cint(ClienteID)=cint(7) then%> selected <%end if%>>TARJETA NARANJA</option>
								</select>
							</div>
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporteDatosGenerales()">Imprimir</button>
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReporteDatosGenerales()">Expotar Detalle</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
		
	</section>
	

</div>
 