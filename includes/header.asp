      <%solologueado()%>
	  <header class="main-header">
      
        <!-- Header Navbar: style can be found in header.less -->
        <nav class="main-header navbar navbar-expand navbar-white navbar-light">
          <!-- Sidebar toggle button-->
          <a href="#" class="sidebar-toggle" data-toggle="offcanvas" role="button">
            <span class="sr-only">Menu</span>
          </a>
         
          <!-- Logo -->
          <!--<a href="principal/" class="logo">
            <img src="dist/img/logo-hotelypago-interno.gif" alt="">
            <span class="logo-title"></strong></span>
          </a>-->
          <div class="navbar-custom-menu ">
            <ul class="nav navbar-nav ">
              <!-- User Account: style can be found in dropdown.less -->
			  
			  
			   
              <%if session("Cliente_Master") then
			  
					CantidadTN = 0
				  set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Cliente where estadoID=1")
				  if not rCan.eof then CantidadTN = rCan("cantidad")
				  set rCan = nothing%>
				  <li class="dropdown user user-menu" style="display:none">
					<a href="clienteenvios/" class="btn-custom">
					  <i class="fa fa-barcode"></i>
					  <span class="hidden-xs" style="color: #001FE8 "><strong>NEWPGA: <span id="cantidadNewPga"><%=CantidadTN%></span></strong></span>
					</a>
				  </li>
				  
			      <%CantidadTN = 0
				  set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Santander where estadoID=1")
				  if not rCan.eof then CantidadTN = rCan("cantidad")
				  set rCan = nothing%>
				  <li class="dropdown user user-menu" style="display:none">
					<a href="bancaenvios/" class="btn-custom">
					  <i class="fa fa-barcode"></i>
					  <span class="hidden-xs" style="color: #f70000 "><strong>SANTANDER: <span id="cantidadSantander"><%=CantidadTN%></span></strong></span>
					</a>
				  </li>
				  
				  <%CantidadTN = 0
				  set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_API s  where s.exportado=0    and s.ConProblema=0")
				  if not rCan.eof then CantidadTN = rCan("cantidad")
				  set rCan = nothing%>
				  <li class="dropdown user user-menu" style="display:none">
					<a href="enviosapi/0/00/" class="btn-custom" >
					  <i class="fa fa-barcode"></i>
					  <span class="hidden-xs" style="color: #f39c12 "><strong>NARANJA: <%=CantidadTN%></strong></span>
					</a>
				  </li>
				  
				  <%CantidadCancelTN = 0
				  set rCan = conn.execute("SELECT count(*) as cantidad FROM  Solicitudes_Canceladas s  where s.borrado=0 and s.tabla='Solicitudes'")
				  if not rCan.eof then CantidadCancelTN = rCan("cantidad")
				  set rCan = nothing%>
				  <li class="dropdown user user-menu" style="display:none">
					<a href="canceladas/" class="btn-custom">
					  <i class="fa fa-barcode"></i>
					  <span class="hidden-xs" style="color: #f39c12 "><strong>CANCELADAS: <span id="cantidadCanceladas"><%=CantidadCancelTN%></span></strong></span>
					</a>
				  </li>
				  
			  <%end if%>
			  <li class="dropdown user user-menu">
                <a href="logout.asp" class="btn-custom">
                  <i class="fa fa-sign-out"></i>
                  <span class="hidden-xs">Salir</span>
                </a>
              </li>
            </ul>
          </div>
        </nav>
        
      </header>
	  
	 
