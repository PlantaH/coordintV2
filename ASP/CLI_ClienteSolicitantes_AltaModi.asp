<%	
backURL = Application("Dominio")  & "clientesolicitantes/"
ID = request("ID")
pN = request("pN") 
 

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then
		
	Habilitado = 0		
	if request("Habilitado") = "on" then Habilitado = 1
	
	'***************************************************************************************************
	if request("ID") = "" then
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Cliente_Solicitantes_Alta"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
		
		Cmd(1) = request("Nombre")
		Cmd(2) = request("Apellido")		 
		Cmd(3) = request("Telefono")		
		Cmd(4) = request("Email")		 
		Cmd(5) = Habilitado
		 
															
		Cmd.execute,,adexecutenorecords	
		 
	else
		Set Cmd = Server.CreateObject("ADODB.Command")
		Cmd.Activeconnection = conn
		Cmd.CommandText = "CLI_Cliente_Solicitantes_Modi"
		Cmd.CommandType = 4
							
		Cmd.parameters.refresh
				
		Cmd(1) = request("ID")
		Cmd(2) = request("Nombre")
		Cmd(3) = request("Apellido")		 
		Cmd(4) = request("Telefono")		
		Cmd(5) = request("Email")		 
		Cmd(6) = Habilitado
														
		Cmd.execute,,adexecutenorecords	
	end if
		
	'***************************************************************************************************
		
	response.redirect backURL 
end if 
		

if ID<>"" then
	
	sSql = "select * from Cliente_Solicitantes where ID = " & ID
	set rs=conn.execute(sSql)
		
	ID		= rs("ID")	
	
	Email = rs("Email")
	 
	Nombre = rs("Nombre")
	Apellido = rs("Apellido")
	 
	Telefono = rs("Telefono")
	 
	
	Habilitado = ""
	if rs("Habilitado") then Habilitado= " checked "

 
end if
%>

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
            Solicitantes NewPga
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
										<label>Nombre</label>
										<input type="text" class="form-control" name="Nombre" id="Nombre" maxlength="50" placeholder="ingrese el nombre ..." required data-bv-notempty-message="El campo es requerido" value="<%=Nombre%>" />
									</div>
									
									<div class="col-xs-6 col-sm-6">
										<label>Apellido</label>
										<input type="text" class="form-control" name="Apellido" id="Apellido" maxlength="50" placeholder="ingrese el apellido ..." required data-bv-notempty-message="El campo es requerido" value="<%=Apellido%>" />
									</div>
								</div>
								
								<div class="row">	
									
									 <div class="col-xs-6 col-sm-6">
										<label>Email</label>
										<input type="text" class="form-control" name="Email" id="Email" maxlength="50" placeholder="ingrese el Email ..."   value="<%=Email%>" />
									</div>
									 
									 
									<div class="col-xs-6 col-sm-6">
										<label>Tel&eacute;fono</label>
										<input type="text" class="form-control" name="Telefono" id="Telefono" maxlength="50" placeholder="ingrese la telefono ..."   value="<%=Telefono%>" />
									</div>
									
								</div>
								
								 
								 
								 
							</div>
							
							 
							
							<div class="form-group">
							  <label>Habilitado</label>
							  <input type="checkbox" id="Habilitado" name="Habilitado" class="flat-blue <%=Habilitado%>" <%=Habilitado%>>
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

	 