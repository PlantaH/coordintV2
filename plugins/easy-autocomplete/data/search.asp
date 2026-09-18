
<%
Response.CodePage = 65001
Response.CharSet = "utf-8"
response.ContentType = "application/json; charset=utf-8"

Function GetJsonFromRs(RS,Name)
    Dim JSON
    if Name<>"" then
		JSON = "{" & """" & Name & """:["  
	else
		JSON = "["  
	end if
	
    Do While NOT RS.EOF
        JSON = JSON & "{"
        For x = 0 To RS.Fields.Count - 1
            IF x < RS.Fields.Count - 1 THEN
                JSON = JSON & """" & RS(x).Name & """:""" & toxhtml(RS(x)) & ""","
            ELSE
                JSON = JSON & """" & RS(x).Name & """:""" & toxhtml(RS(x)) & """"
            END IF          
        Next      
    RS.MoveNext
        IF NOT RS.EOF THEN
            JSON = JSON & "},"
        ELSE
            JSON = JSON & "}"
        END IF
    Loop  
    JSON = JSON & "]"
    GetJsonFromRs = JSON
End Function



Function toXHTML(str)
	dim st, i, tempV, vX
	st = str
	if len(st)>0 then
		if instr(st,"<")>0 then
			st = replace(replace(st,chr(10),""),chr(13),"")
		else		
			st = replace(st,chr(10),"<br />")
		end if
		
		st = Server.HTMLEncode(st)
		vX = Array("&lt;br&gt;I<br />","&lt;BR&gt;I<br />","&lt;br /&gt;I<br />")	
		for each i in vX
			tempV = split(i,"I")
			st = Replace(st, tempV(0), tempV(1))
		next
	end if
	
	toXHTML = st
End Function

if request("phrase")<>"" then
	Set conn = Server.CreateObject("ADODB.Connection")
	conn.ConnectionString = Application("String")
	conn.open

	set ht=conn.execute("select id,stock,nombre + ' / ' + marca + ' / $' + convert(varchar(10),precio) as nombre , ( foto50) as img from Productos_Lista_Busca_Admin where (nombre like '%" & request("phrase") & "%' or marca like '%" & request("phrase") & "%') order by nombre")

	a = GetJsonFromRs(ht,"")

	'a = "[{""id"":""244"",""nombre"":""Apart Hotel Premium Suitesan Martin"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""15"",""nombre"":""Berlina"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""64"",""nombre"":""Buganvillas Hotel Suites Av. Roca y Coronado 901"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""81"",""nombre"":""Calacoto - La Paz - Calle 13 (esquina calle Bustamente)"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""67"",""nombre"":""Camino Real - Santa Cruz de la Sierra - Avenida San Martin &amp; Calle K"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""74"",""nombre"":""Casa Prado - La Paz - 16 de Julio N&#186; 1615"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""298"",""nombre"":""Casa Prado - La Paz - A.V. 16 de Julio N&#186; 1615"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""83"",""nombre"":""Cortez - Santa Cruz de la Sierra - Av Crist&#243;bal De Mendoza 280"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""204"",""nombre"":""Hampton By Hilton SanTa Cruz - Santa Cruz - Av. San Mart&#237;n &#8220;Esq. Calle E&#8221; Equipetrol Norte"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""7"",""nombre"":""Hotel Bolivia - la paz - dire dire dire"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""150"",""nombre"":""Hotel California - Santa Cruz de la Sierra - Charagua 23"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""255"",""nombre"":""Hotel La Paz - La Paz - Av. Sucre  Esquina Jun&#237;n N&#176; 1081"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""16"",""nombre"":""La Casona Hotel Boutique - La Paz - Avenida Mariscal Santa Cruz 938"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""129"",""nombre"":""Las Brisas - La paz -  Av. Illampu, La Paz Zona 9, Bolivia"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""234"",""nombre"":""Los Tajibos - SanTa Cruz - Av San Mart&#237;n 455"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""65"",""nombre"":""Los Tajibos Hotel &amp; Convention Center - Santa Cruz de la Sierra - Avenida San Mart&#237;n 455"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""230"",""nombre"":""Sun Hotel  - Santa Cruz - Av. Banzer, frente a Viru Viru"",""img"":""img/product-img/producto-test--small.jpg""},{""id"":""224"",""nombre"":""Torre Hotel Ejecutivo - Santa Cruz - Av. El Trompillo N&#186;476"",""img"":""img/product-img/producto-test--small.jpg""}]"

	conn.close
	set conn = nothing 
else
	a = ""
end if
response.write a
%>
