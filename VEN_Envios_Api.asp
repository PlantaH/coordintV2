<%

if request("modo")<>""   then session("API_ConProblemas") = request("modo")
if request("tipoEn")<>"" then session("API_TipoEnv") = request("tipoEn")


pageGroup = "Envios TN"
if session("API_ConProblemas") = "0" then
	pageName = "EnviosAPI"
else
	pageName = "EnviosAPI-Problemas"
end if

session("draw") = 0

if request("t")="1" then
	session("VEN_FIL_NroGuia_CP") = ""
	session("VEN_FIL_Destinatario_CP") = ""
	session("VEN_FIL_Direccion_CP")  = ""
	session("VEN_FIL_FechaCarga_CP") = ""
	session("VEN_FIL_Codigo_CP") = ""
	session("VEN_FIL_Pack_CP") = ""
	session("VEN_FIL_Estado_CP") = ""
	
	 
end if

if request("boton")="ACEPTAR" then
	if request("fil_NroGuia_CP")<>"" then session("VEN_FIL_NroGuia_CP") = noErrorSql(request("fil_NroGuia_CP"))
	if request("fil_Destinatario_CP")<>"" then session("VEN_FIL_Destinatario_CP") = noErrorSql(request("fil_Destinatario_CP"))
	if request("fil_Direccion_CP")<>"" then session("VEN_FIL_Direccion_CP") = noErrorSql(request("fil_Direccion_CP")) 
	if request("fil_FechaCarga_CP")<>"" then session("VEN_FIL_FechaCarga_CP") = noErrorSql(request("fil_FechaCarga_CP")) 
	if request("fil_Codigo_CP")<>"" then session("VEN_FIL_Codigo_CP") = noErrorSql(request("fil_Codigo_CP")) 
	
	if request("fil_Pack_CP")<>"" then session("VEN_FIL_Pack_CP") = noErrorSql(request("fil_Pack_CP")) 
	if request("fil_Estado_CP")<>"" then session("VEN_FIL_Estado_CP") = noErrorSql(request("fil_Estado_CP")) 	
	 
	 
end if


URL_XHR  = "VEN_Envios_Api_XHR.asp"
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
        <!-- #include file="ASP/VEN_Envios_Api.asp" -->
 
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
					"rowCallback": function( row, data, index ) {
						 
						if ( data[12] > 1 )
						{
							$('td', row).css('background-color', '#F7E052');
						}
						 
					},
					
					
					 "sPaginationType": "listboxWithButtons",
					 
                    //Opcional, se usa para ocultar columna/s
                    //En caso de usarse se deben pasar la cantidad total de columnas
                    "columns": [
                    { "visible": false},
                    { "visible": true },
					{ "visible": true , "orderable": false},
					{ "visible": true , "orderable": false},
				    { "visible": true , "orderable": false},
					{ "visible": true , "orderable": false},
					
					{ "visible": true , "orderable": false},
					{ "visible": true , "orderable": false},
					{ "visible": true , "orderable": false},
					
					{ 
                        "visible": true, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-exchange table-item-permission" data-original-title="Eliminar"></i>'; }
                    },
					
					 { 
                        "visible": <%if session("API_ConProblemas") = "0" then%>false<%else%>true<%end if%>, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-trash-o table-item-delete" data-original-title="Delete"></i>'; }
                    }				
					 				
                     
                    ],
                    //
					
					"columnDefs": [
					{ "width": "5%", "targets": 1 },
					{ "width": "5%", "targets": 2 },
					{ "width": "10%", "targets": 3 },
					{ "width": "20%", "targets": 4 },
					{ "width": "5%", "targets": 5 },
					{ "width": "5%", "targets": 6 },
					{ "width": "20%", "targets": 7 },
					{ "width": "20%", "targets": 8 },
					{ "width": "5%", "targets": 9 }  					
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
					if ((table.cell(this).index().columnVisible == 0)  ) {						
					 
						window.open('VEN_API_VER.asp?id='+ data[0]  )
					}
					 
					 if ((table.cell(this).index().columnVisible == 8)  ) {						
					 
						window.location = "VEN_Envios_Api_ConProblema.asp?id=" + data[0] 
					}
					if ((table.cell(this).index().columnVisible == 9)  ) {
						if (window.confirm('Eliminar solicitud?')){
							window.location = "VEN_Envios_Api_ConProblema_Send.asp?id=" + data[0]
						}
						 
					}  
				} );
			} );
			
			
			
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
