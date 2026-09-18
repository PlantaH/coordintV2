<div class="wrap-login-box">

    <div class="login-box register-box">
        
      <div class="login-box-body">

		<div id="responseAjax"></div>
        
        <form id="registroForm" method="post">

            <div class="form-group form-register">
            	<label for="">Nombre del Hotel:</label>
            	<span class="fa fa-user"></span>
            	<input type="text" class="form-control" name="nombre" id="nombre" placeholder="el nombre del hotel" required data-bv-notempty-message="El nombre del hotel es requerido"/>
            </div>
            <div class="form-group form-register">
            	<label for="">Dirección:</label>
            	<span class="fa fa-user"></span>
            	<input type="text" class="form-control" name="Direccion" id="Direccion" placeholder="la dirección" required data-bv-notempty-message="La dirección es requerida"/>
            </div>
            <div class="form-group form-register">
            	<label for="">Pa&iacute;s:</label>
            	<span class="fa fa-map-marker"></span>
                <select name="PaisID" id="PaisID" class="form-control">
					<%set pa = conn.execute("select * from paises order by pais")
					while not pa.eof%>
						<option value="<%=pa("PaisID")%>"><%=pa("Pais")%></option>
					<%pa.movenext
					wend%>
				</select>
            </div>
			<div class="form-group form-register">
            	<label for="Ciudad">Ciudad:</label>
            	<span class="fa fa-user"></span>
            	<input type="text" class="form-control" name="Ciudad" id="Ciudad" placeholder="La ciudad" required data-bv-notempty-message="La ciudad es requerida"/>
            </div>
			
            <div class="form-group form-register">
            	<label for="">Usuario:</label>
            	<span class="fa fa-envelope"></span>
            	<input type="email" class="form-control" name="usuario" id="usuario" placeholder="e-mail@ejemplo.com.ar" required data-bv-emailaddress-message="El formato de e-mail no es válido" />
            </div>
			
            
            <div class="form-group form-register show-password">
            	<label for="">Contraseña:</label>
            	<span class="fa fa-unlock-alt"></span>
            	<input type="password" class="form-control" name="password" id="password" placeholder="define tu contraseña"
                required data-bv-notempty-message="La contraseña es requerida y no puede estar vac&iacute;a"
                data-bv-identical="true" data-bv-identical-field="password2" data-bv-identical-message="La contraseña no coincide con la confirmación"
                data-bv-different="true" data-bv-different-field="nombre" data-bv-different-message="La contraseña no puede ser igual al nombre"/>
                <span class="show-password-btn fa fa-eye" title="Mostrar contraseña" data-title-on="Mostrar contraseña" data-title-off="Ocultar contraseña"></span>
            </div>
			
            <div class="form-group form-register show-password">
            	<label for="">Confirmar contraseña:</label>
            	<span class="fa fa-unlock-alt"></span>
            	<input type="password" class="form-control" name="password2" id="password2" placeholder="repite tu contraseña"
                required data-bv-notempty-message="La confirmación de la contraseña es requerida y no puede estar vac&iacute;a"
                data-bv-identical="true" data-bv-identical-field="password" data-bv-identical-message="La contraseña que confirmó no coincide"
                data-bv-different="true" data-bv-different-field="nombre" data-bv-different-message="La contraseña no puede ser igual al nombre"/>
                <span class="show-password-btn fa fa-eye" title="Mostrar contraseña" data-title-on="Mostrar contraseña" data-title-off="Ocultar contraseña"></span>
            </div>
           
            <div class="register-footer">
                <div class="row">
                    <div class="wrap-footer-group">
                        <div class="footer-group">
                            <div class="form-group col-xs-12 register-footer-text">
                                <input type="checkbox" name="terminos" required data-bv-message="Por favor debe aceptar los términos y condiciones">
                                Acepto los <a href="#" class="openBtn2" >Términos y condiciones</a>
                            </div>
							<!-- Modal -->
							<div class="modal fade" id="myModal2" role="dialog">
								<div class="modal-dialog">
									<!-- Modal content-->
									<div class="modal-content">
										<div class="modal-header">
											<button type="button" class="close" data-dismiss="modal">×</button>
											<h4 class="modal-title">Términos y condiciones</h4>
										</div>
										<div class="modal-body body-modal-2">

										</div>
										<div class="modal-footer">
											<button type="button" class="btn btn-default" data-dismiss="modal">Cerrar</button>
										</div>
									</div>
								</div>
							</div>							
                            <div class="col-xs-12 col-md-4">
                                <button type="submit" class="btn btn-primary btn-block">Enviar registro</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
			
        </form>

      </div><!-- /.login-box-body -->
    </div><!-- /.login-box -->
    
</div>