<div class="wrap-login-box">

  <div class="container">
    <div class="row text-center pad-top">
      <div class="col-md-5 col-sm-12">

        <div class="login-box">

          <div class="login-box-body">
            <p class="login-box-msg" id="userName">Accesohoteles</p>

            <form id="loginForm" method="post">
              <div class="form-group form-login">
                <span class="fa fa-envelope"></span>
                <input type="text" class="form-control" name="email" id="email" placeholder="mailejemplo" />
              </div>
              <div class="form-group form-login show-password">
                <span class="fa fa-unlock-alt"></span>
                <input type="password" class="form-control" name="password" id="password" placeholder="contrasena" />
                <span class="show-password-btn fa fa-eye" title="Mostrarcontrasena" data-title-on="Mostrarcontrasena"
                  data-title-off="Ocultarcontrasena"></span>
              </div>
              <div class="row">
                <div class="col-xs-12">
                  <button type="submit" class="btn btn-block btn-primary btn-lg js--send-login">entrar</button>
                </div><!-- /.col -->
              </div>
              <div id="responseAjax"></div>
            </form>

            <div class="login-footer">
              <div class="row">
                <div class="col-xs-12 col-md-12"><a href="olvidoH/" class="btn-olvido" id="loginLinkOlv">olvidastetusdatos</a></div>
              </div>
            </div>

            <div>
              <div class="row">
                <div class="col-xs-6 col-md-12">
                  <a href="login/" id="loginLinkReg2" class="btn btn-block btn-default">ingresarcomooperador</a>
                </div>
              </div>
            </div>

          </div><!-- /.login-box-body -->
        </div><!-- /.login-box -->

      </div>

      <div  class="col-md-7 col-sm-12 wrapper-login-text">

          <h1><%=traduccion("mensajeloginhoteles1")%></h1>
          <h3><%=traduccion("como")%></h3>
          <ul>
              <li><%=traduccion("mensajeloginhoteles2")%> <i class="fa fa-check" aria-hidden="true"></i></li>
              <li><%=traduccion("mensajeloginhoteles3")%> <i class="fa fa-check" aria-hidden="true"></i></li>
              <li><%=traduccion("mensajeloginhoteles4")%> <i class="fa fa-check" aria-hidden="true"></i></li>
          </ul>
          <p class="">
              <%=traduccion("mensajeloginhoteles4")%>
          </p>
          <div class="text-center">
              <a href="registroH/" class="btn btn-secondary btn-lg"><%=traduccion("registratecomohotel")%></a>
          </div>

      </div>
    </div>
  </div>

</div>