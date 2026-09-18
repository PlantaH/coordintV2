<div class="user-saldo">
	<%if url_nuevo<>"" then%>
		<button class="btn btn-block btn-primary btn-lg" onclick="window.location='<%=url_nuevo%>'">Nuevo</button>
	<%end if%>	

	<%if url_duplicar<>"" then%>
		<button class="btn btn-block btn-primary btn-lg" onclick="window.location='<%=url_duplicar%>'">Duplicar Producto</button>
	<%end if%>	

	<%if url_exportar<>"" then%>
		<button class="btn btn-block btn-primary btn-warning" onclick="window.location='<%=url_exportar%>'" target="_blank"><%=url_exportar_Titulo%></button> 		 
	<%end if%>	
	
	<%if url_exportar_INFOLESS<>"" then%>
		<button class="btn btn-block btn-primary btn-warning" onclick="window.location='<%=url_exportar_INFOLESS%>'" target="_blank"><%=url_exportar_Titulo_INFOLESS%></button> 		 
	<%end if%>	
	
	<%if url_exportar_2<>"" then%>
		<button class="btn btn-block btn-primary btn-warning" onclick="window.location='<%=url_exportar_2%>'" target="_blank"><%=url_exportar_2_Titulo%></button> 		 
	<%end if%>	
	
	<%if url_imprimir<>"" then%>
		<button class="btn btn-block btn-primary btn-lg" onclick="window.open('<%=url_imprimir%>')">Imprimir</button>
	<%end if%>
	
	
	<%if url_purgar<>"" then%>
		<button class="btn btn-block btn-danger btn-lg" onclick="if (window.confirm('<%=url_purgar_confirmar%>')) { window.location = '<%=url_purgar%>' }"><%=url_purgar_Titulo%></button>
	<%end if%>
	
	<%if url_recupero_asignar<>"" then%>
		<button class="btn btn-block btn-primary btn-lg" onclick="window.location='<%=url_recupero_asignar%>'">Asignar Recupero</button>
	<%end if%>
</div>
 