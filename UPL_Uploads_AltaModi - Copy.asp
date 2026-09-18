<!-- #include file="includes/conn.asp" -->
 
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<meta http-equiv="Expires" content="0" />
<meta http-equiv="Cache-Control" content="no-cache" />
<meta http-equiv="Pragma" content="no-cache" />
<title><%=Application("Title")%> : Administrador v4.3</title>
<link rel="stylesheet" type="text/css" href="base/main.css" />
<!--[if lt IE 8]><link rel="stylesheet" type="text/css" href="base/ie.css"><![endif]-->
<!--[if gt IE 7]><link rel="stylesheet" type="text/css" href="base/ie8.css"><![endif]-->
<script type="text/javascript" src="js_/framework/mootools-core-1.3.js"></script>
<script type="text/javascript" src="js_/framework/mootools-more-1.3.0.1.js"></script>
  
  
<!--[if IE 6]>
<script type="text/javascript" src="js_/PNGalpha/PNGalpha.js"></script>
<script type="text/javascript">PNGalpha.fix('.png_bg');</script>
<![endif]-->
<script type="text/javascript" src="js/processlight/processlight.js"></script>
<script type="text/javascript" src="js_/MooEditable/MooEditable.js"></script>
<script type="text/javascript" src="js_/FancyUpload/Swiff.Uploader.js"></script>

<script type="text/javascript">
//<!--

//Upload Archivos XHR
var _wCpl;
var wCargarArchivo = function(u){
	_wCpl = new ProcessLight();
	_wCpl.opciones.Cerrar = true;
	_wCpl.setURL(u);
	_wCpl.show();
	_wCpl.callBack = function(){	
		var _i = $('ffile').set({
			'styles' : {
				'opacity' : 0.0001,	'width' : '200px', 'height' : '30px'
			},
			'events' : {
				'change' : function(){
					wCargarArchivoValidar();				
				}
			}
		});
		new Element('span',{
			'class':'ffile_fake'
		}).inject(_i, 'before').adopt(_i);
	}
	return false;	
}
 
 
var wCargarArchivoValidar = function(){
	var _o = $('ffile');
	var _v = _o.get('value').toLowerCase().test(/^.*\.(exe|bat|js|php)$/);
	if(_v){
		alert('Upload error');
		_o.set('value', '');
	}else{
		$('frmFile').submit();	
	}
};
//-->
</script>

<%
  
