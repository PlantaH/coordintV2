<%
pageGroup = "Envios TN"
pageName = "Importar"
session("draw") = 0
 

URL_XHR  = ""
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
		
        
		<%''Files (CSS y js IE<9) que personalizan el sitema%>
        <!-- #include file="includes/head_template_custome.asp" -->
		
    </head>

    <body class="hold-transition sidebar-mini">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->
        
        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- home -->
        <!-- #include file="ASP/UPL_Archivos.asp" -->
 
        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
		
		<%''Scripts para upload de archivos%>
        <!-- #include file="includes/upload_jquery.asp" -->
        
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
		
		<script src="plugins/datatables/jquery.datatables.checkboxes/1.2.11/js/dataTables.checkboxes.min.js" type="text/javascript" ></script>
		<!-- blueimp Gallery script -->
        <script src="https://blueimp.github.io/Gallery/js/jquery.blueimp-gallery.min.js"></script>

        <!-- Validator -->
        <script src="plugins/bootstrapValidator/js/bootstrapValidator.js" type="text/javascript"></script>

		<!-- Box alerts -->
        <script src="plugins/bootbox/bootbox.min.js"></script>
		
		<script src="plugins/pagination/listboxWithButtons.js" type="text/javascript"></script>
		
        <!-- page script -->
        <script type="text/javascript">		
			
            $(function () {			
                $('#tablaDatos').dataTable({
					
					"sPaginationType": "listboxWithButtons",
					
                    //Opcional, se usa para ocultar columna/s
                    //En caso de usarse se deben pasar la cantidad total de columnas
                    "columns": [
                    { "visible": true},
                    { "visible": true},		
                    { 
                        "visible": true, "orderable": false, "targets": 0,
                        "render": function (o) { return '<i class="fa fa-trash-o table-item-delete" data-original-title="Delete"></i>'; }
                    }
                    ],
                    //
					
					"columnDefs": [
					{"targets": 0,   "checkboxes": { "selectRow": true }   },
					{ "width": "5%", "targets": 2 }	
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
							 
				
				$('.js--btn-eliminar-multiple').on('click', function(e){

                    e.preventDefault();
                    
                    var form = this,
                        rows_selected = table.column(0).checkboxes.selected(),
                        info = table.page.info(),
                        pageNmr = info.page;

                    if(rows_selected.length > 0){

                        // Iterate over all selected checkboxes
                        $.each(rows_selected, function(index, rowId){
                            // Create a hidden element 
                            $(form).append(
                                $('<input>')
                                    .attr('type', 'hidden')
                                    .attr('name', 'id[]')
                                    .val(rowId)
                            );
                        });
                                    
						bootbox.confirm({
							message: "Desea eliminar todos los registros seleccionados?",
							backdrop: true,
							buttons: {
								confirm: {
									label: 'Eliminar',
									className: 'btn btn-primary'
								},
								cancel: {
									label: 'Cancelar',
									className: 'btn-danger'
								}
							},
							callback: function (result) {
								if(result){
									window.location = "<%=URL_BAJA%>/" + rows_selected.join("-") + "/" + pageNmr + "/"
								}
							}
						});
                        
                    }else{

						bootbox.alert({
							message: "Debe seleccionar a menos un registro",
							backdrop: true
						});

                    }
				   
			    });
				
				
				$('#tablaDatos tbody').on('click', 'tr', function() {				
					var data = table.row(this).data();					 					
				} );
				
				$('#tablaDatos tbody').on('click', 'td', function () {					
					var rowIdx = table.cell(this).index().row;				 
					var data = table.row(rowIdx).data();		

					var info = table.page.info();
					var pageNmr = info.page;
					
					if(table.cell(this).index().columnVisible != 2) {
						$('#ID_Item').val(data[0]);
																		
						
						window.open("../" + data[1])
						
						
					}else{
						
						bootbox.confirm({
							message: "Esta seguro de eliminar?",
							backdrop: true,
							buttons: {
								confirm: {
									label: 'Eliminar',
									className: 'btn btn-primary'
								},
								cancel: {
									label: 'Cancelar',
									className: 'btn-danger'
								}
							},
							callback: function (result) {
								if(result){
									$('#ID_DEL_Item').val(data[0]);
									$('#formDEL').submit()
								}
							}
						});
					};
				} );
			} );
			
			//VanillaUpload 0.0.1
			uploadNew.init();
						
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
