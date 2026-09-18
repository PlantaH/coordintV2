<!-- Right side column. Contains the navbar and content of the page -->

<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1> Mis pagos Validados
      <!--<small>advanced tables</small>--> 
    </h1>
    <!-- #include file="Saldo.asp" -->
  </section>
  <%
  'set rsDPT = conn.execute("select p.*,h.Nombre as Nombre_Hotel,h.Banco, e.Estado,mo.Moneda from pagos p inner join Monedas mo on mo.ID = p.MonedaID inner join Hoteles h on h.HotelID = p.HotelID inner join Estados e on e.EstadoID = p.EstadoID where p.Habilitado=1 and p.borrado=0 and (p.ClienteID_Deposito = "&session("ClienteID")&") order by p.FechaSubida desc ")
  sSql ="select p.*,h.Nombre as Nombre_Hotel,h.Banco, e.Estado,mo.Moneda,convert(varchar,fechasubida,112) as fechaS from pagos p "
  sSql = sSql & "inner join Monedas mo on mo.ID = p.MonedaID "
  sSql = sSql & "inner join Hoteles h on h.HotelID = p.HotelID "
  sSql = sSql & "inner join Estados e on e.EstadoID = p.EstadoID "
  sSql = sSql & "where p.EstadoID = 5 and p.Habilitado=1 and p.borrado=0 and (p.ClienteID_Deposito = "&session("ClienteID")&") "
  'sSql = sSql & "and datediff(""HH"",getdate(),dateadd(""HH"","&session("Horas_Pago_Apagar")&",p.FechaFin))>0 "
  sSql = sSql & "order by convert(int,convert(varchar,fechasubida,112)) desc "  
  set rsDPT = conn.execute(sSql)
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
                      <%if not session("Cliente_Mostrar_Moneda_Local") then%>					  
						<th>Código Reserva</th>
						<th>Banco</th>
					  <%end if%>
                      <th>Monto</th>
					  <th>Comisión</th>
					  <%if session("Cliente_Mostrar_Moneda_Local") then%><th>Local</th><%end if%>
                      <th>Estado</th>
					  <th>Generado</th>                      
                    </tr>
                  </thead>
                  <tbody>
					<%i=0
					while not rsDPT.eof
						i = i + 1
						classEstado = ""
						select case rsDPT("EstadoID")
							case 2: classEstado="status-pendiente text-yellow"
							case 3: classEstado="status-pagado text-green"
							case 4: classEstado="status-pagado text-olive"
							case 5: classEstado="status-cancelado text-orange"
							case 6: classEstado="status-cancelado text-red"					
						end select
						%>
						<tr class="deposito-detalle cursor-pointer" data-deposito-id="<%=rsDPT("ID")%>">
							<td><%=toXHTML(rsDPT("Nombre_Hotel"))%></td>
							<%if not session("Cliente_Mostrar_Moneda_Local") then%>
								<td><%=rsDPT("CodigoReserva")%></td>
								<td><%=toXHTML(rsDPT("Banco"))%></td>
							<%end if%>
							
							<%if rsDPT("MonedaConversionID")=2 then%>
								<td><%=rsDPT("Moneda")%>&nbsp;<%=FormatearNumero(rsDPT("Monto"))%></td>
								<td><%=rsDPT("Moneda")%>&nbsp;<%=CalcularComision("Deposito",rsDPT("Monto"))%></td>
							<%else%>
								<td><%=rsDPT("Moneda")%>&nbsp;<%=formatNumber(rsDPT("MontoConversion")/TraerCambioDia(rsDPT("MonedaConversionID"),"V"),2)%></td>
								<td><%=rsDPT("Moneda")%>&nbsp;<%=CalcularComision("Deposito",rsDPT("MontoConversion")/TraerCambioDia(rsDPT("MonedaConversionID"),"V"))%></td>
							<%end if%>
													  
							
							<%if session("Cliente_Mostrar_Moneda_Local") then%>
								<%if rsDPT("MonedaConversionID")=2 then%>
									<td><%=session("Cliente_Moneda_Local")%>&nbsp;<%=FormatearNumero(rsDPT("MontoConversion")*rsDPT("CambioDiaV"))%></td>
								<%else%>
									<td><%=session("Cliente_Moneda_Local")%>&nbsp;<%=FormatearNumero(rsDPT("MontoConversion"))%></td>
								<%end if%>
							<%end if%>
							<td><div class="<%=classEstado%>"><%=rsDPT("estado")%></div></td>
							<td><%=ArmarFecha(rsDPT("FechaS")) & " "%><%=FormatDateTime(rsDPT("FechaSubida"),4)%></td>
              
			  
              							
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