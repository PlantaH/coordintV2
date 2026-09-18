

      <!-- Right side column. Contains the navbar and content of the page -->
      <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <h1>
			Cambio del d&iacute;a
            <!--<small>advanced tables</small>-->
          </h1>
		  <%if session("EsHotel") then%>
			<!-- include file="SaldoH.asp" -->
		  <%else%>
			<!-- #include file="Saldo.asp" -->
		  <%end if%>
        </section>

		<section class="content">
			<div class="row">			
				<div class="col-xs-6 col-lg-6">
				    <!-- general form elements disabled -->
				    <div class="box box-warning">
						<div class="box-header">
						  <h3 class="box-title">Los valores descriptos equivalen a 1 USD</h3>			  
						</div><!-- /.box-header -->
						<div class="row">
							<div class="col-xs-12">
								<div class="box">
									<div class="box-body">
										<table class="table table-bordered">
											<thead>
												<tr>
												  <th>Pais</th>
												  <th>Compra</th>
												  <th>Venta</th>						  						  
												</tr>
											</thead>
											<tbody>
												<%set rsCD = conn.execute("select s.*,mo.Moneda,p.Pais,p.imagen from Seteos_Cambio s inner join monedas mo on mo.ID=s.MonedaID inner join paises p on p.MonedaID=mo.ID where mo.PermitePago=1 order by p.Pais")
												while not rsCD.eof%>
													<tr>
														<td class="requerimiento-detalle " ><img src="<%=Application("pathImagenes") &"/dist/img/banderas/"& rsCD("Imagen")%>" width="20">&nbsp;<%=rsCD("Pais")%>&nbsp;(<%=rsCD("Moneda")%>)</td>
														<td class="requerimiento-detalle " ><%=rsCD("PrecioCompra")%></td>
														<td class="requerimiento-detalle " ><%=rsCD("PrecioVenta")%></td>								
													</tr>						
												<%rsCD.movenext
												wend%>
											</tbody>
										</table>
									</div>
								</div>
							</div>
						</div>
						
				    </div>
				</div>
			</div>
			<!--
			<div class="row">			
				<div class="col-xs-12 col-lg-12">
				    <!-- general form elements disabled ->
				    <div class="box box-warning">
						<div class="box-header">
						  <h3 class="box-title">Los valores descritos equivalen al 1 USD</h3>			  
						</div><!-- /.box-header ->
						<div class="row">
							<div class="col-xs-12">
								<div class="box">
									<div class="box-body">
										<table class="table table-bordered">
											<tbody>
												<tr>
													<td class="requerimiento-detalle">
														<table>
															<tr><td>&nbsp;</td></tr>
															<tr><td>&nbsp;</td></tr>
															<tr><td style="text-align:right;"><small>compra</small></td></tr>
															<tr><td style="text-align:right;"><small>venta</small></td></tr>															
														</table>
													</td>
													<%'set rsCD = conn.execute("select s.*,mo.Moneda,p.Pais,p.imagen from Seteos_Cambio s inner join monedas mo on mo.ID=s.MonedaID inner join paises p on p.PaisID=mo.PaisID  order by p.Pais")
													'while not rsCD.eof%>														
														<td class="requerimiento-detalle">
															<table>
																<tr>
																	<td style="text-align:center;"><img src="<%'=Application("pathImagenes") &"/dist/img/banderas/"& rsCD("Imagen")%>" width="20"></td>																	
																</tr>
																<tr>
																	<td style="text-align:center;"><%'=rsCD("Moneda")%></td>
																</tr>
																<tr>
																	<td style="text-align:center;"><%'=rsCD("PrecioCompra")%></td>
																</tr>
																<tr>
																	<td style="text-align:center;"><%'=rsCD("PrecioVenta")%></td>
																</tr>
															</table>
														</td>
													<%'rsCD.movenext
													'wend%>
												</tr>
											</tbody>
										</table>
									</div>
								</div>
							</div>
						</div>
						
				    </div>
				</div>
			</div>-->
		</section>
		
      </div><!-- /.content-wrapper -->

