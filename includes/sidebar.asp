      <!-- Left side column. contains the logo and sidebar -->
      <aside class="main-sidebar ">
        <section class="sidebar">

          <%
          ciNombreUsr = Trim(Replace(Replace("" & session("Cliente_Nombre"), "<br>", " "), "  ", " "))
          ciIniciales = ""
          for each ciParte in Split(ciNombreUsr, " ")
            if Len(ciParte) > 0 and Len(ciIniciales) < 2 then ciIniciales = ciIniciales & UCase(Left(ciParte, 1))
          next
          if ciIniciales = "" then ciIniciales = "U"
          %>
          <!-- Usuario -->
          <div class="user-panel ci-user">
            <div class="ci-user__avatar"><%=Server.HTMLEncode(ciIniciales)%></div>
            <div class="ci-user__info">
              <div class="ci-user__name"><%=Server.HTMLEncode(ciNombreUsr)%></div>
              <div class="ci-user__mail"><%=Server.HTMLEncode("" & session("Cliente_Email"))%></div>
            </div>
          </div>

          <ul class="sidebar-menu user-menu">
            <li class="treeview<%if pageGroup = "micuenta"  then%> active<%end if%>">
              <a href="#" class="user-data">
                <span>Mis datos</span> <i class="fa fa-sort-desc pull-right"></i>
              </a>
			  
			  <%if session("Cliente_Codigo_Empresa")="TECO" then%>
					<ul class="treeview-menu user-data-ul">
					  <li<%if pageGroup = "micuenta" and pageName = "Misdatos"  then%> class="active"<%end if%>><a href="mis-datos/"><i class="fa <%if pageGroup = "micuenta" and pageName = "Misdatos"  then%>fa-circle<%else%>fa-circle-o<%end if%>"></i> Mis datos</a></li>                
					
						  
					</ul>
					<a href="CONTROL_TELECOM/" class="user-data">
						<span>CONTROL</span> <i class="fa fa-angle-right pull-right"></i>
					</a>
			 <%elseif session("Cliente_Codigo_Empresa")="SANTANDER" then%>
			  <ul class="treeview-menu user-data-ul">
					  <li<%if pageGroup = "micuenta" and pageName = "Misdatos"  then%> class="active"<%end if%>><a href="mis-datos/"><i class="fa <%if pageGroup = "micuenta" and pageName = "Misdatos"  then%>fa-circle<%else%>fa-circle-o<%end if%>"></i> Mis datos</a></li>                
					
						  
					</ul>
				 
			  <%else%>
				  <%if esOperador then%>
					<ul class="treeview-menu user-data-ul">
					  <li<%if pageGroup = "micuenta" and pageName = "Misdatos"  then%> class="active"<%end if%>><a href="mis-datos/"><i class="fa <%if pageGroup = "micuenta" and pageName = "Misdatos"  then%>fa-circle<%else%>fa-circle-o<%end if%>"></i> Mis datos</a></li>                						  
					</ul>		
					
					<%if session("Cliente_Codigo_Empresa")<>"NEWPGA" then%>
					<a href="principal/NARANJA/" class="user-data">
						<span>GUIAS</span> <i class="fa fa-sort-desc pull-right"></i>
					</a>
					<%end if%>
					
					<%if session("Habilitado_Santander") then%>
					<a href="principal/SANTANDER/" class="user-data">
						<span>SANTANDER</span> <i class="fa fa-sort-desc pull-right"></i>
					</a>
					<%end if%>
					
					<%if session("Habilitado_OperaClientePGA") then%>
					<a href="principal/NEWPGA/" class="user-data">
						<span>CLIENTEPGA</span> <i class="fa fa-sort-desc pull-right"></i>
					</a>
					<%end if%>
					
					<%if session("Habilitado_OperaClienteEventual")  then%>
					<a href="principal/EVENTUALES/" class="user-data">
						<span>EVENTUALES</span> <i class="fa fa-sort-desc pull-right"></i>
					</a>
					<%end if%>
					
					 
					<%if session("Cliente_AsignadorExterno") then%>
					<a href="asignacionexterna/" class="user-data">
						<span>Asignacion Externa</span> 
					</a>
					<a href="hojaderuta/" class="user-data">
						<span>Hoja de ruta</span> 
					</a>
					<%end if%>
					
					<%if session("usuarioID")=0 then%>
					<a href="principal/TELECOM/" class="user-data">
						<span>TELECOM</span> <i class="fa fa-sort-desc pull-right"></i>
					</a>
					<%end if%>

					 
					
				  <%end if%>
			 <%end if%>
            </li>
          </ul>
           
          <!-- sidebar menu: : style can be found in sidebar.less -->
          <ul class="sidebar-menu">	

            <%if esOperador then%>
              <%primero =true
              set Menu=conn.execute("select distinct me.menuID,me.nombre,me.orden,me.iconoMenu from Permisos pe inner join paginas pa on pa.paginaID=pe.PaginaID inner join menu me on me.menuID=pa.menuID where  pe.UsuarioID=" & session("UsuarioID") & " and me.borrado=0  and (pe.Alta=1 or pe.Baja=1 or pe.Modi=1 or pe.Consulta=1) order by me.orden")
              while not Menu.eof%>
                
                  
                <%if primero then
                primero = false%>
				
				<%if session("Cliente_Codigo_Empresa")<>"SANTANDER" and session("Cliente_Codigo_Empresa")<>"NEWPGA" then%>
				 <li class="treeview<%if pageGroup = "principal" and pageName = "principal" then%> active<%end if%>">
                    <a href="principal/NARANJA/">
                      <i class="fa fa-bar-chart"></i>
                      <span>Tablero</span>
                    </a>
                  </li>
				<%end if%>
				   
					
					  
                <%end if%>
                <li class="treeview<%if Menu("Nombre") = pageGroup then%> active<%end if%>">
				        <%colorLinea=""
						colorbackground = ""
						colorItem = ""
						if replace(lcase(Menu("Nombre"))," ","")="enviostn" then 
							colorItem = ""
							colorLinea="color: #f39c12"
							colorbackground="border-left:3px solid #f39c12;"
						end if
						if replace(lcase(Menu("Nombre"))," ","")="enviossantander" then 
							colorItem = ""
							colorLinea="color: #f70000"
							colorbackground="border-left:3px solid #f70000;"
						end if
						if replace(lcase(Menu("Nombre"))," ","")="enviosnewpga" then 
							colorItem = ""
							colorLinea="color: #8b9bff"
							colorbackground="border-left:3px solid #6b7cff;"
						end if
						if replace(lcase(Menu("Nombre"))," ","")="envioseventuales" then 
							colorItem = ""
							colorLinea="color: #33D68B"
							colorbackground="border-left:3px solid #33D68B;"
						end if
						%>
						<a href="#">
						  <i class="<%=Menu("iconoMenu")%>"></i>
						  <span style="<%=colorLinea%>"><strong><%=ucase(Menu("Nombre"))%></strong></span>						  
						  <i class="fa fa-angle-left pull-right"></i>                  
                        </a>
						<ul class="treeview-menu" style="<%=colorbackground%>">               
						<%set Items=conn.Execute("select * , pa.icono from paginas pa inner join Permisos Pe on Pe.PaginaID=Pa.PaginaID where pa.MenuID=" & Menu("MenuID") & " and UsuarioID=" & session("UsuarioID") & " and Consulta=1   order by Orden")
						while not Items.eof
							s = "fa-circle"
							if Items("icono")<>"" then iconopage = Items("icono")
							
							%>
							<li <%if Menu("Nombre") = pageGroup and pageName = replace(Items("Nombre"), " ", "")  then%> class="active"  <%end if%>><a href="<%=Items("LinkAmigable")%>/"><i class="fa <%if Menu("Nombre") = pageGroup and pageName = replace(Items("Nombre"), " ", "")  then%> <%=iconopage%> <%else%> <%=iconopage%>-o <%end if%>"></i><span style="<%=colorItem%>"><%=Items("Nombre")%></span>
							 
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