if request.ServerVariables("REQUEST_METHOD")="POST" and request("tipo_altamodi")<>"" then
	file = request("Archivo")
	 
	 
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Lotes_Archivos_Procesar_Alta"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh				
	
	 
	Cmd(2) = 7 'cliente narajna
	Cmd(3) = file
	Cmd(4) = 0													
	Cmd.Execute , , adExecuteNoRecords
	LoteID = Cmd(1).Value  	 
	
	narchivo = "C:\ASP\nhz.com.ar\compservice\si\FTP_TARJETANARANJA\" & file 
		
		 	
	Set fs=Server.CreateObject("Scripting.FileSystemObject")
	Set f=fs.OpenTextFile(narchivo, 1)

	encabezado = 1 '--> no tiene encabezado
	CantidadRegistros = 0
	do while f.AtEndOfStream = false
		linea = f.ReadLine
		if encabezado>0 then
			CantidadRegistros = CantidadRegistros + 1 
			 
			v01 = mid(linea,1,3)
			v02 = mid(linea,4,20)
			v03 = mid(linea,24,20)
			v04 = mid(linea,44,20)
			v05 = mid(linea,64,20)
			v06 = mid(linea,84,20)
			v07 = mid(linea,104,40)
			v08 = mid(linea,144,7)
			v09 = mid(linea,153,2)
			v10 = mid(linea,155,2)
			v11 = mid(linea,157,6)
			v12 = mid(linea,163,8)
			v13 = mid(linea,171,8)
			v14 = mid(linea,179,3)
			v15 = mid(linea,184,2)
			v16 = mid(linea,186,2)
			v17 = mid(linea,188,4)
			v18 = mid(linea,192,4)
			v19 = mid(linea,196,2)
			v20 = mid(linea,198,3)
			v21 = mid(linea,201,4)
			v22 = mid(linea,205,2)
			v23 = mid(linea,207,8)
			v24 = mid(linea,215,20)
			'vlinea = split(linea, ";")
			' response.write  v01 & "_" & v02 & "_" & v03  & "_" & v04 & "_" & v05 & "_" & v06 & "_" & v07 & "_" & v08 & "_" & v09 & "_" & v10 & "_" & v11 &  "_"
			'  response.write   v12 & "_" & v13  & "_" & v14 & "_" & v15 & "_" & v16 & "_" & v17 & "_" & v18 & "_" & v19 &  "_"
			nombre = v03 & " " & v04
			telefono = v24
			direccion = v05 & ", " & v06 & ", " & v07
			aclaraciones= v07
			codigoPostal= v08
			 'response.write     v20& "_" & v21& "_" & v22  & "_" & v23 & "_" & v24  &  "_<br>"
			 'response.write codigoPostal
			  'response.end
			Set Cmd = Server.CreateObject("ADODB.Command")
			Cmd.Activeconnection = conn
			Cmd.CommandText = "Solicitudes_TarjetaNaranja_CSV"
			Cmd.CommandType = 4
								
			Cmd.parameters.refresh
		 
			
			'Segunda Version'
			Cmd(1) = replace(nombre,",",".")
			Cmd(2) = replace(telefono,",",".")
			Cmd(3) = replace(direccion,",",".")
			Cmd(4) = replace(aclaraciones,",",".") 
			Cmd(5) = replace(codigoPostal,",",".") 
			Cmd(6) = linea		
			Cmd(7) = LoteID
			
			Cmd(8) = v01
			Cmd(9) = v02
			Cmd(10) = v03
			Cmd(11) = v04
			Cmd(12) = v05
			Cmd(13) = v06
			Cmd(14) = v07
			Cmd(15) = v08
			Cmd(16) = v09
			Cmd(17) = v10
			Cmd(18) = v11
			Cmd(19) = v12
			Cmd(20) = v13
			Cmd(21) = v14
			Cmd(22) = v15
			Cmd(23) = v16
			Cmd(24) = v17
			Cmd(25) = v18
			Cmd(26) = v19
			Cmd(27) = v20
			Cmd(28) = v21
			Cmd(29) = v22
			Cmd(30) = v23
			Cmd(31) = v24 
			'Segunda Version'

				
			Cmd.execute,,adexecutenorecords					
				
		end if
		encabezado = encabezado + 1
	loop
	
	conn.execute("update Lotes_Archivos_Procesar set CantidadRegistros=" & CantidadRegistros & ", procesado=1 where ID=" & LoteID)

	f.Close
	Set f=Nothing
	Set fs=Nothing
	 
	 
end if	

''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
 
%>

<SCRIPT LANGUAGE="JavaScript">
function CerrarVentana(){
	window.opener.document.location.href = '<%=Application("Dominio")%>importar/7/'	
	window.close()
}


var Validar = function(t){
	var f = document.frm;
	
	/*Validacion---------------------------------------------------------*/
	var str = '';
	
	 
	
	if(f.Archivo.value.length<1){
		str += '* Archivo \n';
	 	
	}	
	
	
	//
	if(str !== ''){
		alert(' Campos Requeridos :\n' + str);
		return false;
	}
	//	
	/*------------------------------------------------------------------*/
	
	f.submit();
	return false;
}
</SCRIPT> 

</head>
<body>
<%
''' Seteos BUSCADOR '''''''''''''''''''''''''''''''''''''''''
	if PER_Alta then url_nuevo = NombreDelASP()
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
%>
  
<div id="MainAdmin">
	<div class="form">
		<form id="frm" name="frm" method="post" onSubmit="return false;">
			<input type="hidden" name="tipo_altamodi" id="tipo_altamodi" value="A" />
			<div class="form_titulo"></div>
			
			<div class="form_body">			
				 
				 
				<div class="form_row">			
					<div class="form_col">
						<label for="Archivo" class="bloque">Archivo: </label><input name="Archivo" id="Archivo" class="input" value="<%=Archivo%>" maxlength="50" style="width:265px;" />					
						<a href="#" class="miniboton" onclick="return wCargarArchivo('buscador_archivos.asp?elem=frm.Archivo&path=11');"><span><img src="base/iconos/upload-archivo.png" alt="">Examinar</span></a>
					</div>	
					
					<div class="form_col">
						<input type="submit" value="Grabar" name="Grabar" onclick="Validar()" />
						
						<input type="button" value="Cerrar" name="Cerrar" onclick="CerrarVentana()" />
					</div>
				</div>	
				<%if CantidadRegistros>0 then%>
				<div class="form_row">			
					<div class="form_col">Registros ingresados: <%=CantidadRegistros%></div>
				</div>
				<%end if%>
			</div>
			 
		</form>
	</div>
</div>
</body>
</html>