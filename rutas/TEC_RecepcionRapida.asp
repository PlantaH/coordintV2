<%
response.ContentType = "charset=iso-8859-1"
usuarioID = 0
MensajeError = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
	  
	if request("sol_Paquete")<>"" then
	
		ruta = request("sol_Paquete")
		vRuta = split(ruta,"/")
		
		set rE = conn.execute("select * from dbo.Lista_Envios_Ruta_Teco_Detalle_Entregado(" & vRuta(1) & "," & vRuta(0) & ") order by estado")
		 
		if not rE.eof then
			MensajeError = ""
			while not rE.eof
				MensajeError = MensajeError & "Guias " & rE("estado") & ": " & rE("cant")   & ". "
				rE.movenext
			wend
		else
			msj = "Ruta " & ruta & " no se encontro." 	
		end if
		
		set rE = nothing
	end if
	 
end if
%>
 
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
       <img src="https://coordint.hql.com.ar/upload/telecom.png" width="100px" >  Recepcion rápida
      </h1>
    </section>
	
	<section class="content">
	    
		<div class="row">
			<div class="col-md-12">
			
				<div class="box-body body-form">
				  <form role="form"  method="post" id="formABM" onsubmit="document.getElementById('sol_Paquete').readOnly = true; "> 
					<input type="hidden" name="boton" value="ACEPTAR"> 
					<input type="hidden" name="EmpresaID" id="EmpresaID"  value="7"> 
					<div class="form-group">
						
						<div class="row">									
							  
							
							<div class="col-xs-12 col-sm-6">
								<label>Ruta</label>
								<input type="text" class="form-control" name="sol_Paquete" id="sol_Paquete" tabindex="1" value="<%=ruta%>" required />
							</div>
							<div class="col-xs-12 col-sm-6">
								<br>
								<strong style="color:red; font-size:16px"><%=msj%><strong>
							</div>
							 
							<div class="box-footer">
							 
								 <button type="submit" class="btn btn-primary">Finalizar</button>
								 
							</div>
						</div>
					</div>
				   </form>
				</div>
								
			</div>
		</div>
		<%if MensajeError<>"" then%>
		<div class="alert alert-warning alert-dismissible"> 
			<h5 style="color: black; font-size:22px; font-weight:bold;"><i class="fa fa-exclamation-triangle"></i> Atencion!</h5>
			<h5 style="color: black; font-size:18px; font-weight:bold;"><%=MensajeError%></h5>
			<button class="btn btn-block btn-success btn-lg" onclick="window.location='TEC_RecepcionRapida_Cambio.asp?ruta=<%=ruta%>&modo=1'">Finalizar guias</button>
		</div>
		<%end if%>
		
		
		
	</section>
	

</div>
 