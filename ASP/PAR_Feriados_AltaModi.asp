<%	
backURL = Application("Dominio")  & "feriados/"
ID = request("ID")
pN = request("pN") 


if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
		
	 
	
	'***************************************************************************************************
	if request("ID") = "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "PAR_Feriados_Alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("fecha")
		 
		
															
		Cmd.execute,,adexecutenorecords	
		response.redirect backURL 
	else
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "PAR_Feriados_Modi"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("ID")
		Cmd(2) = request("fecha")
		 
														
		Cmd.execute,,adexecutenorecords	
	end if
		
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
	sSql = "select * from feriados where fecha = " & ID
	set rs=conn.execute(sSql)
		
	ID		= rs("fecha")	
	
	fecha = rs("fecha")
	 
	 
	''	
 
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Feriados
            <!--<small>advanced tables</small>-->
          </h1>
          <!-- include file="botones.asp" -->
        </section>

        <!-- Main content -->
		
		
			<section class="content">
			  <div class="row">
				<div class="col-xs-12 col-lg-12">
				  <!-- general form elements disabled -->
				  <div class="box box-warning">
					<%if MsjValidado<>"" then%>
						<div class="box-header">
						  <h3 class="box-title"><%=MsjValidado%></h3>			  
						</div><!-- /.box-header -->
					<%else%>
					 
						<div class="box-body body-form">
						  <form role="form"  method="post" id="formABM"> 
							<input type="hidden" name="boton" value="ACEPTAR">
							<input type="hidden" name="ID" value="<%=ID%>">
							<input type="hidden" name="pN" value="<%=pN%>">
							
							 
							
							<div class="form-group">	
								
								
								
								<div class="row">									
									<div class="col-xs-6 col-sm-6">
										<label>Fecha</label>
										<input type="text" class="form-control" name="Fecha" id="Fecha" maxlength="8" placeholder="AAAAMMDD" required data-bv-notempty-message="El campo es requerido" value="<%=Fecha%>" />
									</div>
									
									 
								</div>
								
								   
								 
								 
							</div>
							
							 
							
							 
							
							<div class="box-footer">
								<button type="submit" class="btn btn-primary">Guardar</button>
								
								<button type="button" class="btn btn-primary" onclick="window.location = '<%=backURL%>'">Salir</button>
							</div>
						  </form>
						</div><!-- /.box-body -->		
					<%end if%>
				  </div><!-- /.box -->
				</div><!--/.col (right) -->
			  </div>   <!-- /.row -->
			<!--</section>--><!-- /.content -->
		 
		 
      </div><!-- /.content-wrapper -->

	 