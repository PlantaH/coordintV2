<%
pageGroup = "Usuarios"
pageName = "ABMUsuarios"
session("draw") = 0


URL_XHR  = "USR_Usuarios_XHR.asp"
URL_ALTA = "usuarios-modi"
URL_BAJA = "usuarios-baja"
URL_PERM = "usuarios-permisos"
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
        
		<%''Files (CSS y js IE<9) que personalizan el sitema%>
        <!-- #include file="includes/head_template_custome.asp" -->
		
    </head>
 
    <!--<body class="<%=Application("SiteSkin")%>">-->
    <body class="hold-transition sidebar-mini">
        <!-- header -->
        <!-- #include file="includes/header.asp" -->
        
        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- home -->
        <!-- #include file="ASP/USR_Usuarios_Principal.asp" -->
 
        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
        
        <%''Inicia personalizado JS de la página%>
		<!--<script src="plugins/datatables/jquery.dataTables.js" type="text/javascript"></script>-->

        <script src="plugins/datatables/datatables.min.js" type="text/javascript"></script>
		
		<script src="plugins/datatables/jquery.dataTables.min.js" type="text/javascript"></script>
		
        <!--<script src="plugins/datatables/dataTables.bootstrap.js" type="text/javascript"></script>-->
     
        <script src="plugins/datatables/dataTables.bootstrap.min.js" type="text/javascript"></script>
        <!-- SlimScroll -->
        <script src="plugins/slimScroll/jquery.slimscroll.min.js" type="text/javascript"></script>
        <!-- FastClick -->
        <script src='plugins/fastclick/fastclick.min.js'></script>
        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>
		
		<script src="plugins/pagination/listboxWithButtons.js?v=0.0.1" type="text/javascript"></script>
		
        <!-- page script -->
        <script type="text/javascript">		
			
            $(function () {			
                $('#tablaDatos').dataTable({
					
					 "sPaginationType": "listboxWithButtons",
					 
                    //Opcional, se usa para ocultar columna/s
                    //En caso de usarse se deben pasar la cantidad total de columnas
                    "columns": [
                    { "visible": false},
                    { "visible": true },
                    { "visible": true }, 
					{ "visible": true }, 
					{ "visible": true },					
                    { 
                        "visible": true, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-key table-item-permission" data-original-title="Permission"></i>'; }
                    },
                    { 
                        "visible": true, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-trash-o table-item-delete" data-original-title="Delete"></i>'; }
                    }
                    ],
                    //
					
					"columnDefs": [
					{ "width": "15%", "targets": 3 },
					{ "width": "5%", "targets": 4 },
					{ "width": "5%", "targets": 5 },
					{ "width": "5%", "targets": 6 }
					],
					
                    "displayLength": 10,
                    "lengthMenu": [[10, 20, 25, 50], [10, 20, 25, 50]],
                    "responsive": true,
                    "processing": true,
                    "serverSide": true,
                    "ajax": {
                        url: "ASP/<%=URL_XHR%>", // json datasource
                        //data: {action: 'getEMP2'},
                        type: 'post'  // method  , by default get
                    },
                    "language": {
                        "url": "<%=Application("SiteLang")%>"
                    }

                });
				 
            });
			 
			$(document).ready(function() {
				var table = $('#tablaDatos').DataTable();				 
							 
		
				$('#tablaDatos tbody').on('click', 'tr', function() {				
					var data = table.row(this).data();					 					
				} );
				
				$('#tablaDatos tbody').on('click', 'td', function () {					
					var rowIdx = table.cell(this).index().row;				 
					var data = table.row(rowIdx).data();		

					var info = table.page.info();
					var pageNmr = info.page;
					
					if ( (table.cell(this).index().columnVisible != 3) && (table.cell(this).index().columnVisible != 4)  && (table.cell(this).index().columnVisible != 5) ) {
						window.location = "<%=URL_ALTA%>/" + data[0] + "/" + pageNmr + "/"
					}else{
						if (table.cell(this).index().columnVisible == 5)  {
							if (window.confirm("Desea eliminar?")) { 
								window.location = "<%=URL_BAJA%>/" + data[0] + "/" + pageNmr + "/"
							};
						}else{
							window.location = "<%=URL_PERM%>/" + data[0] + "/" + pageNmr + "/"
						};
					};
				} );
			} );
			
			
			
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
