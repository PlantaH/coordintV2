
<%
Modo =  1
tipo = request("tipo")
dia =  right(day(date())+100,2)
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""

sSql =  "select s.*, (convert(varchar(max),s.linea)) as lineal, s.ID,s.estadoID, convert(varchar,s.FechaEntrega,112)  as fechaEntrega,isnull(pen.subcodigo,'00') as NoEntregaCodigo from Solicitudes s left join Pedido_Estados_NoEntrega pen on pen.id=s.NoEntregaMotivo where s.estadoID in (4,5,7) and s.exportado=0 and s.historico=1  and ( left(replace((convert(varchar(max),s.linea)),'ï»¿','') ,3) = '" & tipo & "'  or campo1='" & tipo & "' ) "
set rs =conn.execute(sSql)

nomFile = "rp01" & tipo & dia & "_01.txt"

if modo = 1 then
	
	Response.ContentType = "application/txt"
	Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
end if 
  
while not RS.EOF
	
	devolucion=rs("NoEntregaCodigo")
	
	estado = "D"
	if rs("estadoID")=4 then estado = "E"
	
	'response.write rs("lineal")
	'response.write vbNewLine
	
	Linea = RS("campo1")  
	Linea = linea & RS("campo2")
	Linea = linea & RS("campo3")
	Linea = linea & RS("campo4")
	Linea = linea & RS("campo5")
	Linea = linea & RS("campo6")
	Linea = linea & RS("campo7")
	Linea = linea & RS("campo8")
	Linea = linea & RS("campo9")
	Linea = linea & "01"
	Linea = linea & RS("guia_numero")
	Linea = linea & RS("guia_codigo")	
	Linea = linea & RS("campo12")
	Linea = linea & RS("fechaEntrega")
	Linea = linea & replace(trim(RS("campo14")),"00","00" & estado)
	Linea = linea & devolucion 'RS("campo15")
	Linea = linea & "00" & RS("campo16")
	Linea = linea & RS("campo17")
	Linea = linea & RS("campo18")
	Linea = linea & RS("campo19")
	Linea = linea & RS("campo20")
	Linea = linea & RS("campo21")
	Linea = linea & RS("campo22")
	Linea = linea & RS("campo23")
	Linea = linea & RS("campo24")
		
	if modo = 1 then	
		Response.Write linea  
	else
		Response.Write linea & "<br>" 
	end if

	response.write vbNewLine

	IDS = IDS & rs("ID") 
	rs.MoveNext
	if not rs.eof then IDS = IDS & ","
wend
 
usuarioID=0
if session("UsuarioID")<>"" then usuarioID = session("UsuarioID")
 
if modo = 1 and IDS<>"" then conn.execute("update solicitudes set historico=1,exportado=1,FechaExportado=getdate(),Estadopostalid=9, exportarPor=" & usuarioID & " where id in(" & IDS & ")") 

Set RS = Nothing 
conn.close
set conn = Nothing

 

%>