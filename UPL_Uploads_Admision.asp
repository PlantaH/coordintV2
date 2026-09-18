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
	 
	 
	
	narchivo = "C:\ASP\nhz.com.ar\compservice\si\FTP_ADMISION\" & file 
		
		 	
	Set fs=Server.CreateObject("Scripting.FileSystemObject")
	Set f=fs.OpenTextFile(narchivo, 1)
    
	response.write  "<hr>"
	CantidadRegistros = 0
	do while f.AtEndOfStream = false
		linea = f.ReadLine
		
		if CantidadRegistros>0 then
		
			sSql = "update Solicitudes set FechaControl=getdate(), EstadoID=1,  EstadoPostalID=1, FechaEntrega=Null, historico=0, FechaHistorico=null, FechaAsignado=null,FechaExportado=null, FechaRetiro=null,NoEntregaMotivo=null,NoEntregaComentarios='' where Guia_Numero+Guia_Codigo='" & linea & "' and EstadoID=11"
			conn.execute(sSql)
			
			response.write linea & " / "
		end if
		
		CantidadRegistros = CantidadRegistros + 1
	loop
	
	 response.write "<br>Cantidad de servicios actualizados:" & CantidadRegistros
	 
	f.Close
	Set f=Nothing
	Set fs=Nothing
	 
	 
end if	

''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
 
%>

<SCRIPT LANGUAGE="JavaScript">
function CerrarVentana(){
	window.opener.document.location.href = '<%=Application("Dominio")%>importar/'	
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
						<a href="#" class="miniboton" onclick="return wCargarArchivo('buscador_archivos.asp?elem=frm.Archivo&path=12');"><span><img src="base/iconos/upload-archivo.png" alt="">Examinar</span></a>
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