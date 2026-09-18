<%
pageName = "estadisticas"
pageGroup = "estadisticas"

id_est=request("id_est")
id_est_d=request("id_est_d")  

mostrarPIE = false
mostrarBAR = false
if id_est ="1" then 
	mostrarPIE = true
	
	sSql_Est = "select * from EST_PorCatalago order by cantidad desc"
	
	sTit_Est = "Ventas por Productos por Cat&aacute;logo"
	
	if id_est_d<>"0" then
		sSql_Est = "select * from  EST_PorCatalago_Categoria where catalogoid=" & id_est_d & "order by cantidad desc"
		
		sTit_Est = sTit_Est & " - Categoria"
	end if
end if
if id_est ="2" then 
	mostrarPIE = true
	
	sSql_Est = "select * from EST_PorFormaPago order by cantidad desc"
	
	sTit_Est = "Ventas por Medio de Pago"
end if
if id_est ="3" then 
	mostrarPIE = true
	
	sSql_Est = "select * from EST_PorFormaEnvio order by cantidad desc"
	
	sTit_Est = "Ventas por Forma de Envio"
end if
if id_est ="4" then 
	mostrarPIE = true
	
	sSql_Est = "select * from EST_PorSucursalRetiro order by cantidad desc"
	
	sTit_Est = "Ventas por Sucursal Retiro"
end if

if id_est ="5" then 
	mostrarBAR = true
	
	sSql_Est = "select left(fechaorden,6) as fecha,sum(total) as total from ventas_lista where estadoID=3 group by left(fechaorden,6)"
	sSql_EstL= "exec EST_PorVentasDiarias_sp"
	
	sTit_Est = "Ventas por Ventas Mensuales"
end if

if id_est ="6" then 
	mostrarPIE = true
	
	sSql_Est = "select * from EST_PorProductosHabilitados order by cantidad desc"
	
	sTit_Est = "Control Productos Habilitados"
end if

if id_est ="7" then 
	mostrarPIE = true
	
	sSql_Est = "select * from EST_PorProductosGeneral order by cantidad desc"
	
	sTit_Est = "Control Productos General"
