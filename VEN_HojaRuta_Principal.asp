<%
 
pageGroup = "Envios"
pageName = "Hojaderuta"
 
 
session("draw") = 0


URL_XHR  = "VEN_HojaRuta_XHR.asp"
URL_ALTA = ""
URL_BAJA = ""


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

    <body class="hold-transition sidebar-mini">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->
        
        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- home -->
        <!-- #include file="ASP/VEN_HojaRuta_Principal.asp" -->
 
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
		
		
		<script src="plugins/pagination/listboxWithButtons.js" type="text/javascript"></script>
		
        <!-- page script -->
        <script type="text/javascript">		
			
            $(function () {			
                $('#tablaDatos').dataTable({
					scrollX: true,
					 
					
					
					 "sPaginationType": "listboxWithButtons",
					 
                    //Opcional, se usa para ocultar columna/s
                    //En caso de usarse se deben pasar la cantidad total de columnas
                    "columns": [
                    { "visible": false},
					{ "visible": false},
                    { "visible": true , "orderable": false},
					{ "visible": true , "orderable": false},
				    { "visible": true , "orderable": false},
					{ 
                        "visible": true, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-list-alt table-item-permission" data-original-title="Ruta"></i>'; }
                    },
					{ 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-list-alt table-item-permission" data-original-title="Ruta"></i>'; }
                    },
                    { 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-files-o table-item-permission" data-original-title="Guias"></i>'; }
                    },
					{ 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-exchange table-item-permission" data-original-title="Traspasar"></i>'; }
                    },
					{ 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-barcode table-item-permission" data-original-title="Traspasar"></i>'; }
                    },
					{ 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-map-marker table-item-permission" data-original-title="Traspasar"></i>'; }
                    }
                    ],
                    //
					
					"columnDefs": [
					{ "width": "50%", "targets": 1 },
					{ "width": "30%", "targets": 2 }   
					],
					
                    "displayLength": 50,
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
				// Setup - add a text input to each footer cell
				$('#tablaDatos tfoot th').each( function () {
					var title = $('#tablaDatos tfoot th').eq( $(this).index() ).text();
					 $(this).html( '<input type="text" class="form-control" placeholder="'+title+'" />' );
				} );
			 
				// DataTable
				var table = $('#tablaDatos').DataTable();
				 
				// Apply the filter
				$("#tablaDatos tfoot input").on( 'keyup change', function () {
					table
						.column( $(this).parent().index()+':visible' )
						.search( this.value )
						.draw();
				} );				 
							 
		
				$('#tablaDatos tbody').on('click', 'tr', function() {				
					var data = table.row(this).data();					 					
				} );
				
				$('#tablaDatos tbody').on('click', 'td', function () {					
					var rowIdx = table.cell(this).index().row;				 
					var data = table.row(rowIdx).data();		

					var info = table.page.info();
					var pageNmr = info.page;
					
					if (table.cell(this).index().columnVisible == 3)  { 
						window.open("imprimirhoja/" + data[0] + "/" + data[1] + "/SB/")						 
					}
					if (table.cell(this).index().columnVisible == 4)  { 
						window.open("imprimirhoja/" + data[0] + "/" + data[1] + "/CB/")						 
					}
					if (table.cell(this).index().columnVisible == 5)  { 
						window.open("imprimirguias/" + data[0] + "/" + data[1] + "/")						 
					}
					if (table.cell(this).index().columnVisible == 6)  { 
						window.open("traspasarhoja/" + data[0] + "/" + data[1] + "/")			 
					}
					if (table.cell(this).index().columnVisible == 7)  { 
						window.open("imprimirbarras/" + data[0] + "/" + data[1] + "/")			 
					}
					if (table.cell(this).index().columnVisible == 8)  { 
						window.open("maparuta/" + data[0] + "/" + data[1] + "/")			 
					}
				} );
			} );
			
			
			
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
