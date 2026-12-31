<%
pageName = "HojasdeRuta"
pageGroup = "Reportes"
%>
<!DOCTYPE html>
<html lang="es">

    <head>
        
		<%''Común al sitema%>
        <!-- #include file="includes/head.asp" -->
<%
' El menu marca la opcion comparando nombres exactos: se toman de la base,
' asi sigue marcada aunque se renombre el menu (antes era "Reportes TN")
set rsMenu = conn.execute("select top 1 me.nombre as menuNombre, pa.Nombre as paginaNombre from paginas pa inner join menu me on me.menuID=pa.menuID where me.borrado=0 and me.nombre like 'Reportes%' and replace(pa.Nombre,' ','')='HojasdeRuta' order by me.orden")
if not rsMenu.eof then
	pageGroup = rsMenu("menuNombre").Value
	pageName = replace(rsMenu("paginaNombre").Value, " ", "")
end if
rsMenu.close
set rsMenu = nothing
%>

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
        <!-- #include file="reportes/RPT_Reporte_Hoja.asp" -->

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
		 
			 
			function abrirReporte(){
				 
				
				document.getElementById("formABM").action = 'RPT_Reporte_Hoja_Imprimir.asp' 
				
			
			}
		 
       
       
    </script>
     
    </body>

</html>
