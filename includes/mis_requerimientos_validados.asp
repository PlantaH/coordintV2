<!-- Right side column. Contains the navbar and content of the page -->

<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1> Mis requerimientos de pago
      <!--<small>advanced tables</small>--> 
    </h1>
    <!-- #include file="Saldo.asp" -->
  </section>
  <%
  if request("ID")<>"" then conn.execute("update pagos set borrado=1 where ID = " & request("ID") & " and ClienteID_Pedido = "&session("ClienteID") & " and  EstadoID = 2" )  
  
  set rsDPT = conn.execute("select p.*,h.Nombre as Nombre_Hotel,h.Banco, e.Estado,mo.Moneda,convert(varchar,fechasubida,112) as fechaS from pagos p inner join Monedas mo on mo.ID = p.MonedaID inner join Hoteles h on h.HotelID = p.HotelID inner join Estados e on e.EstadoID = p.EstadoID where p.EstadoID = 5 and p.borrado=0 and p.ClienteID_Pedido = "&session("ClienteID")&" order by p.FechaSubida desc")

  if not rsDPT.eof then%>
  
      <!-- Main content -->
      <section class="content table-custome1">
        <div class="row">
          <div class="col-xs-12">
            <div class="box">
              <div class="box-body">
                <table id="example2" class="table table-bordered table-hover">
                  <thead>
				    <tr>
                      <th>Hotel/Razón Social</th>
                      <th>Código Reserva</th>
                      <th>Banco</th>
                      <th>Monto</th>
					  <th>Cargo</th>
                      <th>Estado</th>
					  <th>Generado</th>                      
                    </tr>
                  </thead>
                  <tbody>
					<%while not rsDPT.eof
					
						classEstado = ""
						select case rsDPT("EstadoID")
							case 2: classEstado="status-pendiente text-yellow"
							case 3: classEstado="status-pagado text-green"
							case 4: classEstado="status-pagado text-olive"
							case 5: classEstado="status-cancelado text-orange"
							case 6: classEstado="status-cancelado text-red"
						
						end select
						
						%>
						<tr >
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><%=toXHTML(rsDPT("Nombre_Hotel"))%></td>
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><%=rsDPT("CodigoReserva")%></td>
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><%=toXHTML(rsDPT("Banco"))%></td>
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><%=rsDPT("Moneda")%>&nbsp;<%=FormatearNumero(rsDPT("Monto"))%></td>
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><%=rsDPT("Moneda")%>&nbsp;<%=CalcularComision("Requerimiento",rsDPT("Monto"))%></td>						  
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><div class="<%=classEstado%>"><%=rsDPT("estado")%></div></td>
							<td class="requerimiento-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>"><%=ArmarFecha(rsDPT("FechaS"))%>&nbsp;<%=right(rsDPT("FechaSubida"),len(rsDPT("fechasubida"))-10)%></td>							
						</tr>						
					<%rsDPT.movenext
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
      </section>
      <!-- /.content -->
  <%end if%>
</div>
<!-- /.content-wrapper --> 