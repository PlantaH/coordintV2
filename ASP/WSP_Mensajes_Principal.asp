<%
'------------------------------------------------------------------
' WhatsApp - permiso de la pagina (menu WhatsApp -> Mensajes)
'------------------------------------------------------------------
WSP_PaginaID = 0
set rWsp = conn.execute("select top 1 paginaID from paginas where LinkAmigable = 'whatsapp'")
if not rWsp.eof then WSP_PaginaID = rWsp("paginaID")
rWsp.close : set rWsp = nothing

PER_Cons = false : PER_Alta = false
Permisos(WSP_PaginaID)
Function WSP_B(v)
	WSP_B = false
	if not IsNull(v) and not IsEmpty(v) and "" & v <> "" then WSP_B = CBool(v)
End Function
if not WSP_B(PER_Cons) then response.redirect Application("Dominio") & "principal/NARANJA/"
WSP_PuedeEnviar = (WSP_B(PER_Alta) or WSP_B(PER_Modi))
%>
<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">

  <section class="content-header">
    <h1>WhatsApp <span class="wsp-pill">Modo simulaci&oacute;n</span></h1>
  </section>

  <section class="content">
    <div class="wsp" id="wsp" data-enviar="<%if WSP_PuedeEnviar then%>1<%else%>0<%end if%>">

      <!-- Contactos -->
      <div class="wsp-side">
        <div class="wsp-search">
          <i class="fa fa-search"></i>
          <input type="text" id="wspBuscar" placeholder="Buscar contacto" autocomplete="off">
        </div>
        <div class="wsp-list" id="wspLista"></div>
        <div class="wsp-side-foot">
          <button type="button" class="wsp-btn-nuevo" id="wspNuevoBtn"><i class="fa fa-plus"></i> Nuevo mensaje</button>
        </div>
      </div>

      <!-- Chat -->
      <div class="wsp-chat">
        <div class="wsp-head">
          <button type="button" class="wsp-back" id="wspVolver" aria-label="Volver"><i class="fa fa-arrow-left"></i></button>
          <div class="wsp-av" id="wspAvatar">-</div>
          <div class="wsp-head-info">
            <div class="wsp-head-name" id="wspNombre">Seleccion&aacute; un contacto</div>
            <div class="wsp-head-stat" id="wspEstado">&nbsp;</div>
          </div>
        </div>

        <div class="wsp-msgs" id="wspMsgs"></div>

        <form class="wsp-compose" id="wspForm" autocomplete="off">
          <button type="button" class="wsp-icon-btn" id="wspAdjuntar" title="Adjuntar (pr&oacute;ximamente)" aria-label="Adjuntar"><i class="fa fa-paperclip"></i></button>
          <input type="text" id="wspTexto" maxlength="1000" placeholder="Escrib&iacute; un mensaje">
          <button type="submit" class="wsp-send" id="wspEnviar" aria-label="Enviar"><i class="fa fa-paper-plane"></i></button>
        </form>
        <div class="wsp-err" id="wspError"></div>
      </div>

    </div>
  </section>

  <!-- Modal nuevo mensaje -->
  <div class="modal fade" id="wspModalNuevo" role="dialog">
    <div class="modal-dialog modal-sm">
      <div class="modal-content">
        <div class="modal-header">
          <button type="button" class="close" data-dismiss="modal">&times;</button>
          <h4 class="modal-title">Nuevo mensaje</h4>
        </div>
        <div class="modal-body">
          <div class="form-group">
            <label for="wspNuevoNombre">Nombre</label>
            <input type="text" class="form-control" id="wspNuevoNombre" maxlength="60" placeholder="Ana L&oacute;pez">
          </div>
          <div class="form-group">
            <label for="wspNuevoTel">Tel&eacute;fono</label>
            <input type="text" class="form-control" id="wspNuevoTel" maxlength="25" placeholder="+54 9 11 1234-5678">
          </div>
          <div class="form-group">
            <label for="wspNuevoMsg">Mensaje</label>
            <textarea class="form-control" id="wspNuevoMsg" rows="3" maxlength="1000" placeholder="Hola, le escribimos por su env&iacute;o"></textarea>
          </div>
          <div class="wsp-err" id="wspNuevoError"></div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-default" data-dismiss="modal">Cancelar</button>
          <button type="button" class="btn btn-primary" id="wspNuevoOk">Enviar</button>
        </div>
      </div>
    </div>
  </div>

</div>
<!-- /.content-wrapper -->
