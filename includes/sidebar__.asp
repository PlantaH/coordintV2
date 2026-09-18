      <!-- #include file="../MER_Listen.asp" -->
	  
	  <!-- Left side column. contains the logo and sidebar -->
      <aside class="main-sidebar">
        <!-- sidebar: style can be found in sidebar.less -->
        <section class="sidebar">

          <!-- Sidebar user panel -->
          <div class="user-panel">
            <div class="image">
              <%if esOperador then%><i class="fa fa-user"></i><%end if%>
			        <%if esHotel then%><i class="fa fa-building"></i><%end if%>
            </div>
            <div class="info">
              <p><%=session("Cliente_Nombre")%></p>
            </div>
          </div>

          <ul class="sidebar-menu user-menu">
            <li class="treeview<%if pageGroup = "micuenta"  then%> active<%end if%>">
              <a href="#" class="user-data">
                <span>Mi cuenta</span> <i class="fa fa-sort-desc pull-right"></i>
              </a>
              <%if esOperador then%>
                <ul class="treeview-menu user-data-ul">
                  <li<%if pageGroup = "micuenta" and pageName = "Misdatos"  then%> class="active"<%end if%>><a href="mis-datos/"><i class="fa <%if pageGroup = "micuenta" and pageName = "Misdatos"  then%>fa-circle<%else%>fa-circle-o<%end if%>"></i> Mis datos</a></li>                
                </ul>
              <%end if%>
            </li>
          </ul>
          <!-- search form -->
          <!--<form action="#" method="get" class="sidebar-form">
            <div class="input-group">
              <input type="text" name="q" class="form-control" placeholder="Search..."/>
              <span class="input-group-btn">
                <button type='submit' name='search' id='search-btn' class="btn btn-flat"><i class="fa fa-search"></i></button>
              </span>
            </div>
          </form>-->
          <!-- /.search form -->
          <!-- sidebar menu: : style can be found in sidebar.less -->
          <ul class="sidebar-menu">	

            <%if esOperador then%>
              <%primero =true
              set Menu=conn.execute("select distinct me.menuID,me.nombre,me.orden,me.iconoMenu from Permisos pe inner join paginas pa on pa.paginaID=pe.PaginaID inner join menu me on me.menuID=pa.menuID where  pe.UsuarioID=" & session("UsuarioID") & " and me.borrado=0  and (pe.Alta=1 or pe.Baja=1 or pe.Modi=1 or pe.Consulta=1) order by me.orden")
              while not Menu.eof%>
                
                  
                <%if primero then
                primero = false%>
                  <li class="treeview<%if pageGroup = "principal" and pageName = "principal" then%> active<%end if%>">
                    <a href="principal/">
                      <i class="fa fa-bar-chart"></i>
                      <span>Dashboard</span>
                    </a>
                  </li>
                  <li class="treeview<%if pageGroup = "estadisticas" and pageName = "estadisticas" then%> active<%end if%>">
                    <a href="estadisticas/1/0/">
                      <i class="fa fa-pie-chart"></i>
                      <span>Estad&iacute;sticas</span>
                    </a>
                  </li>
                  <li class="treeview<%if pageGroup = "rutas" and pageName = "rutas" then%> active<%end if%>">
                    <a href="rutas/">
                      <i class="fa fa-truck"></i>
                      <span>Rutas</span>
                    </a>
                  </li>
                <%end if%>
                <li class="treeview<%if Menu("Nombre") = pageGroup then%> active<%end if%>">
				        <a href="#">
                  <i class="<%=Menu("iconoMenu")%>"></i>
                  <span><%=Menu("Nombre")%></span>
				  
                  <%if lcase(Menu("Nombre")) = "mercadolibre" then%>
                    
                  <span class="pull-right-container">					  					  
                    <small class="label pull-right bg-yellow"><%=ML_Messages%></small>
                    <small class="label pull-right bg-blue"><%=ML_Orders%></small>					  
                    <small class="label pull-right bg-green"><%=ML_Questions%></small>
                    <small class="label pull-right bg-red"><%=ML_Items%></small>
                  </span>
                  <%end if%>
                  <%if lcase(Menu("Nombre")) <> "mercadolibre" then%>
                          <i class="fa fa-angle-left pull-right"></i>
                  <%end if%>
                </a>
                <ul class="treeview-menu">
                <%set Items=conn.Execute("select * from paginas pa inner join Permisos Pe on Pe.PaginaID=Pa.PaginaID where pa.MenuID=" & Menu("MenuID") & " and UsuarioID=" & session("UsuarioID") & " and Consulta=1   order by Orden")
                while not Items.eof%>
                    <li <%if Menu("Nombre") = pageGroup and pageName = replace(Items("Nombre"), " ", "")  then%> class="active" <%end if%>><a href="<%=Items("LinkAmigable")%>/"><i class="fa <%if Menu("Nombre") = pageGroup and pageName = replace(Items("Nombre"), " ", "")  then%> fa-circle<%else%>fa-circle-o<%end if%>"></i><%=Items("Nombre")%>
					<%if Items("paginaID") = 75 then%><small class="label pull-right bg-blue"><%=ML_Orders%></small><%end if%>
					<%if Items("paginaID") = 76 then%><small class="label pull-right bg-green"><%=ML_Questions%></small><%end if%>
					<%if Items("paginaID") = 74 then%><small class="label pull-right bg-red"><%=ML_Items%></small><%end if%>
					<%if Items("paginaID") = 80 then%><small class="label pull-right bg-yellow"><%=ML_Messages%></small><%end if%>
					</a></li>
                    <%Items.movenext
                  wend%>
                  </ul>
                </li>
              <%Menu.movenext
              wend%>	
              
            <%end if%>
			 
          </ul>	
		
        </section>
        <!-- /.sidebar -->
      </aside>