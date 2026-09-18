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
        Reporte Envios por Dia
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
							
							<div class="col-xs-12 col-sm-3">
								<label>Empresa</label>
								<select name="EmpresaID" id="EmpresaID" class="form-control" required data-bv-notempty-message="El campo es requerido">
									<%set pa=conn.execute("select * from Clientes where ID in (7)")
									while not pa.eof%>
										<option value="<%=pa("ID")%>" <%if cint(ClienteID)=cint(pa("ID")) then%> selected <%end if%>><%=pa("Nombre")%></option>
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
							 
							<div class="col-xs-12 col-sm-3">
								<br>
								&nbsp;
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary" onclick="abrirReporte()">Imprimir</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		 
		
		
	</section>
	

</div>
 