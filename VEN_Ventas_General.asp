<%

pageGroup = "Envios"
pageName = "Guias"

session("draw") = 0

if request("t")="1" then
	session("VEN_FIL_NroGuia_G") = ""
	session("VEN_FIL_Destinatario_G") = ""
	session("VEN_FIL_Direccion_G")  = ""
	session("VEN_FIL_FechaCarga_G") = ""
	session("VEN_FIL_Codigo_G") = ""
	session("VEN_FIL_Pack_G") = ""
	session("VEN_FIL_Estado_G") = ""
	
	
	session("VE_FIL_Exportar") = false
end if

' Quitar un solo filtro (desde las etiquetas "Filtrando por")
select case "" & request("quitar")
	case "guia"   : session("VEN_FIL_NroGuia_G") = ""
	case "dest"   : session("VEN_FIL_Destinatario_G") = ""
	case "dir"    : session("VEN_FIL_Direccion_G") = ""
	case "estado" : session("VEN_FIL_Estado_G") = ""
	case "fecha"  : session("VEN_FIL_FechaCarga_G") = ""
end select

' Al filtrar, cada campo toma lo que se escribió (vacío = sin filtro)
if request("boton")="ACEPTAR" then
	session("VEN_FIL_NroGuia_G") = noErrorSql(Trim(request("fil_NroGuia_G")))
	session("VEN_FIL_Destinatario_G") = noErrorSql(Trim(request("fil_Destinatario_G")))
	session("VEN_FIL_Direccion_G") = noErrorSql(Trim(request("fil_Direccion_G")))
	' el calendario manda aaaa-mm-dd; la base guarda aaaa/mm/dd
	session("VEN_FIL_FechaCarga_G") = noErrorSql(Replace(Trim(request("fil_FechaCarga_G")), "-", "/"))
	if request("fil_Codigo_G")<>"" then session("VEN_FIL_Codigo_G") = noErrorSql(request("fil_Codigo_G"))
	if request("fil_Pack_G")<>"" then session("VEN_FIL_Pack_G") = noErrorSql(request("fil_Pack_G"))
	session("VEN_FIL_Estado_G") = noErrorSql(Trim(request("fil_Estado_G")))
	session("VE_FIL_Exportar") = true
end if

URL_XHR  = "VEN_General_XHR.asp"
URL_ALTA = "ventas-modi"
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
        <!-- #include file="ASP/VEN_Ventas_General.asp" -->
 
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
                function iniciales(n) {
                    var p = String(n || '').trim().split(/\s+/);
                    return ((p[0] || '').charAt(0) + (p[1] || '').charAt(0)).toUpperCase();
                }
                function claseEstado(e) {
                    e = String(e || '').toLowerCase();
                    if (e.indexOf('no entreg') > -1) return 5;
                    if (e.indexOf('entreg') > -1) return 4;
                    if (e.indexOf('transporte') > -1 || e.indexOf('calle') > -1) return 3;
                    if (e.indexOf('sin asign') > -1) return 1;
                    if (e.indexOf('clasif') > -1) return 2;
                    return 'x';
                }

                var table = $('#tablaDatos').DataTable({
                    "processing": true,
                    "serverSide": true,
                    "autoWidth": false,
                    "displayLength": 50,
                    "lengthMenu": [[10, 25, 50, 100], [10, 25, 50, 100]],
                    "order": [[3, 'desc']],
                    "ajax": { url: "ASP/<%=URL_XHR%>", type: 'post' },
                    "language": { "url": "<%=Application("SiteLang")%>" },
                    "rowCallback": function (row, data) {
                        $(row).toggleClass('ci-rep', data[12] > 1);
                    },
                    "drawCallback": function (s) {
                        var n = s.json ? s.json.recordsFiltered : 0;
                        $('#ci-total-guias').text(String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '.') + (n == 1 ? ' gu\u00EDa' : ' gu\u00EDas'));
                    },
                    "columns": [
                        { "visible": false },
                        { render: function (d, t, r) {
                            return '<span class="ci-guia-link">' + esc(d) + '</span>' + (r[12] > 1 ? '<span class="ci-tag-rep">REPETIDA</span>' : '');
                        } },
                        { "visible": false },
                        { "className": "ci-date-cell", render: function (d) {
                            var p = String(d || '').split(/[\/\-]/);
                            return p.length === 3 && p[0].length === 4 ? p[2] + '/' + p[1] + '/' + p[0] : esc(d);
                        } },
                        { "className": "ci-dir", render: function (d) { return esc(d); } },
                        { "className": "ci-dest", render: function (d) { return esc(d); } },
                        { render: function (d) {
                            if (!d || !String(d).trim()) return '<div class="ci-mens is-empty">Sin asignar</div>';
                            return '<div class="ci-mens"><span class="ci-avatar">' + esc(iniciales(d)) + '</span>' + esc(d) + '</div>';
                        } },
                        { render: function (d) {
                            var p = String(d || '').split('|'), est = p[0], mot = p[1] || '';
                            return '<span class="ci-estado ci-estado--' + claseEstado(est) + '">' + esc(est) + '</span>' +
                                (mot ? '<span class="ci-motivo">' + esc(mot) + '</span>' : '');
                        } },
                        { "visible": false },
                        { "visible": false },
                        { "visible": false, "orderable": <%if session("VEN_Modo") = 4 then%>true<%else%>false<%end if%> },
                        { "orderable": false, "className": "ci-chev", render: function () { return '<i class="fa fa-angle-right"></i>'; } }
                    ]
                });

                // Clic en una fila: abre el detalle de la guía (igual que antes)
                $('#tablaDatos tbody').on('click', 'tr', function () {
                    var data = table.row(this).data();
                    if (!data) return;
                    var pageNmr = table.page.info().page;
                    window.location = "<%=URL_ALTA%>/" + data[0] + "/" + pageNmr + "/";
                });
            });
        </script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
