<%
pageName = "Estadisticas"
pageGroup = "Envios Eventuales"
%>
<!DOCTYPE html>
<html lang="es">

    <head>
        
		<%''Común al sitema%>
        <!-- #include file="includes/head.asp" -->

        <%''Inicia personalizado CSS de la página%>
        <!-- DATA TABLES -->
        <link href="plugins/datatables/dataTables.bootstrap.css" rel="stylesheet" type="text/css" />
		<%''Fin personalizado CSS de la página%>
		
		  <!-- fullCalendar 2.2.5-->
		<link href="plugins/fullcalendar/fullcalendar.min.css" rel="stylesheet" type="text/css" />
		<link href="plugins/fullcalendar/fullcalendar.print.css" rel="stylesheet" type="text/css" media='print' />
  
		<!-- Ionicons -->
		<link href="plugins/Ionicons/css/ionicons.min.css"  rel="stylesheet" >
        
		<%''Files (CSS y js IE<9) que personalizan el sitema%>
        <!-- #include file="includes/head_template_custome.asp" -->
        
    </head>

    <body class="hold-transition sidebar-mini">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->
        
        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- home -->
        <!-- #include file="reportes/EVE_Reporte_Estadistica.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
        
        <%''Inicia personalizado JS de la página%>
		<script src="plugins/datatables/jquery.dataTables.js" type="text/javascript"></script>
        <script src="plugins/datatables/dataTables.bootstrap.js" type="text/javascript"></script>
        <!-- SlimScroll -->
        <script src="plugins/slimScroll/jquery.slimscroll.min.js" type="text/javascript"></script>
        <!-- FastClick -->
        <script src='plugins/fastclick/fastclick.min.js'></script>
        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>
		
		 
        <%''Fin personalizado JS de la página%>
		<script>
		 
			 
			
			function abrirReporteServiciosxDia(){
				  
				document.getElementById("formReporte1").action = 'EVE_Reporte_EstadisticaServicioPorDia_Imprimir.asp' 
				
			
			}
			
			function exportarReporteServiciosxDia(){
				 
				
			 	document.getElementById("formReporte1").action = 'EVE_Reporte_EstadisticaServicioResumen_Exportar.asp' 
				
			
			}
			
			function exportarReporteServicio(){
				 
				
			 	document.getElementById("formReporte2").action = 'EVE_Reporte_EstadisticaServicioPorDia_Exportar.asp' 
				
			
			}
       
    </script>
     
    </body>

</html>
