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
		
		
		
        <!-- page script -->
        <script type="text/javascript">
            $(function () {

                function esc(t) {
                    return String(t == null ? '' : t).replace(/[&<>"']/g, function (c) {
                        return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
                    });
                }
                var hoy = new Date(), ayer = new Date(Date.now() - 864e5);
                function ddmmyyyy(d) { return ('0' + d.getDate()).slice(-2) + '/' + ('0' + (d.getMonth() + 1)).slice(-2) + '/' + d.getFullYear(); }
                var txtHoy = ddmmyyyy(hoy), txtAyer = ddmmyyyy(ayer);

                var table = $('#tablaDatos').DataTable({
                    "processing": true,
                    "serverSide": true,
                    "autoWidth": false,
                    "ordering": false,
                    "displayLength": 50,
                    "lengthMenu": [[10, 25, 50, 100], [10, 25, 50, 100]],
                    "ajax": { url: "ASP/<%=URL_XHR%>", type: 'post' },
                    "language": { "url": "<%=Application("SiteLang")%>" },
                    "rowCallback": function (row, data) {
                        $(row).toggleClass('is-hoy', data[3] === txtHoy);
                    },
                    "columns": [
                        { "visible": false },
                        { "visible": false },
                        { render: function (d) {
                            var s = String(d || ''), p = s.indexOf(' - ');
                            var leg = p > -1 ? s.slice(0, p) : '', nom = p > -1 ? s.slice(p + 3) : s;
                            var w = nom.trim().split(/\s+/), ini = ((w[0] || '').charAt(0) + (w[1] || '').charAt(0)).toUpperCase();
                            return '<div class="ci-hr-user"><span class="ci-avatar">' + esc(ini) + '</span><div><strong>' + esc(nom) + '</strong>' +
                                (leg ? '<span>Legajo ' + esc(leg) + '</span>' : '') + '</div></div>';
                        } },
                        { render: function (d) {
                            var tag = d === txtHoy ? '<span class="ci-hr-tag ci-hr-tag--hoy">Hoy</span>' : (d === txtAyer ? '<span class="ci-hr-tag">Ayer</span>' : '');
                            return '<span class="ci-date-cell">' + esc(d) + '</span>' + tag;
                        } },
                        { render: function (d) {
                            var n = parseInt(d, 10) || 0;
                            return '<span class="ci-hr-cant"><strong>' + n + '</strong> ' + (n === 1 ? 'gu&iacute;a' : 'gu&iacute;as') + '</span>';
                        } },
                        { "className": "text-right", render: function () {
                            return '<div class="ci-hr-actions">' +
                                '<button type="button" class="ci-act ci-act--ver js-ver"><i class="fa fa-eye"></i> Ver gu&iacute;as</button>' +
                                '<button type="button" class="ci-act ci-act--tras js-traspasar"><i class="fa fa-share"></i> Traspasar</button>' +
                                '</div>';
                        } },
                        { "visible": false },
                        { "visible": false },
                        { "visible": false },
                        { "visible": false },
                        { "visible": false }
                    ]
                });

                function datos(el) { return table.row($(el).closest('tr')).data(); }

                // Ver guías: hoja de ruta del mensajero (misma página que antes)
                $('#tablaDatos tbody').on('click', '.js-ver', function () {
                    var d = datos(this);
                    if (d) window.open("imprimirhoja/" + d[0] + "/" + d[1] + "/SB/");
                });
                // Traspasar la hoja a otro mensajero (misma página que antes)
                $('#tablaDatos tbody').on('click', '.js-traspasar', function () {
                    var d = datos(this);
                    if (d) window.open("traspasarhoja/" + d[0] + "/" + d[1] + "/");
                });
            });
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
