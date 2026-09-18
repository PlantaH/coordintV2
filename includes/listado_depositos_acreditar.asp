<%set rsPedidos = conn.execute("select * from Pedidos_Depositos p inner join monedas mo on mo.ID = p.MonedaID where ClienteID="&session("ClienteID"))
	
if not rsPedidos.eof then%>
	<!-- Main content -->
		<div class="box-header">
		  <h3 class="box-title">Pedidos realizados</h3>			  
		</div>
		<div class="row">
		  <div class="col-xs-12">
			<div class="box">
			  <div class="box-body">
				<table id="example2" class="table table-bordered table-hover">
				  <thead>
					<tr>
					  <th>Monto</th>
					  <th>Fecha</th>
					  <th>Estado</th>						  						  
					</tr>
				  </thead>
				  <tbody>
					<%while not rsPedidos.eof
						Hecho = "Sin Acreditar"
						if rsPedidos("Realizado") then Hecho = "Acreditado"%>
						<tr>
							<td class="requerimiento-detalle cursor-pointer" ><%=toXHTML(rsPedidos("Moneda"))%>&nbsp;<%=rsPedidos("Monto")%></td>
							<td class="requerimiento-detalle cursor-pointer" ><%=rsPedidos("Fecha")%></td>
							<td class="requerimiento-detalle cursor-pointer" ><%=Hecho%></td>								
						</tr>						
					<%rsPedidos.movenext
					wend%>
				  </tbody>
				</table>
			  </div>
			  <!-- /.box-body --> 
			</div>
			<!-- /.box --> 
			
		  </div>
		  <!-- /.col --> 
		</div>
		<!-- /.row --> 
	
	<!-- /.content -->
<%end if%>