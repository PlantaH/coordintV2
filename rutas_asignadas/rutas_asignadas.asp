<%
response.ContentType = "charset=iso-8859-1"
 
%>
    <style>
      #right-panel {
        font-family: 'Roboto','sans-serif';
        line-height: 30px;
        padding-left: 10px;
        margin-bottom: 20px;
      }

      #right-panel select, #right-panel input {
        font-size: 15px;
      }

      #right-panel select {
        width: 100%;
      }

      #right-panel i {
        font-size: 12px;
      }
      #directions-panel {
        margin-top: 10px;
        background-color: #F8F4E0;
        padding: 10px;
        overflow: scroll;
        height: 400px;
      }

      #map {
        width: 100%;
        height: 400px;
        position: relative;
      }
    </style>
   
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <h1>
       Recorrido
      </h1>
    </section>
	
	<section class="content">
	   
		<div class="row">
			<div class="col-md-12">
			
				<div id="right-panel">
					<div>
						<b>Saliendo desde:</b> <br>
						<%set rs=conn.execute("select * from usuarios where usuarioID=" & session("usuarioid"))%>
						<select id="start">
						 <%while not rs.eof%>
						  <option value="<%=rs("map_ad_address")%>"><%=rs("direccion")%></option>  
							<%rs.movenext
						  wend%>			  
						</select>
						<br>
						<b>Entregas:</b> <br>
						<i>(Ctrl+Click or Cmd+Click para selecccion multiple )</i> <br>
						
						<select multiple id="waypoints" style="height:150px">
						  <%set rs=conn.execute("select distinct r_map_ad_address from solicitudes  ")%>
						  <%while not rs.eof%>
							  <option value="<%=rs("r_map_ad_address")%>" selected="selected"><%=rs("r_map_ad_address")%></option>
							  <%rs.movenext
						  wend%>
						  <%set rs=conn.execute("select distinct d_map_ad_address from solicitudes ")%>
						  <%while not rs.eof%>
							  <option value="<%=rs("d_map_ad_address")%>" selected="selected"><%=rs("d_map_ad_address")%></option>
							  <%rs.movenext
						  wend%>
						</select>
						
						<input type="submit" id="submit" value="Generar Recorrido">
						
					</div>
					<div id="directions-panel"></div>
				</div>
			</div>
		</div>
		<div class="row">
			<div class="col-md-12">
				<!-- ACA TENDRIA QUE ESTAR EL MAPA-->
				<div id="map"></div>
			</div>
		</div>
		 
	</section>
	

</div>

    
  