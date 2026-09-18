<!-- Right side column. Contains the navbar and content of the page -->

<div class="content-wrapper"> 
  <!-- Content Header (Page header) -->
  <section class="content-header">
    <h1>Pagos para terceros 
      <!--<small>advanced tables</small>--> 
    </h1>
    <!-- #include file="Saldo.asp" -->
  </section>
  <%PaisID = " and p.PaisID=" & session("Cliente_PaisID")
	if session("Cliente_Master") then PaisID = ""
	
	set rsDPT = conn.execute("select p.*,h.Nombre as Nombre_Hotel,h.Banco, e.Estado,mo.Moneda,mo2.moneda as MonedaConversion ,convert(varchar,fechasubida,112) as fechaS,mo3.Id as MonedaPaisID,mo3.Moneda as MonedaPais from pagos p  inner join Monedas mo on mo.ID = p.MonedaID  inner join Monedas mo2 on mo2.ID = p.MonedaConversionID inner join paises pa on pa.PaisID = p.PaisID inner join Monedas mo3 on mo3.ID = pa.MonedaID inner join Hoteles h on h.HotelID = p.HotelID  inner join Estados e on e.EstadoID = p.EstadoID  where p.Habilitado=1 and p.borrado=0 and p.ClienteID_Pedido <> "&session("ClienteID")&" "& PaisID &" and p.EstadoID=2 and datediff(""HH"",getdate(),p.fechafin)>=0 order by p.FechaSubida desc")
	
	if not rsDPT.eof then	
	  %>
  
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
					  <%if session("Cliente_Mostrar_Moneda_Local") or session("Cliente_Master") then%><th>Local</th><%end if%>
                      <th>Estado</th>
					  <th>Generado</th>
                      <th>Vencimiento</th>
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
								<td><%=rsDPT("Moneda")%>&nbsp;<%=FormatearNumero(rsDPT("MontoConversion")/TraerCambioDia(rsDPT("MonedaConversionID"),"V"))%></td>
								<td><%=rsDPT("Moneda")%>&nbsp;<%=CalcularComision("Deposito",rsDPT("MontoConversion")/TraerCambioDia(rsDPT("MonedaConversionID"),"V"))%></td>
							<%end if%>													  
							
							<%if session("Cliente_Mostrar_Moneda_Local") or session("Cliente_Master") then%>
								<%if rsDPT("MonedaConversionID")=2 then%>
									<td><%=rsDPT("MonedaPais")%><%'=session("Cliente_Moneda_Local")%>&nbsp;<%=FormatearNumero(rsDPT("MontoConversion")*TraerCambioDia(rsDPT("MonedaPaisID"),"V"))%></td>
								<%else%>
									<td><%=rsDPT("MonedaConversion")%><%'=session("Cliente_Moneda_Local")%>&nbsp;<%=FormatearNumero(rsDPT("MontoConversion"))%></td>
								<%end if%>
							<%end if%>
							
							<td><div class="<%=classEstado%>"><%=rsDPT("estado")%></div></td>
							<td><%=ArmarFecha(rsDPT("FechaS"))%>&nbsp;<%=right(rsDPT("FechaSubida"),len(rsDPT("fechasubida"))-10)%></td>
							<%if rsDPT("estadoID")=2 then							
								
								vM = split(VencimientoMuestra(rsDPT("FechaFin"),rsDPT("Vencimiento"),rsDPT("VencimientoPago")),"|")
								ColorMuestra = vM(0)
								Barra = vM(1)								
								%>
								<td>
									<div class="wrap-progress"> <span class="badge <%=ColorMuestra%>"><%=FormatearHora(datediff("n",now(),rsDPT("FechaFin")))%></span>
										<div class="progress progress-xxs">
											<div class="progress-bar progress-bar-<%=Barra%>" style="width: 100%"></div>
										</div>
									</div>
								</td>
							<%else%>
								<td><div class="wrap-progress"> --- </div></td>
							<%end if%>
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