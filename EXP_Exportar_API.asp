
<%

Modo =  1
tipo = "api"
dia =  right(day(date())+100,2)
  
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

IDS = ""

sSql =  "select s.Guia_Numero,s.CodSeg , s.d_map_ad_address, campo3 + ' ' + campo4 as destinario from Solicitudes_Api s where   s.exportado=0  and ConProblema=0 "
set rs =conn.execute(sSql)

nomFile = "rproblemas_" & tipo & dia & "_01.csv"

if modo = 1 then	
	Response.ContentType = "application/txt"
	Response.AddHeader "Content-Disposition", "filename=" & nomFile & ";"
end if 
  
while not RS.EOF
	
	 
	Linea = RS("Guia_Numero")  & ";"
	Linea = linea & RS("CodSeg")  & ";"
	Linea = linea & RS("d_map_ad_address")  & ";"
	Linea = linea & RS("destinario")
	 
		
	if modo = 1 then	
		Response.Write linea  
	else
		Response.Write linea & "<br>" 
	end if

	response.write vbNewLine

	 
	rs.MoveNext
	 
wend
 
 
Set RS = Nothing 
conn.close
set conn = Nothing

 

%>