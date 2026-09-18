
<!-- Right side column. Contains the navbar and content of the page -->

<!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    

    <!-- Main content -->
    <section class="content">
	<%if session("Cliente_Master")  then
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=1 and historico=0")
		t_SinAsig = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=2 and historico=0")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=7 and historico=0")
		t_enRemitenteNoRetira = rV("cantidad")
		
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=3 and historico=0")
		t_enTransito = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=4 and historico=0")
		t_enDestinatario = rV("cantidad")
		
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=5 and historico=0")
		t_NoEntregado = rV("cantidad")

		 
%>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
       <div class="row">
			<div class="col-lg-12 col-xs-12">
			  <h2>Servicios Abiertos</h2>
			</div>
		</div>
		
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

              <p>En transito</p>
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
    </div>   
		<!---------------------------------------------------------------------------------->
	<%end if%>
	
	<!-- /.row -->
	<%if session("Cliente_Master")  then%>	
		<!---------------------------------------------------------------------------------->
		
		<%
		  
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=4   and historico=1")
		t_entregaHistorico = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=5   and historico=1")
		t_noentregaHistorico = rV("cantidad")
		 %>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
       <div class="row">
			<div class="col-lg-12 col-xs-12">
			  <h2>Servicios Pendientes de Cierre</h2>
			</div>
		</div>
		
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
	 
	 
	
	
	<%
		  
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoPostalID=8  and historico=1")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and  estadoPostalID=9   and historico=1")
		t_enTransito = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoPostalID=10  and historico=1")
		t_enRezago = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoPostalID=11  and historico=1")
		t_enProblema = rV("cantidad")		%>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
      <div class="row">
	  
	  
		
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><%=t_enRemitente%></h3>

              <p>Rendido en Planta</p>
            </div>
             
          </div>
        </div>
        
        <!-- ./col -->
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-teal">
            <div class="inner">
              <h3><%=t_enTransito%></h3>

              <p>Rendido en cliente</p>
            </div>
            
          </div>
        </div>
		<!-- ./col -->
        
		<!-- ./col -->
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-maroon">
            <div class="inner">
              <h3><%=t_enRezago%></h3>

              <p>Rezago</p>
            </div>
            
          </div>
        </div>
		<!-- ./col -->
		<!-- ./col -->
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-maroon">
            <div class="inner">
              <h3><%=t_enProblema%></h3>

              <p>Con Problemas</p>
            </div>
            
          </div>
        </div>
		<!-- ./col -->
       
      </div>
        <%end if%> 
		
		<!---------------------------------------------------------------------------------->

	 <!-- /.row -->
	<%if session("Cliente_Master")  then%>	
		<!---------------------------------------------------------------------------------->
		
		<%
		  
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoID=4   and historico=1")
		t_entregaHistorico = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoID=5   and historico=1")
		t_noentregaHistorico = rV("cantidad")
		 %>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
       <div class="row">
			<div class="col-lg-12 col-xs-12">
			  <h2>Servicios Cerrados</h2>
			</div>
		</div>
		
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
	 
	 <%
		  
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoPostalID=2  and historico=1")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoPostalID=3  and historico=1")
		t_enTransito = rV("cantidad")
		 %>
		<!---------------------------------------------------------------------------------->
		 <!--
      <div class="row">
	  
	  
		
        <div class="col-lg-6 col-xs-6">
       
          <div class="small-box bg-aqua">
            <div class="inner">
              <h3><%=t_enRemitente%></h3>

              <p>Retirar en remitente</p>
            </div>
             
          </div>
        </div>
        
         
        <div class="col-lg-6 col-xs-6">
          
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><%=t_enTransito%></h3>

              <p>En transito de entrega</p>
            </div>
            
          </div>
        </div>
		 
        
		
       
      </div>
     
	 -->
	 <!---------------------------------------------------------------------------------->
	
	
	<%
		  
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoPostalID=8  and historico=1")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and  estadoPostalID=9   and historico=1")
		t_enTransito = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoPostalID=10  and historico=1")
		t_enRezago = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID in (select id from cierres where periodo=(select max(periodo) from cierres )) and estadoPostalID=11  and historico=1")
		t_enProblema = rV("cantidad")		%>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
      <div class="row">
	  
	  
		
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><%=t_enRemitente%></h3>

              <p>Rendido en Planta</p>
            </div>
             
          </div>
        </div>
        
        <!-- ./col -->
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-teal">
            <div class="inner">
              <h3><%=t_enTransito%></h3>

              <p>Rendido en cliente</p>
            </div>
            
          </div>
        </div>
		<!-- ./col -->
        
		<!-- ./col -->
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-maroon">
            <div class="inner">
              <h3><%=t_enRezago%></h3>

              <p>Rezago</p>
            </div>
            
          </div>
        </div>
		<!-- ./col -->
		<!-- ./col -->
        <div class="col-lg-3 col-xs-3">
          <!-- small box -->
          <div class="small-box bg-maroon">
            <div class="inner">
              <h3><%=t_enProblema%></h3>

              <p>Con Problemas</p>
            </div>
            
          </div>
        </div>
		<!-- ./col -->
       
      </div>
        <%end if%> 
		
		<!---------------------------------------------------------------------------------->
	
	
	<%
		  
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=2 and usuarioID=" & session("usuarioID") & " and historico=0")
		t_enRemitente = rV("cantidad")
		set rV=conn.execute("select count(*) as cantidad from Solicitudes where cierreID=0 and estadoID=3 and usuarioID=" & session("usuarioID")  & " and historico=0")
		t_enTransito = rV("cantidad")
		 %>
		<!---------------------------------------------------------------------------------->
		 <!-- Small boxes (Stat box) -->
      
	  <div class="row">
			<div class="col-lg-12 col-xs-12">
			  <h2>Servicios Activos</h2>
			</div>
		</div>
	  <div class="row">
	  
	  
		
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-aqua">
            <div class="inner">
              <h3><%=t_enRemitente%></h3>

              <p>Retirar en remitente</p>
            </div>
            <div class="icon">
              <i class="ion ion-bag"></i>
            </div>
            <a href="enviosnaranja/100/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>
          </div>
        </div>
        
        <!-- ./col -->
        <div class="col-lg-6 col-xs-6">
          <!-- small box -->
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><%=t_enTransito%></h3>

              <p>En transito de entrega</p>
            </div>
            <div class="icon">
              <i class="ion ion-clock"></i>
            </div>
            <a href="enviosnaranja/200/" class="small-box-footer">Ver m&aacute;s <i class="fa fa-arrow-circle-right"></i></a>
          </div>
        </div>
		<!-- ./col -->
        
       
      </div>
     
	
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->
<!-- /.content-wrapper --> 