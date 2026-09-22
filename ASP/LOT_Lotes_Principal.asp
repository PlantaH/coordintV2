<%



PER_Alta = false
Permisos(71)
 
 
%>
<!-- Right side column. Contains the navbar and content of the page -->
<style>
.upload-btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 10px 20px;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  font-size: 14px;
  font-weight: 600;
  color: #ffffff;
  background-color: #2563eb;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  box-shadow: 0 2px 4px rgba(37, 99, 235, 0.2);
  transition: all 0.2s ease-in-out;
  outline: none;
}

/* Hover: Aumento leve de intensidad y elevación */
.upload-btn:hover {
  background-color: #1d4ed8;
  box-shadow: 0 4px 8px rgba(37, 99, 235, 0.3);
  transform: translateY(-1px);
}

/* Active: Sensación de click/presionado */
.upload-btn:active {
  background-color: #1e40af;
  transform: translateY(0);
  box-shadow: 0 1px 2px rgba(37, 99, 235, 0.2);
}

/* Focus: Accesibilidad con teclado */
.upload-btn:focus-visible {
  outline: 2px solid #93c5fd;
  outline-offset: 2px;
}
</style>

<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1> Importar Guias
      <!--<small>advanced tables</small>--> 
    </h1>	
    <!-- #include file="Botones.asp" -->
  </section>
  
  <!-- Main content -->
  <section class="content table-custome1">
	<div class="row">
	  <%if session("IMP_ClienteID") = 7 then%>
	  <div class="col-xs-4"><center>
		<button type="button" class="upload-btn" onclick="window.open('UPL_Uploads_Altamodi.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')">
		  <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
			<path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
			<polyline points="17 8 12 3 7 8"/>
			<line x1="12" y1="3" x2="12" y2="15"/>
		  </svg>
		  <span>Importar archivo</span>
		</button>
</div>
	 <!-- <button onclick="window.open('UPL_Uploads_Altamodi.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')" style="btn-success">Importar</button></center><br></div>
	  
	  <div class="col-xs-4"><center><button onclick="window.open('UPL_Uploads_Admision.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')" style="btn-success">Enviar Guias con problemas a admision</button></center><br></div>
	  <div class="col-xs-4"><center><button onclick="window.open('UPL_Uploads_Problemas.asp','Upload','menubar=no,location=no,resizable=no,scrollbars=no,status=no,width=600px,height=300px')" style="btn-success">Enviar a Guias con problemas</button></center><br></div>
      -->	 
	 <%end if%>
	  
	   
	  
	  <div class="col-xs-12">
		<div class="box">
		  <div class="box-body">
			<table id="tablaDatos"  class="table table-striped table-bordered" style="width:100%; cursor:pointer"  > 
			  <thead>
				<tr>
				  <th>Lote</th>
				  <th>Cliente</th>
				  <th>Archivo</th>				  
				  <th>Procesado</th>
				  <th>Registros</th>
				  <th>Fecha</th>
				  <th></th>    				  
				</tr>
			  </thead> 
	  
			</table>
		  </div>
		  <!-- /.box-body --> 
		</div>
		<!-- /.box --> 
		
	  </div>
	  <!-- /.col --> 
	</div>
	<!-- /.row --> 
  </section>
  <!-- /.content -->
   
</div>
<!-- /.content-wrapper --> 