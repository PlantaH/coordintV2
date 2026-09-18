<%
pageName = "deposito_terceros"
serverCurrentDate = "30/10/2018"
%>
<!DOCTYPE html>
<html lang="es" data-server-date="<%=serverCurrentDate%>">

    <head>
        
		<%''Común al sitema%>
        <!-- #include file="includes/head.asp" -->

        <%''Inicia personalizado CSS de la página%>
        <!-- DATA TABLES -->
        <link href="plugins/datatables/dataTables.bootstrap.css" rel="stylesheet" type="text/css" />
		<link rel="stylesheet" href="plugins/bootstrapValidator/css/bootstrapValidator.css"/>
		<link href="plugins/autocomplete/bootstrap-typeahead/bootstrap-typeahead.css" rel="stylesheet" type="text/css" />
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
        <!-- #include file="includes/requerimiento_pago.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
        </div><!-- ./wrapper -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
        
        <!-- InputMask -->
        <script src="plugins/input-mask/jquery.inputmask.js" type="text/javascript"></script>
        <script src="plugins/input-mask/jquery.inputmask.date.extensions.js" type="text/javascript"></script>
        <script src="plugins/input-mask/jquery.inputmask.extensions.js" type="text/javascript"></script>
		<!-- Validator -->
        <script src="plugins/bootstrapValidator/js/bootstrapValidator.js" type="text/javascript"></script>
        <!-- Autocomplete -->
		<script src="plugins/autocomplete/bootstrap-typeahead/bootstrap-typeahead.js" type="text/javascript"></script>
        <%''Fin personalizado JS de la página%>

        <script src="plugins/main.js"></script>

        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>

        <!-- Page script -->
        <script type="text/javascript">
            $(function () {
                //Datemask dd/mm/yyyy
                //$("#datemask").inputmask("dd/mm/yyyy", {"placeholder": "dd/mm/yyyy"});
                //Datemask2 mm/dd/yyyy
                //$("#datemask2").inputmask("mm/dd/yyyy", {"placeholder": "mm/dd/yyyy"});
                //Money Euro
                //$("[data-mask]").inputmask();
                
                //All
                //$("[data-mask]").inputmask("dd/mm/yyyy", {"placeholder": "dd/mm/aaaa"});

                //Custome
                $("#FechaIN").inputmask("dd/mm/yyyy", {
                    "placeholder": "dd/mm/aaaa", 
                    "yearrange": {
                        minyear: 1600, 
                        maxyear: 2099
                    },
                    oncomplete: function(e){
                        rssValidateInputmask.init($(this));
                    }
                });

                $("#FechaOUT").inputmask("dd/mm/yyyy", {
                    "placeholder": "dd/mm/aaaa", 
                    "yearrange": {
                        minyear: 1600, 
                        maxyear: 2099
                    },
                    oncomplete: function(e){
                        rssValidateInputmask.init($(this));
                    }
                });
                
                //
                var rssValidateInputmask = {

                    init : function(thisInput){
                        
                        rssValidateInputmask.validateMinorTo(thisInput);
                        rssValidateInputmask.validateMajorTo(thisInput);

                    },
                    validateMinorTo : function(thisInput){

                        if(thisInput.attr('data-rss-validatemask-minorto')){

                            if(thisInput.attr('data-rss-validatemask-minorto').indexOf('/') === -1){

                                var thisDate1 = thisInput.val();
                                    thisDate2 = $('#' + thisInput.attr('data-rss-validatemask-minorto')).val();

                                if(thisDate2 != undefined && thisDate2 != ''){
                                    var thisMinor = rssDateValidate.dateComparateMinor({
                                        'date1': thisDate1, 
                                        'date2': thisDate2
                                    });
                                    if(!thisMinor){
                                        thisInput.val('');
                                        thisInput.trigger('input');
                                        thisInput.parents('.has-error').find('.help-block').text(thisInput.attr('data-rss-validatemask-message'));
                                        return false;
                                    }
                                }
                            }
                            
                        }

                    },
                    validateMajorTo : function(thisInput){

                        if(thisInput.attr('data-rss-validatemask-majorto')){

                            if(thisInput.attr('data-rss-validatemask-majorto').indexOf('/') === -1){

                                var thisDate1 = thisInput.val();
                                    thisDate2 = $('#' + thisInput.attr('data-rss-validatemask-majorto')).val();

                                if(thisDate2 != undefined && thisDate2 != ''){
                                    var thisMinor = rssDateValidate.dateComparateMajor({
                                        'date1': thisDate1, 
                                        'date2': thisDate2
                                    });
                                    if(!thisMinor){
                                        thisInput.val('');
                                        thisInput.trigger('input');
                                        thisInput.parents('.has-error').find('.help-block').text(thisInput.attr('data-rss-validatemask-message'));
                                        return false;
                                    }
                                }
                            }
                            
                        }

                    }
                    
                }
                //
                
                //Procesa y valida fechas
                var rssDateValidate = {
                    init : function(){

                    },
                    //Devuelve la fecha actual (del dispositivo);
                    currentDate : function(){

                        var f = new Date();
                        return f.getDate() + "/" + (f.getMonth() +1) + "/" + f.getFullYear(); //dd-mm-yyyy

                    },
                    //Devuelve la fecha del servidor
                    currentServerDate : function(){

                        if($('html').attr('data-server-date')){
                            return $('html').attr('data-server-date');
                        }else{
                            return rssDateValidate.currentDate(); //dd-mm-yyyy
                        }

                    },
                    //Formatea la fecha de dd-mm-yyyy a yyyy-mm-dd
                    dateResetFormar : function(d){

                        if(d !== undefined){
                            var parts = d.split('/');
                            return parts[2] + '-' + parts[1] + '-' + parts[0]; //yyyy-mm-dd
                        }

                    },
                    //Devuelve "major" si la primera fecha es MAYOR que la segunda, delocontrario devuelve "minor"
                    dateComparate : function(obj){

                        var d1 = rssDateValidate.dateResetFormar(obj.date1),
                            d2 = rssDateValidate.dateResetFormar(obj.date2);

                        if (Date.parse(d1) > Date.parse(d2)){
                            return 'major';
                        }else{
                            return 'minor';
                        }

                    },
                    //Devuelve "true" si la primera fecha es MAYOR que la segunda, delocontrario devuelve "false"
                    dateComparateMajor : function(obj){

                        var d1 = rssDateValidate.dateResetFormar(obj.date1),
                            d2 = rssDateValidate.dateResetFormar(obj.date2);

                        if (Date.parse(d1) > Date.parse(d2)){
                            return true;
                        }else{
                            return false;
                        }

                    },
                    //Devuelve "true" si la primera fecha es MENOR que la segunda, delocontrario devuelve "false"
                    dateComparateMinor : function(obj){

                        var d1 = rssDateValidate.dateResetFormar(obj.date1),
                            d2 = rssDateValidate.dateResetFormar(obj.date2);

                        if (Date.parse(d1) < Date.parse(d2)){
                            return true;
                        }else{
                            return false;
                        }
                    }

                };
                //
                
                //
				$('#PaisID').on('change',function(){
					
					var currentVal = $(this).val();
                    //Default (Reset set value and focus)
                    $('#HotelName').focus();
                    $('#HotelName').parents('div.form-group').removeClass('disable-form-group');
                    if($('#HotelName').val() != ''){
                        $('#HotelName').val('').trigger('input');
                        $('#HotelID').val('');
                    }
                    setTimeout(function(){
                        $('#HotelName').parents('div.form-group').children('small.help-block').text('Ingrese el nombre del hotel');
						
						var data = {
							PaisID: currentVal
						}	
						
						$.ajax({
	
							data:  data,
							url:   'traer_monedas_paises_ajax.asp',
							type:  'post',
							dataType : 'html',
							
							success:  function(response) {
					
									$('#MonedaID').html(response);
					
							}
					
						});	
					
						
                    }, 10);
					
					
                    //
					
                });
                //

                //Return current value (this)
                function listenValue(){
                    return $('#PaisID').val();
                }
                //

                /*Hoteles*/
                /*JSON dinámico*/
                //"$('#HotelName')" es el ID del input text, también puede referenciar un nodo o una clase
                $('#HotelName').typeahead({
                    //Personaliza el mensaje de "No hay resultados!"
                    resultNotFound: 'No hay hoteles con ese nombre!',
                    //callback (opcional)
                    onSelect: function(item) {
                        //"item" contiene el objeto devuelto por typeahead
                        //estructura "{value: "2", text: "Montreal"}"
                        $('#HotelID').val(item.value);
                    },
                    ajax: { 
                        //Url del ASP o PHP que devuelve el JSON
                        url: 'autocomplete/hoteles-data-id.asp',
                        
                        //"displayField"
                        //Se debe definir OBLIGATORIAMENTE si el JSON es un conjunto de objetos: [{"id":"AR","name":"Andorra"},{"id":"AR","name":"United Arab Emirates"}] 
                        displayField: "nombre",
                        
                        //"valueField"
                        //Se debe definir OBLIGATORIAMENTE si el JSON es un conjunto de objetos: [{"id":"AR","name":"Andorra"},{"id":"AR","name":"United Arab Emirates"}]
                        valueField: 'id',
                        
                        //cantidad de caracteres minimos para lanzar la consulta
                        triggerLength: 2,

                        preDispatch: function (query) {
                            //console.log(1);
                            //showLoadingMask(true);
                            var valueSend = listenValue();
                            return {
                                search : 'null',
                                pId : valueSend
                            }
                        },
                        preProcess: function (data) {
                            //console.log(data.success);
                            //showLoadingMask(false);
                            console.log(1);
                            if(data.success === false) {
                                // Hide the list, there was some error
                                console.log(2);
                                return false;
                            }
                            // We good!
                            //console.log(data);
                            return data;
                        }

                    }
                });
                
                //Check error on Blur
                var errorDelay  = false,
                    errorDelay2 = false;

                $('#HotelName').on('blur', function(){

                    if(errorDelay) clearTimeout(errorDelay);
                    if(errorDelay2) clearTimeout(errorDelay2);

                    var isHasError =  $('#HotelName').parents('.has-error').length;
                    errorDelay = setTimeout(function(){
                        if(($('#HotelName').hasClass('typeahead-no-set') || $('#HotelName').hasClass('typeahead-no-selected')) && isHasError == 0){
                            $('#HotelName').val('').trigger('input');
                            $('#HotelName').removeClass('typeahead-no-selected');
                            errorDelay2 = setTimeout(function(){
                                $('#HotelName').parents('div.form-group').children('small.help-block').text('El nombre del HOTEL no es válido, vuelva a ingresarlo');
                                $('#HotelName').removeClass('typeahead-no-selected');
                                //console.log('time in');                         
                            }, 20);
                            //console.log('if');
                        }
                        //console.log('time out');
                    }, 300);
                    
                });
                $('#HotelName').on('focus', function(){

                    $('#HotelName').removeClass('typeahead-no-selected');
                    if(errorDelay) clearTimeout(errorDelay);
                    if(errorDelay2) clearTimeout(errorDelay2);
                    
                });
				//

                //compara fecha 1 respecto de fecha 2 y devuelve "major" o "mainor"
                //console.log(rssDateValidate.dateComparate({'date1':'28/05/2018', 'date2':'20/05/2018'}));
                //console.log(rssDateValidate.currentDate());
                //console.log(rssDateValidate.currentServerDate());
                
                var statusForm = true;
                $('#formPago').bootstrapValidator().on('submit', function(e, data) {

                    var isEmpty3 = $('#FechaIN').val() == '',
                        isEmpty4 = $('#FechaOUT').val() == '';

                    // Revalidate the field when user start typing in the password field
                    if (statusForm == true) {

                        $('#formPago').bootstrapValidator('validateField', 'FechaIN', !isEmpty3)
									  .bootstrapValidator('validateField', 'FechaOUT', !isEmpty4);                                        
                    }else{
                        $('#formPago').bootstrapValidator('enableFieldValidators', 'FechaIN', false)
                                      .bootstrapValidator('enableFieldValidators', 'FechaOUT', false);
                    }

                    statusForm = false;

                }).on('status.field.bv', function(e, data) {//Deja siempre habilitado el botón de submit
                    if (data.bv.getSubmitButton()) {
                        data.bv.disableSubmitButtons(false);
                    }
                });

                $('#formHotel').bootstrapValidator();	

            });
			$(document).ready(function() {				
				saldoAjax.saldo();
                //console.log(window.location.href);		
			});

		</script>
			
    </body>

</html>
