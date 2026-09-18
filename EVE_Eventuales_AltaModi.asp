<%
pageGroup = "Envios Eventuales"
pageName = "Envios"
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
		
		<!-- daterange picker -->
        <link href="plugins/datepicker/datepicker3.css" rel="stylesheet" type="text/css" />
 
        <!-- gMaps CSS 0.0.1 -->
        <link href="plugins/gmap/style.css" rel="stylesheet" type="text/css" />
        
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
        <!-- #include file="ASP/EVE_Eventuales_AltaModi.asp" -->
 
        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
        
        <%''Inicia personalizado JS de la página%>
		<script src="plugins/datatables/jquery.dataTables.js" type="text/javascript"></script> 
        <!-- SlimScroll -->
        <script src="plugins/slimScroll/jquery.slimscroll.min.js" type="text/javascript"></script>
        <!-- FastClick -->
        <script src='plugins/fastclick/fastclick.min.js'></script>
        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>

		<!-- date-range-picker -->
		<script src="plugins/datepicker/bootstrap-datepicker.js" type="text/javascript"></script> 
		 
		<!-- iCheck 1.0.1 -->
		<script src="plugins/iCheck/icheck.min.js" type="text/javascript"></script>
		
		<!-- gMaps JS 0.0.1 -->
        <script src="https://maps.googleapis.com/maps/api/js?libraries=geometry,places&key=<%=Application("GmapKey")%>"></script>
        <script src="plugins/gmap/map-admin.js"></script>
		
		 <%''Fin personalizado JS de la página%>
		 
        <script>
		
			function Validar(){
				if (window.confirm('Desea Cancelar el envio?'))
					return true
				else
					return false
			}
			
			//Flat red color scheme for iCheck
			$('input[type="checkbox"].flat-blue, input[type="radio"].flat-blue').iCheck({
				checkboxClass: 'icheckbox_flat-blue',
				radioClass: 'iradio_flat-blue'
			}); 


            $(document).ready(function() {
                LocalizadorGmap.GmapsPointsInterest.Init();
                LocalizadorGmap.SearchInputOption();
            });

            (function ($) {
                //init Autocomplete AJAX 2
                var autocompleteExtend = {

                    data : {},

                    setExtraData : function(){

                        //$('#example-ajax-post3-extra-set-var-1').val(this.data.id);
                        //$('#example-ajax-post3-extra-set-var-2').val(this.data.img);
                        //console.log(this.data);
                        window.location.href = 'http://52.4.15.66/EstiloSaludBackEnd/producto-detalle/'+this.data.id+'/';

                    }

                }
                //
                var options = {

                    adjustWidth: false,//responsive (no ajusta el ancho)

                    //"phrase" es la variable con la que se env&iacute;a el value del input
                    url: function(phrase) {
                        return "http://190.104.245.23/mapril/plugins/easy-autocomplete/data/search.asp";
                    },

                    //Este método define con que nodo del JSON de retorno se completa la lista del autocomplete
                    getValue: function(element) {
                        autocompleteExtend.data = element; //Guarda el JSON que devuelve el servidor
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
                        data.phrase = $("#autocompleteSucursales").val();
                        return data;
                    },

                    list: {
                        maxNumberOfElements: 10, //(opcional) default 6

                        onChooseEvent: function(){
                            autocompleteExtend.setExtraData();
                        }
                    },

                    requestDelay: 400
                };

                $("#autocompleteSucursales").easyAutocomplete(options);
                //end Autocomplete AJAX 2

            })(jQuery);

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
		
        <%''Fin personalizado JS de la página%>

    </body>

</html>
