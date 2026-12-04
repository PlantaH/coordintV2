<%
pageGroup = "Envios"
pageName = "Guias"
if  session("VEN_Modo") = 1 then pageName = "Guias"
if  session("VEN_Modo") = 2 then pageName = "EnviosFinalizados"

URL_XHR      = "VEN_Ventas_Items_XHR.asp"
URL_XHR_LOG  = "VEN_Ventas_Log_XHR.asp"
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
		 
		<!-- #include file="API/post.asp" -->
		 
        <!-- #include file="ASP/VEN_Ventas_AltaModi.asp" -->
 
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
		
		
		<!-- blueimp Gallery script -->
        <script src="https://blueimp.github.io/Gallery/js/jquery.blueimp-gallery.min.js"></script>

        <!-- Validator -->
        <script src="plugins/bootstrapValidator/js/bootstrapValidator.js" type="text/javascript"></script>

		<!-- Box alerts -->
        <script src="plugins/bootbox/bootbox.min.js"></script>
		
		<script src="plugins/pagination/listboxWithButtons.js" type="text/javascript"></script>
		
		<script src="plugins/iCheck/icheck.min.js" type="text/javascript"></script>
        <%''Fin personalizado JS de la página%>

         <!-- page script -->
        <script type="text/javascript">		
			function ValidarItemAlta(){
				if ($("#ProductoID").val() == ""){
					alert("Seleccione el producto")
					return false
				};
				if ( eval($("#Cantidad").val()) > eval($("#Stock").val()) ){
					alert("Cantidad no disponible")
					return false
				};
				return true
			}
			
			 //			
			 var options3 = {
                
                adjustWidth: false,//responsive (no ajusta el ancho)

                //"phrase" es la variable con la que se envía el value del input
                url: function(phrase) {
                    return "plugins/easy-autocomplete/data/search.asp?m=3";
                },

                //Este método define con que nodo del JSON de retorno se completa la lista del autocomplete
                getValue: function(element) {
                    return element.nombre;
                },

                ajaxSettings: {
                    dataType: "json",
                    method: "POST",
                    //variables opcionales
                    data: {
                        varSend: "valor1",
                        varSend2: "valor2"
                    }
                },

                preparePostData: function(data) {
                    data.phrase = $("#Producto").val();
                    return data;
                },
    

                list: {
                    maxNumberOfElements: 10, //(opcional) default 6

                    onChooseEvent: function(){
                    $("#ProductoID").val($("#Producto").getSelectedItemData().id);
					$("#Stock").val($("#Producto").getSelectedItemData().stock);
					
                    }

                },

                requestDelay: 1
            };

            $("#Producto").easyAutocomplete(options3);
            //
			
			function ProductoInic(){
                $("#ProductoID").val("");                 
            };
			
			//Flat red color scheme for iCheck
            $('input[type="checkbox"].flat-blue, input[type="radio"].flat-blue').iCheck({
                checkboxClass: 'icheckbox_flat-blue',
                radioClass: 'iradio_flat-blue'
            });
			
            $(function () {			
                $('#tablaDatos').dataTable({
					
					"bPaginate": false,
					"searching": false,
					 
                    //Opcional, se usa para ocultar columna/s
                    //En caso de usarse se deben pasar la cantidad total de columnas
                    "columns": [
                    { "visible": false},
                    { "visible": true,"orderable": false, "render": function (data, type, JsonResultRow, meta) { 
                            return '<img src="./upload/productos/thumb/'+data+'" onerror="this.src=\'./dist/img/img-error.gif\'" class="datatable-img-list">';  
                        } 
                    },		
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
                    { 
                        "visible": true, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-trash-o table-item-delete" data-original-title="Delete"></i>'; }
                    }
                    ],
                    //
					
					"columnDefs": [
					{ "width": "5%", "targets": 1 }	,
					{ "width": "50%", "targets": 2}	,
					{ "width": "20%", "targets": 3}	,
					{ "width": "20%", "targets": 4}	,
					{ "width": "5%", "targets": 5}	
					],
					
                    "displayLength": 100,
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
					
					if(table.cell(this).index().columnVisible == 9) {
						 
						if (window.confirm("Desea eliminar?")) { 
							$('#ID_DEL_Item').val(data[0]);
							$('#formDEL').submit()
						};
					};
				} );
				 
			} );
						
        </script>

		<script type="text/javascript">		
			
            $(function () {			
                $('#tablaDatosLog').dataTable({
					
					"bPaginate": false,
					"searching": false,
					 
                    //Opcional, se usa para ocultar columna/s
                    //En caso de usarse se deben pasar la cantidad total de columnas
                    "columns": [
                    { "visible": false},
                    { "visible": true, "orderable": false},		
					{ "visible": true, "orderable": false},
					{ "visible": true, "orderable": false},
                    { "visible": true, "orderable": false},
					{ "visible": true, "orderable": false}
                    ],
                    //
					
					"columnDefs": [
					{ "width": "20%", "targets": 1 }	,
					{ "width": "20%", "targets": 2}	,
					{ "width": "10%", "targets": 3 }	,
					{ "width": "10%", "targets": 4 }	,
					{ "width": "40%", "targets": 5 }	
					],
					
                    "displayLength": 100,
                    "lengthMenu": [[10, 20, 25, 50], [10, 20, 25, 50]],
                    "responsive": true,
                    "processing": true,
                    "serverSide": true,
                    "ajax": {
                        url: "ASP/<%=URL_XHR_LOG%>", // json datasource
                        //data: {action: 'getEMP2'},
                        type: 'post'  // method  , by default get
                    },
                    "language": {
                        "url": "<%=Application("SiteLang")%>"
                    }

                });
				 
            });
			 
			
			function Finalizar(estadoID){
				$("#Nuevo_EstadoID").val(estadoID)
				
				if (estadoID == 1){
					 
				}
				
				
				if (estadoID == 4){
					if ($("#motivoSI").val() == ''){
						alert('seleccione el receptor')
						return false
					}
					$("#EntregaRecepcion").val($("#motivoSI").val())
					$("#EntregaComentarios").val($("#comentariosSI").val())
				}
				
				if (estadoID == 5){
					if ($("#motivoNO").val() == ''){
						alert('seleccione el motivo')
						return false
					}
					$("#NoEntregaMotivo").val($("#motivoNO").val())
					$("#NoEntregaComentarios").val($("#comentariosNO").val())
				}
				
				$("#formABM").submit()
				
				return true
			}		

			 
        </script>
    </body>

</html>
