<%
if request("cliente") = "NARANJA" then
	solapa_activa="NARANJA"
	table = " Solicitudes "
	img = "tnaranja.png"
	linkPendientes = "enviosnaranja/100/"
	linkEntrasito = "enviosnaranja/200/"
end if	

if request("cliente") = "TELECOM" then
	solapa_activa="TELECOM"
	table = " Lista_Envios_Teco "
	img = "telecom.png"
	linkPendientes = "enviosteco/100/"
	linkEntrasito = "enviosteco/200/"
end if	

%>
<!-- Right side column. Contains the navbar and content of the page -->

<!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    

    <!-- Main content -->
    <section class="content">
	
	<div class="row">
	<div class="col-xs-12 col-lg-12">
	  <!-- Custom Tabs -->
		<div class="nav-tabs-custom">
		<ul class="nav nav-tabs">
		 
		  <li <%if solapa_activa="NARANJA" then%>class="active"<%end if%>><a href="principal/NARANJA/" >GUIAS</a></li> 
		  
		 
		</ul>
		</div>
	</div>
	 
</div>

	<%if session("Cliente_Master")  then
		
		set rs = conn.execute("select UsuarioID, apellido,nombre from usuarios where  usuarioid in (select usuarioID from " & table & " where cierreID=0 and estadoID in (2,3,4,5) and historico=0) order by apellido,nombre")
			
		while not rs.eof	
			set rV=conn.execute("select count(*) as cantidad from " & table & " where usuarioID=" & rs("usuarioID") & " and cierreID=0 and estadoID=2 and historico=0")
			t_enRemitente = rV("cantidad")
			 
			
			set rV=conn.execute("select count(*) as cantidad from " & table & " where usuarioID=" & rs("usuarioID") & " and cierreID=0 and estadoID=3 and historico=0")
			t_enTransito = rV("cantidad")
			set rV=conn.execute("select count(*) as cantidad from " & table & " where usuarioID=" & rs("usuarioID") & " and cierreID=0 and estadoID=4 and historico=0")
			t_enDestinatario = rV("cantidad")
			
			set rV=conn.execute("select count(*) as cantidad from " & table & " where usuarioID=" & rs("usuarioID") & " and cierreID=0 and estadoID=5 and historico=0")
			t_NoEntregado = rV("cantidad")

		 
			%>
			<!---------------------------------------------------------------------------------->
			 <!-- Small boxes (Stat box) -->
		   <div class="row">
				<div class="col-lg-12 col-xs-12">
				  <h2><%=rs("apellido")%>&nbsp;<%=rs("nombre")%></h2>
				</div>
			</div>
			
		  <div class="row">
		  
			
			
			<div class="col-lg-3 col-xs-6">
			  <!-- small box -->
			  <div class="small-box bg-aqua">
				<div class="inner">
				  <h3><%=t_enRemitente%></h3>

				  <p>Clasificacion</p>
				</div>
				<div class="icon">
				  <i class="ion ion-bag"></i>
				</div>
				<!-- <a href="ventas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
			  </div>
			</div>
			 
			<!-- ./col -->
			<div class="col-lg-3 col-xs-6">
			  <!-- small box -->
			  <div class="small-box bg-yellow">
				<div class="inner">
				  <h3><%=t_enTransito%></h3>

				  <p>En transito</p>
				</div>
				<div class="icon">
				  <i class="ion ion-clock"></i>
				</div>
				<!-- <a href="ventas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
			  </div>
			</div>
			<!-- ./col -->
			<div class="col-lg-3 col-xs-6">
			  <!-- small box -->
			  <div class="small-box bg-green">
				<div class="inner">
				  <h3><%=t_enDestinatario%></h3>

				  <p>Entregadas</p>
				</div>
				<div class="icon">
				  <i class="ion ion-cash"></i>
				</div>
				<!-- <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
			  </div>
			</div>
			 <div class="col-lg-3 col-xs-6">
			  <!-- small box -->
			  <div class="small-box bg-red">
				<div class="inner">
				  <h3><%=t_NoEntregado%></h3>

				  <p>No Entregadas</p>
				</div>
				<div class="icon">
				  <i class="ion ion-android-alert"></i>
				</div>
				<!-- <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
			  </div>
			</div>
		   
		</div> 
	 
		<%rs.movenext
	wend
	rs.close
	set rs = nothing
	
	end if%>
	
	 
		
	  
	
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->
<!-- /.content-wrapper --> 