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

if request("cliente") = "SANTANDER" then
	solapa_activa="SANTANDER"
	table = " Lista_Envios_SANTANDER "
	img = "santander.png"
	linkPendientes = "enviossantander/100/"
	linkEntramite = "enviossantander/1200/"
	linkEntrasito = "enviossantander/200/"
	linksinfin = "enviossantander/300/"
end if	

if request("cliente") = "RECUPERO" then
	solapa_activa="RECUPERO"
	table = " Lista_Envios_Recupero "
	img = "conectta.png"
	linkPendientes = "enviosrecupero/100/"
	
	linkEntrasito = "enviosrecupero/200/"
end if	

if request("cliente") = "NEWPGA" then
	solapa_activa="NEWPGA"
	table = " Lista_Envios_Cliente "
	img = "pga.jpg"
	linkPendientes = "envioscliente/100/"
	linkEntramite = "envioscliente/1200/"
	linkEntrasito = "envioscliente/200/"
	linksinfin = "envioscliente/300/"
end if


if request("cliente") = "EVENTUALES" then
	solapa_activa="EVENTUALES"
	table = " Lista_Envios_eventuales "
	img = ""
	linkPendientes = "envioseventuales/100/"
	linkEntramite = "envioseventuales/1200/"
	linkEntrasito = "envioseventuales/200/"
	linksinfin = "envioseventuales/300/"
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
		  
		<!-- 
		  
		  <li <%if solapa_activa="SANTANDER" then%>class="active"<%end if%>><a href="principal/SANTANDER/" >SANTANDER</a></li>
		  
		   <li <%if solapa_activa="NEWPGA" then%>class="active"<%end if%>><a href="principal/NEWPGA/" >NEWPGA</a></li>
		   
		   <%if session("Habilitado_OperaClienteEventual") then%>
		   <li <%if solapa_activa="EVENTUALES" then%>class="active"<%end if%>><a href="principal/EVENTUALES/" >EVENTUALES</a></li>
		   <%end if%>
		   -->
		  
	      <!--<li <%if solapa_activa="RECUPERO" then%>class="active"<%end if%>><a href="principal/RECUPERO/" >RECUPERO</a></li> -->		
		</ul>
		</div>
	</div>
	<!--<div class="col-xs-12 col-lg-12 text-center" >
		<img src="https://www.nhz.com.ar/si/upload/<%=img%>" width="100px" > 
	</div>-->
