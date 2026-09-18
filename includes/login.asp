<div class="wrap-login-box">

  <div class="container">
    <div class="row text-center pad-top">
      
      <div class="col-md-12 col-sm-12">

        <div class="login-box">

          <div class="login-box-body">
            <a class="navbar-brand-login" href="#">
			  <img src="<%=Application("Dominio")%>dist/img/<%=session("empresa_logo")%>?v=<%=versionNoCache%>" alt="<%=Application("Dominio")%>" width="150">
			</a>
		  </div>
		   <form id="loginForm" method="post">
				
				<input type="hidden" name="urs_lat" id="usr_lat" value=""/>
				<input type="hidden" name="urs_lon" id="usr_lon" value=""/>
				
              <div class="form-group form-login">
                <span class="fa fa-envelope"></span>
                <input type="text" class="form-control" name="email" id="email" placeholder="usuario@coordint.com.ar"/>
              </div>
              <div class="form-group form-login show-password">
                <span class="fa fa-unlock-alt"></span>
                <input type="password" class="form-control" name="password" id="password" placeholder="contrase&ntilde;a"/>
                <span class="show-password-btn fa fa-eye" title="Mostrar contraseña" data-title-on="Mostrar contrase&ntilde;a" data-title-off="Ocultar contrase&ntilde;a"></span>
              </div>
              <div class="row">
                <div class="col-xs-12">
                  <button type="submit" class="btn btn-primary btn-block js--send-login" style="background:#455a64 !important">ingresar</button>  
                </div><!-- /.col -->
              </div>
              <div id="responseAjax"></div>
            </form>

            <div class="login-footer">
                <div class="row">   
                    <div class="col-xs-12 col-md-12"> </div> 
                </div>
            </div>
        
          <div>
            <div class="row">   
                                  
                </div>
            </div>

          </div><!-- /.login-box-body -->
        </div><!-- /.login-box -->
    
      </div>

      
    </div>
  </div>

</div>