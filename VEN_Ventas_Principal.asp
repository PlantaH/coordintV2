<%
if request("modo")<>"" then session("VEN_Modo") = request("modo")

pageGroup = "Envios TN"
if  session("VEN_Modo") = 1 then pageName = "EnviosPendientes"
if  session("VEN_Modo") = 2 then pageName = "EnviosScaneados"
if  session("VEN_Modo") = 3 then pageName = "EnviosExportados"
if  session("VEN_Modo") = 4 then pageName = "EnviosCerrados"
session("draw") = 0
 
if request("t")="1" then
	session("VEN_FIL_NroGuia") = ""
	session("VEN_FIL_Sucursal") = ""
	session("VEN_FIL_Destinatario") = ""
	session("VEN_FIL_Estado") = ""
	session("VEN_FIL_FechaCarga") = ""
	session("VEN_FIL_FechaCarga_Val") = ""
	session("VEN_FIL_FechaFinalizado") = ""
	session("VEN_FIL_FechaFinalizado_Val") = ""
	session("VEN_FIL_Cierre") = ""
	
	
	session("VE_FIL_Exportar") = false
end if

if request("boton")="ACEPTAR" then
	if request("fil_NroGuia")<>"" then session("VEN_FIL_NroGuia") = noErrorSql(request("fil_NroGuia"))
	if request("fil_Sucursal")<>"" then session("VEN_FIL_Sucursal") = noErrorSql(request("fil_Sucursal"))
	if request("fil_Destinatario")<>"" then session("VEN_FIL_Destinatario") = noErrorSql(request("fil_Destinatario"))
	if request("fil_Estado")<>"" then session("VEN_FIL_Estado") = noErrorSql(request("fil_Estado"))
	if request("fil_FechaCarga")<>"" then 
		session("VEN_FIL_FechaCarga") = replace(noErrorSql(request("fil_FechaCarga")),"-","")
		session("VEN_FIL_FechaCarga_Val") = request("fil_FechaCarga") 
	end if
	if request("fil_FechaFinalizado")<>"" then 
		session("VEN_FIL_FechaFinalizado") = replace(noErrorSql(request("fil_FechaFinalizado")),"-","")
		session("VEN_FIL_FechaFinalizado_Val") = request("fil_FechaFinalizado") 
	end if
	
	if request("fil_Cierre")<>"" then session("VEN_FIL_Cierre") = noErrorSql(request("fil_Cierre"))
		
	session("VE_FIL_Exportar") = true
end if


URL_XHR  = "VEN_Ventas_XHR.asp"
URL_ALTA = "ventas-modi"
URL_BAJA = "ventas-baja"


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
        <!-- #include file="ASP/VEN_Ventas_Principal.asp" -->
 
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
					{ "visible": false , "orderable": true},
					{ "visible": true , "orderable": true},
				    { "visible": true , "orderable": true},
					{ "visible": true , "orderable": true},
					{ "visible": false , "orderable": true},
					{ "visible": true , "orderable": true},
					{ "visible": true , "orderable": true},
					 
					{ "visible": false , "orderable": true},
					<%if session("VEN_Modo") = 4 then %>
					{ "visible": false , "orderable": true},					
                    <%else%>
					{ "visible": false , "orderable": false},	
					<%end if%>
					 				
                    { 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-print" data-original-title="Imprimir"></i>'; }
                    } ,
					<%if session("Cliente_Master") then%>
					{ 
                        "visible": true, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-clone" data-original-title="Imprimir"></i>'; }
                    } 
					<%else%>
					{ 
                        "visible": false, "orderable": false, "targets": 0,
                        render: function (o) { return '<i class="fa fa-print" data-original-title="Imprimir"></i>'; }
                    } 
					<%end if%>
                    ],
                    //
					
					"columnDefs": [
					{ "width": "10%", "targets": 1 },
					{ "width": "5%", "targets": 2 },
					{ "width": "10%", "targets": 3 },
					{ "width": "20%", "targets": 4 },
					{ "width": "20%", "targets": 5 },
					{ "width": "10%", "targets": 6 },
					{ "width": "10%", "targets": 7 },
					{ "width": "15%", "targets": 8 },
					{ "width": "10%", "targets": 9 },
					{ "width": "10%", "targets": 10 }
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
					 
					 
					if ((table.cell(this).index().columnVisible != 6) && (table.cell(this).index().columnVisible != 8) && (table.cell(this).index().columnVisible != 9)  && (table.cell(this).index().columnVisible != 10)) {
						 window.location = "<%=URL_ALTA%>/" + data[0] + "/" + pageNmr + "/"						 
					}
					if(table.cell(this).index().columnVisible == 6) {

						var ar_cs = data[1].split('-')
						 
						window.open ('<%=Application("Dominio")%>tracking/' + ar_cs[0] + '/')
						 
					};
				 
					if(table.cell(this).index().columnVisible == 8) {
					
						<%if  not session("Cliente_Master") then%>						 					
						if ( data[7].substring(0, 13) == 'Clasificacion' ) window.location = "VEN_RetiraGuia.asp?ID=" + data[0]  
						<%end if%>
						 
						 
					};
					
					if(table.cell(this).index().columnVisible == 9) {

						var ar_cs = data[1].split('-')
						 
						window.open ('<%=Application("Dominio")%>verguia/' + ar_cs[0] + '/')
						 
					};
					if(table.cell(this).index().columnVisible == 10) {

						var ar_cs = data[1].split('-')
						 
						window.open ('<%=Application("Dominio")%>duplicadas/' + ar_cs[0] + '/')
						 
					};
				} );
			} );
			
			
			
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
