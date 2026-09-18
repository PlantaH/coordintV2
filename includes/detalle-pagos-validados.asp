<!-- Right side column. Contains the navbar and content of the page -->
<div class="content-wrapper">
	<!-- Content Header (Page header) -->
	<section class="content-header">
	  <h1>
		Pagos validados
		<!--<small>advanced tables</small>-->
	  </h1>
	 <!-- include file="SaldoH.asp" -->
	</section>

	<!-- Main content -->
	<%
	sSql = "select dp.*,p.Pais,c.Nombre as Cliente,mo.Moneda,e.Estado,h.Nombre as Hotel,h.Direccion, h.Banco, h.Sucursal,h.RazonSocial,h.TipoCuenta,h.Numcuenta,isnull(cdp.Nombre,'Hotel y Pago') as Cliente_Deposito,dp.Fechafin,dp.FechaCancel,h.ciudad,h.cuit,h.cbu,h.alias,mo2.Moneda as MonedaConversion,dp.MontoConversion  from Pagos dp inner join Paises p on p.PaisID = dp.PaisID inner join Hoteles h on h.HotelID = dp.HotelID inner join Clientes c on c.ClienteID = dp.ClienteID_Pedido left join Clientes cdp on cdp.ClienteID = dp.ClienteID_Deposito inner join Monedas mo on mo.ID = dp.MonedaID inner join Monedas mo2 on mo2.ID = dp.MonedaConversionID inner join Estados e on e.EstadoID = dp.EstadoID where dp.ID="&request("ID")
	set rs=conn.execute(sSql)
	%>
	
	<section class="content">
	  <div class="row">
		<div class="col-xs-12 col-lg-8">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">
			<%if MsjPago<>"" then%>
				<div class="box-header">
				  <h3 class="box-title"><%=MsjPago%></h3>
					<div class="box-footer">
						<button type="button" class="btn btn-primary pull-right" onclick="window.location='./'">continuar</button>
					</div>				  
				</div><!-- /.box-header -->
			<%else
			
				if not rs.eof then
					Direccion = rs("Direccion")
					Banco = rs("Banco")
					Sucursal = rs("Sucursal")
					RazonSocial = rs("RazonSocial")
					TipoCuenta = rs("TipoCuenta")
					NumCuenta = rs("NumCuenta")
					CUIT = rs("CUIT")
					CBU = rs("CBU")
					ALIAS = rs("ALIAS")
					%>
					
					<div class="box-body body-form">
					  <form role="form"  method="post" id="formPago">
						<input type="hidden" name="QueCarga" value="Pago">
						<!-- select -->
						<div class="form-group">
						  <label>Datos bancarios</label>
						  <p><%if Banco<>"" then%>Banco:&nbsp;<%=Banco%><br><%end if%>
							<%if Sucursal<>"" then%>Sucursal:&nbsp;<%=Sucursal%><br><%end if%>
							<%if TipoCuenta<>"" then%>Tipo de cuenta:&nbsp;<%=TipoCuenta%><br><%end if%>
							<%if NumCuenta<>"" then%>Número de cuenta:&nbsp;<%=NumCuenta%><br><%end if%>
							<%if CUIT<>"" then%>CUIT:&nbsp;<%=CUIT%><br><%end if%>
							<%if CBU<>"" then%>CBU:&nbsp;<%=CBU%><br><%end if%>
							<%if ALIAS<>"" then%>Alias:&nbsp;<%=ALIAS%><%end if%>
						  </p>						  
						</div>					
						<!-- select -->
						
						<!-- select -->
						<div class="form-group">
						  <label>Detalle reserva</label>
						  <p>Requeridor: <%=rs("Cliente")%><br>
							Código de reserva:&nbsp;<%=rs("CodigoReserva")%> <br>
							<%if rs("NombrePax")<>"" then%>Nombre del pasajero:&nbsp;<%=rs("NombrePax")%><br><%end if%>
							<%if rs("FechaIN")<>"" and rs("FechaIN")<>"0" then%>Fecha Check IN:&nbsp;<%=ArmarFecha(rs("FechaIN"))%><br><%end if%>
							<%if rs("FechaOUT")<>"" and rs("FechaOUT")<>"0" then%>Fecha Check OUT:&nbsp;<%=ArmarFecha(rs("FechaOUT"))%><br><%end if%>
							
						  </p>						  
						</div>					
						<!-- select -->

						
						<div class="form-group">
						  <label>Monto</label>
						  <p><%=rs("Moneda")%>&nbsp;<%=FormatearNumero(rs("MontoConversion")/TraerCambioDia(session("Cliente_Moneda_LocalID"),"V"))%></p>	
						</div>
							
						<%if session("Cliente_Mostrar_Moneda_Local") then%>
							<%if rs("MonedaConversionID")<>2 then%>
								<div class="form-group">
								  <label>Local</label>
								  <p><%=session("Cliente_Moneda_Local")%>&nbsp;<%=FormatearNumero(rs("MontoConversion"))%></p>	
								</div>
							<%else%>
								<div class="form-group">
								  <label>Local</label>
								  <p><%=session("Cliente_Moneda_Local")%>&nbsp;<%=FormatearNumero(rs("MontoConversion")*TraerCambioDia(session("Cliente_Moneda_LocalID"),"V"))%></p>	
								</div>
							<%end if%>
						<%end if%>
						
						<!-- /.form group -->
					  </form>
					</div><!-- /.box-body -->
				<%end if%>
			<%end if%>
		  </div><!-- /.box -->
		</div><!--/.col (right) -->
        
		<div class="col-xs-12 col-lg-4">
		  <!-- general form elements disabled -->
		  <div class="box box-warning">	
				<%if rs("EstadoID")=>4 then%>

					<div class="box-header">
						<h3 class="box-title">Listado de comprobantes</h3>		
						<div><br></div>
						<%set rsCo=conn.execute("select * from Pagos_Comprobantes where PagoID = "  & rs("ID"))
						if rsCo.eof then%>
							<div class="form-group">						
								<p>No se encuentran comprobantes de pago para este requerimiento</p>
							</div>
						<%else%>
							<div class="form-group">						
								<%set rsCoI=conn.execute("select * from Pagos_Comprobantes where (right(imagen,4) like 'jpeg' or right(imagen,3)  like 'jpg' or right(imagen,3)  like 'gif' or right(imagen,3)  like 'png') and PagoID = "  & rs("ID"))
								
								if not rsCoI.eof then%>							
									<div id="links">
										<%
										while not rsCoI.eof%>
											<a href="upload/Comprobantes/<%=rsCoI("Imagen")%>"><%=rsCoI("Imagen")%></a><br>
										<%rsCoI.movenext
										wend%>
									</div>
								<%end if%>
								<%set rsCoA=conn.execute("select * from Pagos_Comprobantes where (right(imagen,3) like 'pdf' or right(imagen,3)  like 'doc%' or right(imagen,4)  like 'docx' or right(imagen,3) like 'xls' or right(imagen,4) like 'xlsx' or right(imagen,3) like 'ppt' or right(imagen,4) like 'pptx') and PagoID = "  & rs("ID"))
								
								if not rsCoA.eof then%>							
									<div ><a href="upload/Comprobantes/<%=rsCoA("Imagen")%>" target="_blank"><%=rsCoA("Imagen")%></a><br></div>
								<%end if%>
							</div>						
						<%end if%>		
					</div><!-- /.box-header -->
					<!-- The blueimp Gallery widget -->
					<div id="blueimp-gallery" class="blueimp-gallery blueimp-gallery-controls" data-filter=":even">
						<div class="slides"></div>
						<h3 class="title"></h3>
						<a class="prev">‹</a>
						<a class="next">›</a>
						<a class="close">×</a>
						<a class="play-pause"></a>
						<ol class="indicator"></ol>
					</div>
					<!-- /The blueimp Gallery widget -->
				<%end if%>
				
			
		  </div><!-- /.box -->
		</div><!--/.col (right) -->		
	  </div>   <!-- /.row -->
	</section><!-- /.content -->
</div><!-- /.content-wrapper -->