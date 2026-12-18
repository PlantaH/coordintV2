<%
pageGroup = "WhatsApp"
pageName = "Mensajes"
%>
<!DOCTYPE html>
<html lang="es">

    <head>

		<%''Comun al sistema%>
        <!-- #include file="includes/head.asp" -->

		<%''Files (CSS y js IE<9) que personalizan el sistema%>
        <!-- #include file="includes/head_template_custome.asp" -->

        <%''Inicia personalizado CSS de la pagina%>
        <link href="dist/css/coordint-whatsapp.css?v=1.0.0" rel="stylesheet" type="text/css" />
		<%''Fin personalizado CSS de la pagina%>

    </head>

    <body class="hold-transition sidebar-mini">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->

        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- whatsapp -->
        <!-- #include file="ASP/WSP_Mensajes_Principal.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->

		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->

        <%''Inicia personalizado JS de la pagina%>
        <!-- SlimScroll -->
        <script src="plugins/slimScroll/jquery.slimscroll.min.js" type="text/javascript"></script>
        <!-- FastClick -->
        <script src='plugins/fastclick/fastclick.min.js'></script>
        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>
        <!-- WhatsApp -->
        <script src="js/coordint-whatsapp.js?v=1.0.0" type="text/javascript"></script>
        <%''Fin personalizado JS de la pagina%>

    </body>

</html>
