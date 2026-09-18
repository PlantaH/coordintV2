

<%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

infoid =  request("infoid") 
tipoServicio = request("tipoServicio")
cp = request("cp")
fecha = request("fecha")
barras = "CB"

if cp = "0" then
	'replace(fechaCarga,'/','')=" & fecha & " and
	sSql = session("VEN_IMPRIMIR") & " and   campo1='" & infoid & "' and tipoEn='" & tipoServicio & "' and exportado=0 and ConProblema=0 order by dir_codigpostal"
else
	sSql = session("VEN_IMPRIMIR") & " and campo1='" & infoid & "' and tipoEn='" & tipoServicio & "' and cpfiltro = '" & cp & "' and exportado=0 and ConProblema=0 order by dir_codigpostal"
end if  

set rs = conn.execute(sSql)

if rs.eof then response.end
 
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="ANSI 1252">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>v3</title>
   

	<style>
        /* Estilos generales para la página de impresión */
        body {
            font-family: verdana;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            background-color: #fff; /* Color de fondo suave para visualización */
        }

        /* Contenedor principal de las etiquetas */
        .etiquetas-container {
            display: grid;
            /* Dos columnas de 5cm de ancho para las etiquetas */
            grid-template-columns: repeat(2, 5cm);
            /* Espaciado entre columnas (horizontal) */
            column-gap: 0.3cm;
            /* Espaciado entre filas (vertical) */
            row-gap: 4.62cm;
            /* *** AJUSTE DE MÁRGENES AQUÍ *** */
            /* top | right | bottom | left */
            padding: 0 0 0 0; /* Margen superior e izquierdo de 0.5cm, el resto es de 1cm por si acaso */
            background-color: #fff; /* Fondo blanco para las etiquetas */
            box-shadow: 0 0 0 rgba(0, 0, 0, 0); /* Sombra suave para visualización */
        }

        /* Estilos individuales para cada etiqueta */
        .etiqueta {
            width: 5cm;
            height: 3cm;
            border: 0px solid #333; /* Borde sutil para visualizar cada etiqueta */
            display: flex;
            flex-direction: column;
            justify-content: space-around;
            align-items: flex-start; /* Alinea el texto a la izquierda dentro de la etiqueta */
            overflow: hidden;
            box-sizing: border-box;
            font-size: 0.55em; /* Tamaño de fuente ajustado para 6 líneas */
            line-height: 1; /* Espaciado entre líneas más compacto */
            text-align: left;
            padding: 0 0 0 0  ; /* Pequeño padding interno para el contenido, más pequeño arriba/abajo */
        }

        .etiqueta p {
            margin: 0;
            padding: 0;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            width: 100%;
        }

        /* Estilos específicos para impresión */
        @media print {
            body {
                background-color: #fff;
                -webkit-print-color-adjust: exact;
                margin: 0;
                padding: 0;
            }

            .etiquetas-container {
                box-shadow: none;
                /* page-break-after: always; Cada contenedor de etiquetas en una nueva página (opcional, si hay varios) */
                /* En impresión, el padding del contenedor se traduce en los márgenes de la página */
                padding: 0 0 0 0; /* Sólo el margen superior e izquierdo deseado, sin el resto */
            }

            .etiqueta {
                border: 0px solid #eee;
            }
			 
        }
		
		JsBarcode("#barcode1", "Hi!", {
		  fontSize: 40,
		  background: "#4b8b7f",
		  lineColor: "#ffffff",
		  
		});
    </style>
</head>

<script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.5/dist/JsBarcode.all.min.js"></script>

<body>
    <div class="etiquetas-container">
        <%entro = false
		 
		while not rs.eof
			entro = true 
			linea = left(rs("codSeg") & " - " & rs("Guia_Numero") & rs("Guia_Codigo")  ,30) 'rs("codSeg")
			
			
			blanco = ""
			principal = " P:" & right(replace(rs("tipoEn"),"pack",""),2)
			nombre = left(ucase(rs("d_nombre")),26)
			
			for i=len(nombre) to 26
				blanco=blanco & "&nbsp;"
			next
			principal = nombre & blanco & principal
			
			blanco = ""
			
			provincia = rs("dir_provincia")
			if instr(ucase(provincia),"CIUDAD AUT") = 1 then provincia = "CABA"
		 
			dir_ciudad = rs("dir_ciudad")
			if instr(ucase(dir_ciudad),"CIUDAD AUT") = 1 then dir_ciudad = "CABA" 
			if instr(ucase(dir_ciudad),"CAPITAL FE") = 1 then dir_ciudad = "CABA" 
			
			primeraLinea = ucase(rs("d_nombre"))
			segundaLinea = " P:" & right(replace(rs("tipoEn"),"pack",""),3)
			
			tercerLinea = ucase(rs("dir_codigpostal") & " " & provincia)& " " & "ARG"
			 
			%>
			<div class="etiqueta">				 
				<%'=principal%>
				<div style="width: 85%;display: flex;">
				  <div style="width: 90%; text-align: left;">
					<%=left(primeraLinea,22)%>
				  </div>
				  <div style="width: 10%; text-align: right;">
					<%=segundaLinea%>
				  </div>
				</div>
				<br />				
				<%=left(ucase(rs("dir_calle") & " " & rs("dir_numero")  & " " & rs("dir_piso")& " " & dir_ciudad ),30)%><br />
				<%=left(ucase(rs("dir_barrio") & "-" ),30)%><br />
				<div style="width: 85%;display: flex;">
				  <div style="width: 90%; text-align: left;">
					<%=left(tercerLinea,24)%>
				  </div>
				  <div style="width: 10%; text-align: right;">
					PSP830
				  </div>
				</div>
				<br /> 
				 
				<canvas id="codigo_<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>" style="width:100px; height:30px"></canvas><br />
				&nbsp;&nbsp;&nbsp;&nbsp;<%=linea%> 
			</div>
			<% 
			rs.movenext
		wend
		%>
    </div>
</body>
</html>

<%if barras = "CB" then
	if entro then%>
		<script>
		<%rs.movefirst
		while not rs.eof%>
			 
			JsBarcode("#codigo_<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>", "<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>", {
			  format: "CODE128",
				format: "CODE128",
                displayValue: false,
                fontSize: 18,       // Tamaño de la fuente del valor numérico
                height: 100,        // Establece la altura del código de barras a 100px
                width: 2.5,         // Ajusta el ancho de cada barra individual. Puede requerir un poco de prueba y error para lograr el ancho total deseado (202px)
                margin: 5  	 
			})
			<%rs.movenext
		wend%>
	 
		</script>
	<%end if		
			   
end if%>
<% 
 
set rs = nothing
set conn = nothing
%>
 


 