</div>
<%if solapa_activa<>"RECUPERO" then %>

	<%if session("Cliente_Master")  then
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=1 and historico=0")
		t_SinAsig = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=2 and historico=0")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=7 and historico=0")
		t_enRemitenteNoRetira = rV("cantidad")
		
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=3 and historico=0")
		t_enTransito = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=4 and historico=0")
		t_enDestinatario = rV("cantidad")
		
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=5 and historico=0")
		t_NoEntregado = rV("cantidad")

		 
	%>
	 
		
	  <div class="row">
	  
			<div class="col-md-12">
				
				<div class="box box-default collapsed-box">
                  <div class="box-header with-border">
                    <h3 class="box-title">Guias sin asignar</h3>
                    <div class="box-tools pull-right">
                      <button class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-plus"></i></button>
                    </div><!-- /.box-tools -->
                  </div><!-- /.box-header -->
                  <div class="box-body">
                    <table width="100%" class="table" border="1">
						<tr style="background-color:#D9624C">
							<td width="20%">Guia</td>
							<td>Direccion</td>
						</tr>
						<%
						totalPendientes=0
						set rAs = conn.execute("select * from enviosbase where historico=0 order  by fechaCarga")
						while not rAs.eof 
							totalPendientes = totalPendientes + 1%>
							<tr>
								<td><%=rAs("nroguia")%></td>
								<td><%=rAs("domicilio")%>,<%=rAs("localidad")%>,<%=rAs("provincia")%></td>
							</tr>
							<%rAs.movenext
						wend
						set rAs = nothing%>
						<tr style="background-color:#C7ABA5">
							<td>Total</td>
							<td><%=totalPendientes%></td>
						</tr>
					</table>
                  </div><!-- /.box-body -->
                </div><!-- /.box -->
				
				 
						
				 
			</div>
		</div>
	  
	  
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
       <div class="box box-default collapsed-box">
                  <div class="box-header with-border">
                    <h3 class="box-title">Servicios Abiertos</h3>
                    <div class="box-tools pull-right">
                      <button class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-plus"></i></button>
                    </div><!-- /.box-tools -->
                  </div><!-- /.box-header -->
                  <div class="box-body">
				  
	  
		
	  <div class="row">
	  
	   <!-- ./col -->
        <div class="col-lg-2 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-red">
            <div class="inner">
              <h3><%=t_SinAsig%></h3>

              <p>Sin Asignar</p>
            </div>
            <div class="icon">
              <i class="ion ion-alert-circled"></i>
            </div>
           <!-- <a href="rutas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
        <!-- ./col -->
		
        <div class="col-lg-2 col-xs-6">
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
		
		 <div class="col-lg-2 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-gray">
            <div class="inner">
              <h3><%=t_enRemitenteNoRetira%></h3>

              <p>No Retirada</p>
            </div>
            <div class="icon">
              <i class="ion ion-android-archive"></i>
            </div>
            <!-- <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
        
        <!-- ./col -->
        <div class="col-lg-2 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><%=t_enTransito%></h3>

              <p>En calle</p>
            </div>
            <div class="icon">
              <i class="ion ion-clock"></i>
            </div>
            <!-- <a href="ventas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
		<!-- ./col -->
        <div class="col-lg-2 col-xs-6">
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
		 <div class="col-lg-2 col-xs-6">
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
	<div class="row">
	<!-- ./col -->
		<a href="principal_desglosado/<%=request("cliente")%>/">
		<div class="col-lg-4 col-xs-12">		</div>
        <div class="col-lg-4 col-xs-12">
          <!-- small box -->
          <div class="small-box bg-maroon">
            <div class="inner">
              <h3><%=t_SinAsig+t_enRemitente+t_enRemitenteNoRetira+t_enTransito+t_enDestinatario+t_NoEntregado%></h3>

              <p>TOTAL SERVICIOS ABIERTOS</p>
            </div>
            
          </div>
        </div>
		<div class="col-lg-4 col-xs-12">		</div>
		<!-- ./col -->
		</a>
    </div>   
	
	</div>
	</div>
		<!---------------------------------------------------------------------------------->
	<%end if%>
	
	<!-- /.row -->
	<%if session("Cliente_Master")  then%>	
		<!---------------------------------------------------------------------------------->
		
		<%
		  
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=4   and historico=1")
		t_entregaHistorico = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=5   and historico=1")
		t_noentregaHistorico = rV("cantidad")
		 %>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
        <div class="box box-default collapsed-box">
                  <div class="box-header with-border">
                    <h3 class="box-title">Servicios Pendientes de Cierre</h3>
                    <div class="box-tools pull-right">
                      <button class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-plus"></i></button>
                    </div><!-- /.box-tools -->
                  </div><!-- /.box-header -->
                  <div class="box-body">
		 
	  <div class="row">
	  
	  
		
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-green">
            <div class="inner">
              <h3><%=t_entregaHistorico%></h3>

              <p>Entregadas</p>
            </div>
            <div class="icon">
              <i class="ion ion-cash"></i>
            </div>
           <!--  <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
        
        <!-- ./col -->
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-red">
            <div class="inner">
              <h3><%=t_noentregaHistorico%></h3>

              <p>NO entregadas</p>
            </div>
            <div class="icon">
              <i class="ion ion-android-alert"></i>
            </div>
            <!-- <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
		<!-- ./col -->
     </div>   
	 
	 </div>
	 </div>
	
	 
        <%end if%> 
		
		<!---------------------------------------------------------------------------------->

	 <!-- /.row -->
	<%if session("Cliente_Master")  then%>	
		<!---------------------------------------------------------------------------------->
		
		<%
		  
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoID=4   and historico=1")
		t_entregaHistorico = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoID=5   and historico=1")
		t_noentregaHistorico = rV("cantidad")
		 %>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
        <!-- Small boxes (Stat box) -->
        <div class="box box-default collapsed-box">
                  <div class="box-header with-border">
                    <h3 class="box-title">Servicios Cerrados</h3>
                    <div class="box-tools pull-right">
                      <button class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-plus"></i></button>
                    </div><!-- /.box-tools -->
                  </div><!-- /.box-header -->
                  <div class="box-body">
				  
	   
		
	  <div class="row">
	  
	  
		
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-green">
            <div class="inner">
              <h3><%=t_entregaHistorico%></h3>

              <p>Entregadas</p>
            </div>
            <div class="icon">
              <i class="ion ion-cash"></i>
            </div>
            <!-- <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
        
        <!-- ./col -->
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-red">
            <div class="inner">
              <h3><%=t_noentregaHistorico%></h3>

              <p>NO entregadas</p>
            </div>
            <div class="icon">
              <i class="ion ion-android-alert"></i>
            </div>
            <!-- <a href="ventasfinalizadas/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>-->
          </div>
        </div>
		<!-- ./col -->
     </div>   
	 
	 </div>  
