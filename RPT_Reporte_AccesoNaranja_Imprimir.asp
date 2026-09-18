
	 
	
	
<%
response.ContentType = "charset=iso-8859-1"

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

clienteID = ""

if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("boton")="ACEPTAR" then

	clienteID = "7"
  
	set rs = conn.execute("select request,convert(varchar,fecha,110) + ' ' + left(convert(varchar,fecha,114),5) as fechamos from LogAccesoNaranja order by fecha desc") 	
	  
	
	
		

end if


if clienteID<>"" then%>

<!DOCTYPE html>
<html>
  <head>
    <style>
    body {
        height: 842px;
         
        /* to centre page on screen*/
        margin-left: 0;
        margin-right: 0;
    }
    
	.td 	{
		border-left:1px solid black;
		border-top:1px solid black;
	}
	.table{
		border-right:1px solid black;
		border-bottom:1px solid black;
	}
	</style>
  </head>
  <body>
	<h2>ACCESOS NARANJA </h2>
	<table   width="100%" cellspacing="0" cellpadding="0">
        <tr>
			<td width="100%">
				<table   width="100%" cellspacing="2" cellpadding="2" class="table">
					<tr>
						 
						<td class="td" width="80%">ACCION</td>	
						<td class="td" width="20%">FECHA</td> 
						 
					</tr>
					
				 
					
					<%
					 
					while not rs.eof
						 
						%>            
						<tr>
							  
							<td class="td"  align="left"><%=rs("request")%></td>
							<td class="td"  align="center"><%=rs("fechamos")%></td>
							   
						     
						</tr>
						<%rs.movenext
					wend%>
					
					 
					
				</table>
			</td>
			 
			 
		</tr>				
    </table>
	<br />
	<center><input type="button" id="imprimir" value="IMPRIMIR" onclick="imprimir()" /></center>
  </body>
</html>

<%end if

conn.close
set conn = nothing%>

<script>
function imprimir(){
	document.getElementById('imprimir').style.display = 'none';
	window.print()
	document.getElementById('imprimir').style.display = 'block';
}
</script>
 