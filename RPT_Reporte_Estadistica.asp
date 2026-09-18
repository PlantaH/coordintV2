<%
pageName = "Estadistica"
pageGroup = "Reportes TN"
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
        <!-- #include file="reportes/RPT_Reporte_Estadistica.asp" -->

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
			function imprimirAccesoNaranja(){			
				document.getElementById("formABM").action = 'RPT_Reporte_AccesoNaranja_Imprimir.asp' 			
			}
			function exportarAccesoNaranja(){			
				document.getElementById("formABM").action = 'RPT_Reporte_AccesoNaranja_Exportar.asp' 			
			}
			function eliminarAccesoNaranja(){			
				document.getElementById("formABM").action = 'RPT_Reporte_AccesoNaranja_Eliminar.asp' 			
			}
			
			function abrirReporte(){
				 
				
				document.getElementById("formABM").action = 'RPT_Reporte_Estadistica_Imprimir.asp' 
				
			
			}
			function exportarReporte(){
				 
				
				document.getElementById("formABM").action = 'RPT_Reporte_Estadistica_Exportar.asp' 
				
			
			}
			
			function abrirReportexDia(){
				 
				
				document.getElementById("formABMxDia").action = 'RPT_Reporte_EstadisticaPorDia_Imprimir.asp' 
				
			
			}
			function exportarReportexDia(){
				 
				
				document.getElementById("formABMxDia").action = 'RPT_Reporte_EstadisticaPorDia_Exportar.asp' 
				
			
			}
			function exportarReportexDia_extendido(){
				 
				
				document.getElementById("formABMxDia").action = 'RPT_Reporte_EstadisticaPorDia_Extendido_Exportar.asp' 
				
			
			}
			
			/**/
			
			function abrirReportexDiaSubTipo(){
				 
				
				document.getElementById("formABMxDiaSubTipo").action = 'RPT_Reporte_EstadisticaPorDiaSubTipo_Imprimir.asp' 
				
			
			}
			function exportarReportexDiaSubTipo(){
				 
				
				document.getElementById("formABMxDiaSubTipo").action = 'RPT_Reporte_EstadisticaPorDiaSubTipo_Exportar.asp' 
				
			
			}
			/**/
			
			function abrirReporteServiciosGeneral(){
				 
				
				document.getElementById("formABMServicioGeneral").action = 'RPT_Reporte_EstadisticaGeneral_Imprimir.asp' 
				
			
			}
			
			
			function abrirReporteServiciosxDia(){
				  
				document.getElementById("formABMServicioxDia").action = 'RPT_Reporte_EstadisticaServicioPorDia_Imprimir.asp' 
				
			
			}
			
			function exportarReporteServiciosxDia(){
				 
				
				document.getElementById("formABMServicioxDia").action = 'RPT_Reporte_EstadisticaServicioPorDia_Exportar.asp' 
				
			
			}
			
			function abrirReporteServiciosxDiaApi(){
				  
				document.getElementById("formABMServicioxDiaApi").action = 'RPT_Reporte_EstadisticaServicioPorDiaApi_Imprimir.asp' 
				
			
			}
			
			function exportarReporteServiciosxDiaApi(){
				 
				
				document.getElementById("formABMServicioxDiaApi").action = 'RPT_Reporte_EstadisticaServicioPorDiaApi_Exportar.asp' 
				
			
			}
			
			function abrirReporteServiciosxDiaApiLog(){
				  
				document.getElementById("formABMServicioxDiaApiLog").action = 'RPT_Reporte_EstadisticaServicioPorDiaApiLog_Imprimir.asp' 
				
			
			}
			
			function exportarReporteServiciosxDiaApiLog(){
				 
				
				document.getElementById("formABMServicioxDiaApiLog").action = 'RPT_Reporte_EstadisticaServicioPorDiaApiLog_Exportar.asp' 
				
			
			}
			
			
			function abrirReporteServiciosxCodigoPostal(){
				  
				document.getElementById("formABMServicioxCodigoPostal").action = 'RPT_Reporte_EstadisticaServicioPorCodigoPostal_Imprimir.asp' 
				
			
			}
			
			function exportarReporteServiciosxCodigoPostal(){
				 
				
				document.getElementById("formABMServicioxCodigoPostal").action = 'RPT_Reporte_EstadisticaServicioPorCodigoPostal_Exportar.asp' 
				
			
			}
       
	   
			function abrirReporteServiciosxCambioEstado(){
				  
				document.getElementById("formABMServicioxCambioEstado").action = 'RPT_Reporte_EstadisticaServicioPorCambioEstado_Imprimir.asp' 
				
			
			}
			
			
			
			function abrirReporteDatosGenerales(){
				  
				document.getElementById("formABMServicioDatosGenerales").action = 'RPT_Reporte_EstadisticaServicioDatosGenerales.asp' 
				
			
			}
			function exportarReporteDatosGenerales(){
				 
				
				document.getElementById("formABMServicioDatosGenerales").action = 'RPT_Reporte_EstadisticaServicioDatosGenerales_Exportar.asp' 
				
			
			}
    </script>
     
    </body>

</html>
