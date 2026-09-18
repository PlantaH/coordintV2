<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0
MensajeError = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	EmpresaID = request("EmpresaID")
	fechaDesde = request("fechaDesde")

	%>
	<script>

	</script>
	<%
end if
%>
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
        Reporte diario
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
								<label>Tipo Reporte</label>
								<select name="tipoReporte" id="tipoReporte" class="form-control" >
									
									<option value="1">Reporte diario</option>
									<option value="3">Reporte diario extendido</option>
									<option value="2">Reporte deben x dia</option>
									 
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Desde</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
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
 