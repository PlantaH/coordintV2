<%
pageGroup = "WebSite"
pageName = "Bannersofertas"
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
		
		<%''Inicia upload de archivos%>
        <link href="plugins/jQuery-File-Upload-9.21.0/css/jquery.fileupload.css" rel="stylesheet">
        <!-- blueimp Gallery styles -->
        <link rel="stylesheet" href="https://blueimp.github.io/Gallery/css/blueimp-gallery.min.css">
        <!-- CSS to style the file input field as button and adjust the Bootstrap progress bars -->
        <link rel="stylesheet" href="plugins/jQuery-File-Upload-9.21.0/css/jquery.fileupload.css">
        <link rel="stylesheet" href="plugins/jQuery-File-Upload-9.21.0/css/jquery.fileupload-ui.css">
        <!-- CSS adjustments for browsers with JavaScript disabled -->
        <noscript><link rel="stylesheet" href="plugins/jQuery-File-Upload-9.21.0/css/jquery.fileupload-noscript.css"></noscript>
        <noscript><link rel="stylesheet" href="plugins/jQuery-File-Upload-9.21.0/css/jquery.fileupload-ui-noscript.css"></noscript>
        <%''Fin upload de archivos%>

        <!-- iCheck for checkboxes and radio inputs -->
		<link href="plugins/iCheck/all.css" rel="stylesheet" type="text/css" />
        
		<%''Files (CSS y js IE<9) que personalizan el sitema%>
        <!-- #include file="includes/head_template_custome.asp" -->
        
    </head>

    <body class="hold-transition sidebar-mini">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->
        
        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- home -->
        <!-- #include file="ASP/BAN_Ofertas_AltaModi.asp" -->
 
        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
		
		<%''Scripts para upload de archivos%>
        <!-- #include file="includes/upload_jquery.asp" -->
        
        <%''Inicia personalizado JS de la página%>
		<script src="plugins/datatables/jquery.dataTables.js" type="text/javascript"></script>
        <script src="plugins/datatables/dataTables.bootstrap.js" type="text/javascript"></script>
        <!-- SlimScroll -->
        <script src="plugins/slimScroll/jquery.slimscroll.min.js" type="text/javascript"></script>
        <!-- FastClick -->
        <script src='plugins/fastclick/fastclick.min.js'></script>
        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>
		
		<!-- blueimp Gallery script -->
        <script src="https://blueimp.github.io/Gallery/js/jquery.blueimp-gallery.min.js"></script>

        <!-- Validator -->
        <script src="plugins/bootstrapValidator/js/bootstrapValidator.js" type="text/javascript"></script>

		<!-- Box alerts -->
        <script src="plugins/bootbox/bootbox.min.js"></script>
		
        <!-- iCheck 1.0.1 -->
		<script src="plugins/iCheck/icheck.min.js" type="text/javascript"></script>
        <%''Fin personalizado JS de la página%>

        <script>
		
            //Flat red color scheme for iCheck
            $('input[type="checkbox"].flat-blue, input[type="radio"].flat-blue').iCheck({
                checkboxClass: 'icheckbox_flat-blue',
                radioClass: 'iradio_flat-blue'
            });

		</script>

    </body>

</html>
