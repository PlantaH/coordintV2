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
response.buffer = true

if request.ServerVariables("REQUEST_METHOD")="POST" and request("tipo_altamodi")<>"" then
	file = request("Archivo")
	 
	 
	Set Cmd = Server.CreateObject("ADODB.Command")
	Cmd.Activeconnection = conn
	Cmd.CommandText = "Lotes_Archivos_Procesar_Alta"
	Cmd.CommandType = 4
							
	Cmd.parameters.refresh				
	
	 
	Cmd(2) = 1010 'cliente recupero
	Cmd(3) = file
	Cmd(4) = 0													
	Cmd.Execute , , adExecuteNoRecords
	LoteID = Cmd(1).Value  	 
	
	narchivo = "C:\ASP\nhz.com.ar\compservice\si\FTP_CONECTTA\" & file 
	CantidadRegistros = 0	
	Primero = false   
	Set objStream = CreateObject("ADODB.Stream")
	With objStream
		.Charset = "utf-8"
		.Type = 2
		.Open
		'objStream.LoadFromFile = strFile ''I see a typo here
		.LoadFromFile narchivo
		.LineSeparator = 13      ''that's Ok
		Do Until objStream.EOS
			strLine = objStream.ReadText(-2)
			 
			if strLine <>"" then
				vStr = split(strLine,";")
				 
				if  Primero then
					  
					if ubound(vStr)>1 then
						 
						 
						Set Cmd = Server.CreateObject("ADODB.Command")
						Cmd.Activeconnection = conn
						Cmd.CommandText = "Solicitudes_Recupero_Alta"
						Cmd.CommandType = 4
											
						Cmd.parameters.refresh
						Cmd(1) = NoErrorSQL(replace(replace(replace(trim(vStr(0)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(2) = NoErrorSQL(replace(replace(replace(trim(vStr(1)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(3) = NoErrorSQL(replace(replace(replace(trim(vStr(2)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(4) = NoErrorSQL(replace(replace(replace(trim(vStr(3)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(5) = NoErrorSQL(replace(replace(replace(trim(vStr(4)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(6) = NoErrorSQL(replace(replace(replace(trim(vStr(5)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(7) = NoErrorSQL(replace(replace(replace(trim(vStr(6)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(8) = NoErrorSQL(replace(replace(replace(trim(vStr(7)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(9) = NoErrorSQL(replace(replace(replace(trim(vStr(8)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(10) = NoErrorSQL(replace(replace(replace(trim(vStr(9)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(11) = NoErrorSQL(replace(replace(replace(trim(vStr(10)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(12) = NoErrorSQL(replace(replace(replace(trim(vStr(11)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(13) = NoErrorSQL(replace(replace(replace(trim(vStr(12)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(14) = NoErrorSQL(replace(replace(replace(trim(vStr(13)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(15) = NoErrorSQL(replace(replace(replace(trim(vStr(14)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(16) = NoErrorSQL(replace(replace(replace(trim(vStr(15)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(17) = NoErrorSQL(replace(replace(replace(trim(vStr(16)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(18) = NoErrorSQL(replace(replace(replace(trim(vStr(17)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(19) = NoErrorSQL(replace(replace(replace(trim(vStr(18)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(20) = NoErrorSQL(replace(replace(replace(trim(vStr(19)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(21) = NoErrorSQL(replace(replace(replace(trim(vStr(20)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(22) = NoErrorSQL(replace(replace(replace(trim(vStr(21)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(23) = NoErrorSQL(replace(replace(replace(trim(vStr(22)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(24) = NoErrorSQL(replace(replace(replace(trim(vStr(23)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(25) = NoErrorSQL(replace(replace(replace(trim(vStr(24)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(26) = NoErrorSQL(replace(replace(replace(trim(vStr(25)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(27) = NoErrorSQL(replace(replace(replace(trim(vStr(26)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(28) = NoErrorSQL(replace(replace(replace(trim(vStr(27)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(29) = NoErrorSQL(replace(replace(replace(trim(vStr(28)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(30) = NoErrorSQL(replace(replace(replace(trim(vStr(29)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(31) = NoErrorSQL(replace(replace(replace(trim(vStr(30)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(32) = NoErrorSQL(replace(replace(replace(trim(vStr(31)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(33) = NoErrorSQL(replace(replace(replace(trim(vStr(32)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(34) = NoErrorSQL(replace(replace(replace(trim(vStr(33)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(35) = NoErrorSQL(replace(replace(replace(trim(vStr(34)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(36) = NoErrorSQL(replace(replace(replace(trim(vStr(35)),chr(9),""),chr(10),""),chr(13),""))
						Cmd(37) = loteid
						Cmd.execute,,adexecutenorecords	
						
						CantidadRegistros = CantidadRegistros + 1 
						
						response.flush
					end if
				end if
				Primero= true
			end if
		Loop
		.Close ''add this though!
	End with

	Set objStream = Nothing
	conn.execute("update Lotes_Archivos_Procesar set CantidadRegistros=" & CantidadRegistros & ", procesado=1 where ID=" & LoteID)

  
end if	

''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
 
%>

<SCRIPT LANGUAGE="JavaScript">
function CerrarVentana(){
	window.opener.document.location.href = '<%=Application("Dominio")%>importar/1010/'	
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
						<a href="#" class="miniboton" onclick="return wCargarArchivo('buscador_archivos.asp?elem=frm.Archivo&path=22');"><span><img src="base/iconos/upload-archivo.png" alt="">Examinar</span></a>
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