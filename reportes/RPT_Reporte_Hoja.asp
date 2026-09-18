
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
        Reporte hoja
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
								<label>Repartidor</label>
								<select name="usuarioID" id="usuarioID" class="form-control" >
									
									<%set pa=conn.execute("select * from usuarios order by apellido,nombre")
									while not pa.eof%>
										<option value="<%=pa("usuarioID")%>" <%if cint(usuarioID)=cint(pa("usuarioID")) then%> selected <%end if%>><%=pa("apellido")%>&nbsp;<%=pa("Nombre")%></option>
									<%pa.movenext
									wend%>
									 
								</select>
							</div>
							
							<div class="col-xs-12 col-sm-3">
								<label>Fecha Asignacion</label>
								<input type="date" class="form-control" name="fechaDesde" id="fechaDesde" tabindex="1" value="" required />
							</div>
							 
							<div class="col-xs-12 col-sm-6">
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
 