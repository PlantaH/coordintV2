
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
				  <form role="form"  method="post" id="formReporte1" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Fecha Retiro Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Fecha Retiro Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<label>Cuenta Contable</label>
								<select name="Sector" id="Sector" class="form-control">
								<option value="">Todos</option>
								 <%set rSc = conn.execute("SELECT distinct sector  FROM  Lista_Envios_Cliente s  where Exportado=1 order by sector")
								  while not rSc.eof%>
									<option value="<%=rSc("sector")%>"><%=rSc("sector")%></option>
								  <%rSc.movenext
								  wend%>
								</select>							 
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Centro Costos</label>
								<select name="centroCostos" id="centroCostos" class="form-control">
								<option value="">Todos</option>
								 <%set rSc = conn.execute("SELECT distinct centroCostos  FROM  Lista_Envios_Cliente s  where Exportado=1 order by centroCostos")
								  while not rSc.eof%>
									<option value="<%=rSc("centroCostos")%>"><%=rSc("centroCostos")%></option>
								  <%rSc.movenext
								  wend%>
								</select>							 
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
				  <form role="form"  method="post" id="formReporte2" target="_blank" action=""> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					
					<div class="form-group">
						
						<div class="row">									
							
							 
							 
							
							<div class="col-xs-12 col-sm-3">
								<label>Fecha Retiro Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							
							
							
							<div class="col-xs-12 col-sm-3">
								<label>Fecha Retiro Hasta</label>
								<input type="date" class="form-control" name="fechaHasta" id="fechaHasta" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-3">
								<label>Cuenta Contable</label>
								<select name="Sector" id="Sector" class="form-control">
								<option value="">Todos</option>
								 <%set rSc = conn.execute("SELECT distinct sector  FROM  Lista_Envios_Cliente s  where Exportado=1 order by sector")
								  while not rSc.eof%>
									<option value="<%=rSc("sector")%>"><%=rSc("sector")%></option>
								  <%rSc.movenext
								  wend%>
								</select>	
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Centro Costos</label>
								<select name="centroCostos" id="centroCostos" class="form-control">
								<option value="">Todos</option>
								 <%set rSc = conn.execute("SELECT distinct centroCostos  FROM  Lista_Envios_Cliente s  where Exportado=1 order by centroCostos")
								  while not rSc.eof%>
									<option value="<%=rSc("centroCostos")%>"><%=rSc("centroCostos")%></option>
								  <%rSc.movenext
								  wend%>
								</select>							 
							</div>
							
							<div class="box-footer">
							  
								 
								  <button type="submit" class="btn btn-primary" onclick="exportarReporteServicio()">Expotar Servicios</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		
	</section>
	

</div>
 