<%
pageGroup = "Envios NewPga"
pageName = "Gestion"
 

if request("t")="1" then
	session("VEN_FIL_NroGuia") = ""
	session("VEN_FIL_Destinatario") = ""
	session("VEN_FIL_Estado") = ""
	session("VEN_FIL_FechaDesde_Val") = ""
	session("VEN_FIL_FechaHasta_Val") = ""
	 
	session("VEN_FIL_FechaDesde") = ""
	session("VEN_FIL_FechaHasta") = ""
	
	session("VE_FIL_Exportar") = false
	
	session("VE_FIL_Abiertos") = true
end if

if request("boton")="ACEPTAR" then
	if request("fil_NroGuia")<>"" then session("VEN_FIL_NroGuia") = noErrorSql(request("fil_NroGuia"))
	if request("fil_Destinatario")<>"" then session("VEN_FIL_Destinatario") = noErrorSql(request("fil_Destinatario"))
	
	if request("fil_FechaDesde")<>"" then 
		session("VEN_FIL_FechaDesde") = replace(noErrorSql(request("fil_FechaDesde")),"-","")
		session("VEN_FIL_FechaDesde_Val") = request("fil_FechaDesde") 
	end if
	if request("fil_FechaHasta")<>"" then 
		session("VEN_FIL_FechaHasta") = replace(noErrorSql(request("fil_FechaHasta")),"-","")
		session("VEN_FIL_FechaHasta_Val") = request("fil_FechaHasta") 
	end if
	  
	session("VE_FIL_Exportar") = false
	
	session("VE_FIL_Abiertos") = false
end if
 

URL_XHR  = "CLI_ClienteGestion_XHR.asp"
URL_ALTA = "clientecarga-modi"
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
        <!-- #include file="ASP/CLI_ClienteGestion.asp" -->
 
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
						 //console.log(data)
						 
						if ( data[2] == 'Clasificacion' )
						{
							$('td', row).css('background-color', '#d090c8');
						} 
						if ( data[2] == 'No Entregado' )
						{
							$('td', row).css('background-color', '#f78585');
						} 
						if ( data[2] == 'Entregado' )
						{
							$('td', row).css('background-color', '#b2eca8');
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
					 
					{ "visible": true , "orderable": false},
					 
					{ "visible": true , "orderable": false},
					 
					{ "visible": true , "orderable": false},			
					{ "visible": true , "orderable": false},
					
					{ "visible": true , "orderable": false},
					 
					{ "visible": true , "orderable": false},
					 
					{ "visible": true , "orderable": false},			
					{ "visible": true , "orderable": false},
					
   				    { "visible": true , "orderable": false}
                    ],
                    //
					
					"columnDefs": [
					{ "width": "5%", "targets": 1 },
					{ "width": "5%", "targets": 2 },
					{ "width": "5%", "targets": 3 },
					{ "width": "5%", "targets": 4 },
					{ "width": "5%", "targets": 5 },
					{ "width": "5%", "targets": 6 },
					{ "width": "5%", "targets": 7 },
					{ "width": "5%", "targets": 8 },
					{ "width": "5%", "targets": 9 },
					{ "width": "5%", "targets": 10 },
					{ "width": "5%", "targets": 11 },
					{ "width": "5%", "targets": 12 },
					{ "width": "5%", "targets": 13 },
					{ "width": "5%", "targets": 14 },
					{ "width": "5%", "targets": 15 },
					{ "width": "5%", "targets": 16 },
					{ "width": "5%", "targets": 17 }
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
					 
					 
				
					 					 
					
					if(table.cell(this).index().columnVisible == 0) {

						window.location = "<%=URL_ALTA%>/" + data[0] + "/" + pageNmr + "/"	
						 
					};
					
					if(table.cell(this).index().columnVisible == 1) {
 
						 
						window.open ('<%=Application("Dominio")%>clientetracking/' + data[0] + '/')
						 
					};
					
					
					/*if(table.cell(this).index().columnVisible == 6) {

						var ar_cs = data[1].split('-')
						 
						window.open ('<%=Application("Dominio")%>tracking-teco/' + ar_cs[0] + '/')
						 
					};
					
					if(table.cell(this).index().columnVisible == 8) {
						<%if  not session("Cliente_Master") then%>
						 window.location = "TEC_RetiraGuia.asp?ID=" + data[0]  
						<%end if%>
						 
						 
					};
					
					if(table.cell(this).index().columnVisible == 9) {

						var ar_cs = data[1].split('-')
						 
						window.open ('<%=Application("Dominio")%>verguia-teco/' + ar_cs[0] + '/')
						 
					};
					if(table.cell(this).index().columnVisible == 10) {

						var ar_cs = data[1].split('-')
						 
						window.open ('<%=Application("Dominio")%>duplicadas-teco/' + ar_cs[0] + '/')
						 
					};*/
				} );
			} );
			
			
			
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
