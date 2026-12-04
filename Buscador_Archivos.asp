<!-- #include file="includes/conn.asp" --> 
<%
session("upload_file_elem") = Trim(request("elem"))
session("upload_file_path") = Trim(request("path"))
%>
<style>

#ffile {
	cursor:pointer;
	font-size:40px;
	margin:0;
	padding:0;
	border:none;
	z-index:10000;
	position:absolute;
	top:13px;
	cursor:pointer;
}

.ffile_fake {
	background:#666 url(https://coordint.hql.com.ar/base/btn_uploadfile_esp.png) no-repeat 0 0;
	display:block;
	height:30px;
	width:200px;
	top:13px;
	position:absolute;	
	overflow:hidden;
	cursor:pointer;
}
</style>
<div id="PL_Contenido" style="height:60px;width:300px;">
	<div id="PL_data">
		<div id="Buscador" style="min-width:0 !important;">
			<form method="post" id="frmFile" action="upload_archivos_xhr.asp" target="iframeUpload" enctype="multipart/form-data" onsubmit="return false;">
				<fieldset>					
					&nbsp;<input type="file" name="File" id="ffile" tabindex="1" style="cursor:pointer; " />				
				</fieldset>
			</form>			
		</div>
	</div><iframe name="iframeUpload" id="iframeUpload" height="1" width="1" style="margin:150px 0 0 0" frameborder="0" src="javascript:void(0);"></iframe>
</div>