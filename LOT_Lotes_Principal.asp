<%
 
session("IMP_ClienteID") = request("loteclienteid")

if session("IMP_ClienteID") = 7 then pageGroup = "Envios"
if session("IMP_ClienteID") = 1008 then pageGroup = "Envios Teco"
if session("IMP_ClienteID") = 1010 then pageGroup = "Envios Recupero"
pageName = "ImportarGuias"
 
session("draw") = 0


URL_XHR  = "LOT_Lotes_XHR.asp"
URL_ALTA = ""
URL_BAJA = "importar-baja"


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
        <!-- #include file="ASP/LOT_Lotes_Principal.asp" -->
 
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
                function miles(n) { return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '.'); }

                var table = $('#tablaDatos').DataTable({
                    "processing": true,
                    "serverSide": true,
                    "displayLength": 50,
                    "lengthMenu": [[10, 25, 50, 100], [10, 25, 50, 100]],
                    "order": [[5, 'desc']],
                    "autoWidth": false,
                    "ajax": { url: "ASP/<%=URL_XHR%>", type: 'post' },
                    "language": { "url": "<%=Application("SiteLang")%>" },
                    "columns": [
                        { "width": "80px", render: function (d) {
                            return '<span class="ci-lote-num">#' + esc(d) + '</span>';
                        } },
                        { render: function (d) { return esc(d); } },
                        { render: function (d) {
                            if (!d) return '<div class="ci-file is-empty"><i class="fa fa-file-o"></i> Sin nombre</div>';
                            return '<div class="ci-file"><i class="fa fa-file-text-o"></i> ' + esc(d) + '</div>';
                        } },
                        { "width": "120px", render: function (d) {
                            return d == '1'
                                ? '<span class="ci-status ci-status--ok">Procesado</span>'
                                : '<span class="ci-status ci-status--pend">Pendiente</span>';
                        } },
                        { "width": "230px", render: function (d) {
                            var p = String(d).split('|'), reg = parseInt(p[0], 10) || 0, fin = parseInt(p[1], 10) || 0;
                            var pct = reg > 0 ? Math.round(fin * 100 / reg) : 0;
                            var cls = pct >= 70 ? '' : (pct >= 30 ? 'is-mid' : 'is-low');
                            return '<div class="ci-prog"><div class="ci-prog__txt"><span><strong>' + miles(fin) + '</strong> de ' + miles(reg) +
                                ' finalizadas</span><span>' + pct + '%</span></div><div class="ci-prog__bar"><span class="' + cls +
                                '" style="width:' + Math.min(pct, 100) + '%"></span></div></div>';
                        } },
                        { "width": "130px", render: function (d) {
                            var p = String(d).split('|');
                            return '<div class="ci-date"><strong>' + esc(p[0]) + '</strong><span>' + (p[1] ? esc(p[1]) + ' hs' : '') + '</span></div>';
                        } },
                        { "width": "50px", "orderable": false, "className": "text-right", render: function () {
                            return '<button type="button" class="ci-icon-btn js-borrar" title="Eliminar lote"><i class="fa fa-trash-o"></i></button>';
                        } }
                    ]
                });

                // Eliminar lote (misma confirmación y misma URL que antes)
                $('#tablaDatos tbody').on('click', '.js-borrar', function (e) {
                    e.stopPropagation();
                    var data = table.row($(this).closest('tr')).data();
                    var pageNmr = table.page.info().page;
                    if (data && window.confirm('\u00BFEliminar el lote #' + data[0] + '?')) {
                        window.location = "<%=URL_BAJA%>/" + data[0] + "/" + pageNmr + "/";
                    }
                });
            });
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