end if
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

        <!-- home -->
        <!-- #include file="estadisticas/estadisticas.asp" -->

        <!-- footer -->
        <!-- #include file="includes/footer.asp" -->
        
		<!-- scripts -->
        <!-- #include file="includes/scripts.asp" -->
        
        <%''Inicia personalizado JS de la página%>
		<script src="plugins/datatables/jquery.dataTables.js" type="text/javascript"></script>
        <script src="plugins/datatables/dataTables.bootstrap.js" type="text/javascript"></script>
        <!-- SlimScroll -->
        <script src="plugins/slimScroll/jquery.slimscroll.min.js" type="text/javascript"></script>
		
		<!-- ChartJS -->
		<script src="plugins/bower_components/chart.js/Chart.js" type="text/javascript"></script>

        <!-- FastClick -->
        <script src='plugins/fastclick/fastclick.min.js'></script>
        <!-- AdminLTE App -->
        <script src="dist/js/app.min.js" type="text/javascript"></script>
		
		<!-- FLOT CHARTS -->
		<script src="plugins/flot/jquery.flot.js"></script>
		<!-- FLOT RESIZE PLUGIN - allows the chart to redraw when the window is resized -->
		<script src="plugins/flot/jquery.flot.resize.js"></script>
		<!-- FLOT PIE PLUGIN - also used to draw donut charts -->
		<script src="plugins/flot/jquery.flot.pie.js"></script>
		<!-- FLOT CATEGORIES PLUGIN - Used to draw bar charts -->
		<script src="plugins/flot/jquery.flot.categories.js"></script>
		<!-- Page script -->

        <%
		
		set rsGr1 = conn.execute(sSql_Est)
		
		if mostrarPIE then%> 
		<script>
		  $(function () {
			var pieChartCanvas = $('#pieChart').get(0).getContext('2d')
			var pieChart       = new Chart(pieChartCanvas)
			var PieData        = [
				<%
				p=0
				while not rsGr1.eof
					
					color = arrayColores(p)
					p = p + 1
					 
					
					%>
					  {
						value    : <%=rsGr1("cantidad")%>,
						color    : '<%=color%>',
						highlight: '<%=color%>',
						label    : '<%=rsGr1("nombre")%>'
					  }
				
					<%rsGr1.movenext
					if not rsGr1.eof then%>
					,
					<%end if
				wend%>
			  
			   
			]
			var pieOptions     = {
			  //Boolean - Whether we should show a stroke on each segment
			  segmentShowStroke    : true,
			  //String - The colour of each segment stroke
			  segmentStrokeColor   : '#fff',
			  //Number - The width of each segment stroke
			  segmentStrokeWidth   : 2,
			  //Number - The percentage of the chart that we cut out of the middle
			  percentageInnerCutout: 0, // This is 0 for Pie charts
			  //Number - Amount of animation steps
			  animationSteps       : 100,
			  //String - Animation easing effect
			  animationEasing      : 'easeOutSine',
			  //Boolean - Whether we animate the rotation of the Doughnut
			  animateRotate        : true,
			  //Boolean - Whether we animate scaling the Doughnut from the centre
			  animateScale         : false,
			  //Boolean - whether to make the chart responsive to window resizing
			  responsive           : true,
			  // Boolean - whether to maintain the starting aspect ratio or not when responsive, if set to false, will take up entire container
			  maintainAspectRatio  : true,
			  //String - A legend template
			  legendTemplate       : '' 
			}
			//Create pie or douhnut chart
			// You can switch between pie and douhnut using the method below.
			pieChart.Doughnut(PieData, pieOptions)

			 
		  })
		</script>
		<%end if%>
	  
		<%if mostrarBAR then
		
			set rsGr_Dia = conn.execute(sSql_EstL)
		
			listaBarras = ""
			while not rsGr1.eof
				 
				listaBarras = listaBarras & "['" & right(rsGr1("fecha"),2) & "/" & mid(rsGr1("fecha"),3,2) & ": $" & rsGr1("total") & "', " & rsGr1("total") & "]"
				
				rsGr1.movenext
				if not rsGr1.eof then
					listaBarras = listaBarras & ","
				end if
			wend%>
		
		<script>
		  $(function () {
			
			
			 /*
			 * LINE CHART
			 * ----------
			 */
			//LINE randomly generated data

			var sin = [], cos = [], vfecha = []
			 
			<%i=0
			while not rsGr_Dia.eof%>
				 sin.push([<%=i%>, <%=rsGr_Dia("total")%>])
				 cos.push([<%=i%>, <%=rsGr_Dia("total")%>])
				 vfecha.push('<%=ArmarFEcha(rsGr_Dia("fecha"))%>')
				<%i = i + 1
				rsGr_Dia.movenext
			wend%>
			
			var line_data1 = {
			  data : sin,
			  color: '#3c8dbc' 
			}
			var line_data2 = {
			  data : cos,
			  color: '#3c8dbc' 
			}
			$.plot('#line-chart', [line_data1, line_data2], {
			  grid  : {
				hoverable  : true,
				borderColor: '#f3f3f3',
				borderWidth: 1,
				tickColor  : '#f3f3f3'
			  },
			  series: {
				shadowSize: 0,
				lines     : {
				  show: true
				},
				points    : {
				  show: true
				}
			  },
			  lines : {
				fill : false,
				color: ['#3c8dbc', '#f56954']
			  },
			  yaxis : {
				show: true
			  },
			  xaxis : {
				show: false		
			  }
			})
			//Initialize tooltip on hover
			$('<div class="tooltip-inner" id="line-chart-tooltip"></div>').css({
			  position: 'absolute',
			  display : 'none',
			  opacity : 0.8
			}).appendTo('body')
			$('#line-chart').bind('plothover', function (event, pos, item) {

			  if (item) {
				var x = item.datapoint[0].toFixed(2),
					y = item.datapoint[1].toFixed(2)

				$('#line-chart-tooltip').html(vfecha[item.dataIndex] + ' = $' + y)
				  .css({ top: item.pageY + 5, left: item.pageX - 50 })
				  .fadeIn(200)
			  } else {
				$('#line-chart-tooltip').hide()
			  }

			})
			/* END LINE CHART */
	
			/*
			 * BAR CHART
			 * ---------
			 */

			var bar_data = {
			  data : [<%=listaBarras%>],
			  color: '#3c8dbc'
			}
			$.plot('#bar-chart', [bar_data], {
			  grid  : {
				borderWidth: 1,
				borderColor: '#f3f3f3',
				tickColor  : '#f3f3f3'
			  },
			  series: {
				bars: {
				  show    : true,
				  barWidth: 0.5,
				  align   : 'center'
				}
			  },
			  xaxis : {
				mode      : 'categories',
				tickLength: 0
			  }
			})
			/* END BAR CHART */

			

		  })

		  /*
		   * Custom Label formatter
		   * ----------------------
		   */
		  function labelFormatter(label, series) {
			return '<div style="font-size:13px; text-align:center; padding:2px; color: #fff; font-weight: 600;">'
			  + label
			  + '<br>'
			  + Math.round(series.percent) + '%</div>'
		  }
		</script>
		<%end if%>
        <%''Fin personalizado JS de la página%>

    </body>

</html>
