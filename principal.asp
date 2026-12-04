<%
pageName = "principal"
pageGroup = "principal"

solapa_activa="NARANJA"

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

		<!-- Ionicons -->
		<link href="plugins/Ionicons/css/ionicons.min.css"  rel="stylesheet" >

		<%''Files (CSS y js IE<9) que personalizan el sitema%>
        <!-- #include file="includes/head_template_custome.asp" -->

    </head>

    <body class="hold-transition sidebar-mini">

        <!-- header -->
        <!-- #include file="includes/header.asp" -->

        <!-- sidebar -->
        <!-- #include file="includes/sidebar.asp" -->

        <!-- tablero -->
		<!-- #include file="includes/principalNuevo.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->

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
		<!-- Chart.js 4 -->
		<script src="plugins/chartjs/chart.umd.min.js"></script>

        <script>
		$(function () {

			/* ---- Gráfico de distribución por estado ---- */
			var cv = document.getElementById('ci-chart-estados');
			if (cv && window.Chart) {
				var labels = cv.getAttribute('data-labels').split('|');
				var values = cv.getAttribute('data-values').split(',').map(Number);
				var total  = values.reduce(function (a, b) { return a + b; }, 0);
				var colors = ['#dc2626', '#0ea5e9', '#94a3b8', '#f2a516', '#059669', '#e11d48'];

				if (total > 0) {
					Chart.defaults.font.family = "'Inter', -apple-system, 'Segoe UI', Roboto, Arial, sans-serif";
					Chart.defaults.color = '#64748b';

					new Chart(cv, {
						type: 'doughnut',
						data: {
							labels: labels,
							datasets: [{
								data: values,
								backgroundColor: colors,
								borderColor: '#ffffff',
								borderWidth: 3,
								hoverOffset: 6
							}]
						},
						options: {
							responsive: true,
							maintainAspectRatio: false,
							cutout: '68%',
							plugins: {
								legend: {
									position: 'right',
									labels: {
										usePointStyle: true,
										pointStyle: 'circle',
										boxWidth: 8,
										boxHeight: 8,
										padding: 14,
										generateLabels: function (chart) {
											var ds = chart.data.datasets[0];
											return chart.data.labels.map(function (l, i) {
												var v = ds.data[i];
												return {
													text: l + '  ' + v.toLocaleString('es-AR') + ' (' + (v * 100 / total).toFixed(1).replace('.', ',') + '%)',
													fillStyle: ds.backgroundColor[i],
													strokeStyle: ds.backgroundColor[i],
													pointStyle: 'circle',
													hidden: !chart.getDataVisibility(i),
													index: i
												};
											});
										}
									},
									onClick: function (e, item, legend) {
										legend.chart.toggleDataVisibility(item.index);
										legend.chart.update();
									}
								},
								tooltip: {
									callbacks: {
										label: function (ctx) {
											return ' ' + ctx.label + ': ' + ctx.parsed.toLocaleString('es-AR');
										}
									}
								}
							}
						},
						plugins: [{
							id: 'ciCenter',
							afterDraw: function (chart) {
								var a = chart.chartArea, c = chart.ctx;
								if (!a) return;
								var x = (a.left + a.right) / 2, y = (a.top + a.bottom) / 2;
								c.save();
								c.textAlign = 'center';
								c.fillStyle = '#0f172a';
								c.font = "700 26px 'Inter', 'Segoe UI', Arial, sans-serif";
								c.fillText(total.toLocaleString('es-AR'), x, y + 4);
								c.fillStyle = '#64748b';
								c.font = "500 12px 'Inter', 'Segoe UI', Arial, sans-serif";
								c.fillText('abiertos', x, y + 22);
								c.restore();
							}
						}]
					});
				}

				// leyenda abajo en pantallas chicas
				if (window.matchMedia && window.matchMedia('(max-width: 767px)').matches) {
					var ch = Chart.getChart ? Chart.getChart(cv) : null;
					if (ch) { ch.options.plugins.legend.position = 'bottom'; ch.update(); }
				}
			}

			/* ---- Tabla de guías sin asignar ---- */
			if ($('#ci-tbl-sinasignar').length && $.fn.dataTable) {
				$('#ci-tbl-sinasignar').dataTable({
					"oLanguage": { "sUrl": "<%=Application("SiteLang")%>" },
					"iDisplayLength": 10,
					"aaSorting": [],
					"bAutoWidth": false
				});
			}
		});
		</script>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
