<%@ Language=VBScript %>
<%Option Explicit%>
<!-- #include file="Upload_Service/upload.asp" -->
<%

Response.Expires = 0
Response.ExpiresAbsolute = Now() - 1
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
 
server.scriptTimeout = 360

dim a 

Function FormatearPrefijo(st)
	
	Dim str
	str = st
	str = Trim(str)
	str = Lcase(str)
	str = Replace(str, "<", "")
	str = Replace(str, ">", "")
	str = Replace(str, "?", "")
	str = Replace(str, ":", "")
	str = Replace(str, "*", "")
	str = Replace(str, "\", "")
	str = Replace(str, "/", "")
	str = Replace(str, "|", "")
	str = Replace(str, """", "")
	str = Replace(str, "  ", "")
	str = Replace(str, " ", "_")
	
	if len(str) = 0 then str = "file"
	
    FormatearPrefijo = str
	
End function

Function getCarpeta(n)
	Dim UpFolder
	
	if session("upload_file_path")=11 then UpFolder = "/FTP_TARJETANARANJA/"
	if session("upload_file_path")=12 then UpFolder = "/FTP_ADMISION/"
	if session("upload_file_path")=13 then UpFolder = "/FTP_PROBLEMAS/" 
	if session("upload_file_path")=21 then UpFolder = "/FTP_TECO/"
	if session("upload_file_path")=22 then UpFolder = "/FTP_CONECTTA/"
	
	getCarpeta = UpFolder
End function

Dim strMessage, NombreArchivo
'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''


' Create the FileUploader
Dim Uploader, File
Set Uploader = New FileUploader

' This starts the upload process
Uploader.Upload()

'******************************************
' Use [FileUploader object].Form to access 
' additional form variables submitted with
' the file upload(s). (used below)
'******************************************
Dim UpTo
Dim OrigenTemporal, FileName, FileExtension 

if session("upload_file_path")=11 then UpTo = "C:\ASP\nhz.com.ar\compservice\si\FTP_TARJETANARANJA"
if session("upload_file_path")=12 then UpTo = "C:\ASP\nhz.com.ar\compservice\si\FTP_ADMISION"
if session("upload_file_path")=13 then UpTo = "C:\ASP\nhz.com.ar\compservice\si\FTP_PROBLEMAS"
if session("upload_file_path")=21 then UpTo = "C:\ASP\nhz.com.ar\compservice\si\FTP_TECO" 
if session("upload_file_path")=22 then UpTo = "C:\ASP\nhz.com.ar\compservice\si\FTP_CONECTTA" 

Dim DestinoCarpeta, rPath, ArchivoNombre, UbiCarpeta
rPath = UpTo
UbiCarpeta = getCarpeta(rPath)
DestinoCarpeta = UpTo '"C:\ASP\nhz.com.ar\compservice\si\FTP_TARJETANARANJA"

ArchivoNombre = FormatearPrefijo(Uploader.Form("Prefijo")) & "_" & year(date) & month(date) & day(date) & hour(time) & minute(time) & second(time) 


OrigenTemporal = DestinoCarpeta 
response.write DestinoCarpeta
' Check if any files were uploaded
If Uploader.Files.Count = 0 Then
	strMessage = "No file entered."
	
Else
	' Loop through the uploaded files
	'
	Dim name


	For Each File In Uploader.Files.Items		
		
		
				
				
		FileName = File.FileName
		
		FileExtension = FileName ' & "_" & GetFileExtension(FileName)
		
		File.SaveToDisk OrigenTemporal , FileExtension' Save the file	
		

	Next
	
	
End If


Function GetFileExtension(strFileName)

    GetFileExtension = Mid(strFileName, InStrRev(strFileName, ".") + 1)
    
End Function

'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

'''

%>

<script type="text/javascript">
window.parent.document.<%=session("upload_file_elem")%>.value = '<%=FileExtension%>';
window.parent._wCpl.close();
</script>