</div>  	 
        
        <%end if%> 
		
		<!---------------------------------------------------------------------------------->
	<%if not session("Cliente_Master")  then%>	
	
	<%
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=2 and usuarioID=" & session("usuarioID") & " and historico=0")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and estadoID=3 and usuarioID=" & session("usuarioID")  & " and historico=0")
		t_enTransito = rV("cantidad")
		
		if solapa_activa="SANTANDER" or solapa_activa="NEWPGA"  or solapa_activa="EVENTUALES" then
			set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and historico=0 and estadoID in(4,5) and usuarioID=" & session("usuarioID")  & " and historico=0")
			t_sinFin = rV("cantidad")
			
			set rV=conn.execute("select count(*) as cantidad from " & table & " where cierreID=0 and historico=0 and estadoID in(12) and usuarioID=" & session("usuarioID")  & " and historico=0")
			t_enTramite = rV("cantidad")
		
		end if
		 %>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
      
	  <div class="row">
			<div class="col-lg-12 col-xs-12">
			  <h2>Servicios Activos</h2>
			</div>
		</div>
	  <div class="row">
	  
	  
		
        <!--<div class="col-lg-6 col-xs-6">
           
          <div class="small-box bg-aqua">
            <div class="inner">
              <h3><%=t_enRemitente%></h3>

              <p>Retirar en remitente</p>
            </div>
            <div class="icon">
              <i class="ion ion-bag"></i>
            </div>
            <a href="<%=linkPendientes%>" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>
          </div>
        </div>-->
        
		<%if solapa_activa="SANTANDER" or solapa_activa="NEWPGA"  or solapa_activa="EVENTUALES"  then%>
		<!-- ./col -->
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-orange">
            <div class="inner">
              <h3><%=t_enTramite%></h3>

              <p>En tramite</p>
            </div>
            <div class="icon">
              <i class="ion ion-clock"></i>
            </div>
            <a href="<%=linkEntramite%>" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>
          </div>
        </div>
		<!-- ./col -->
		<%end if%>
        <!-- ./col -->
        <div class="col-lg-12 col-xs-12">
          <!-- small box -->
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><%=t_enTransito%></h3>

              <p>En calle</p>
            </div>
            <div class="icon">
              <i class="ion ion-clock"></i>
            </div>
            <a href="<%=linkEntrasito%>" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>
          </div>
        </div>
		<!-- ./col -->
		
		<%if solapa_activa="SANTANDER" or solapa_activa="NEWPGA" or solapa_activa="EVENTUALES" then%>
		 <!-- ./col -->
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-blue">
            <div class="inner">
              <h3><%=t_sinFin%></h3>

              <p>Sin Finalizar</p>
            </div>
            <div class="icon">
              <i class="ion ion-clock"></i>
            </div>
            <a href="<%=linksinfin%>" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>
          </div>
        </div>
		<!-- ./col -->
		<%end if%>
        
       
      </div>
     <%end if%>
<%end if%>	
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->
<!-- /.content-wrapper --> 