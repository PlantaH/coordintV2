<%
pageName = "mis_pagos"
session("CancelarF5_Requerimiento") = false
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

    <body class="skin-blue">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->
        
        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- home -->
        <!-- #include file="includes/mis_requerimientos.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
        </div><!-- ./wrapper -->
        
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

        <!-- page script -->
        <script type="text/javascript">
            $(document).ready(function() {
				
				saldoAjax.saldo();
			
			});
			$(function () {
                //$("#example1").dataTable();
                $('#example2').dataTable({
                    "bPaginate": true,
                    "bLengthChange": false,
                    "bFilter": false,
                    "bSort": true,
                    "bInfo": true,
                    "bAutoWidth": false,
                    "language": {
                        "url": "plugins/datatables/dataTables.spanish.lang.json"
                    }

                });
            });
			
			$('.js-borrar-req').on('click',function(){
				var r = confirm("Esta seguro que desea eliminar?");
				if (r!==true){
					return false;
				}
				var DepositoID = $(this).attr('data-deposito-id');
				location.href = 'mis-requerimientos/' + DepositoID+'/'; 
			});
			
			$('.requerimiento-detalle').on('click',function(){
				var DepositoID = $(this).attr('data-deposito-id');
				location.href = 'detalle-mis-requerimientos/' + DepositoID+'/'; 
			});
			
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
