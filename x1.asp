

<%
Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open

infoid =  "INFOLESS01"
barras = "CB"


set rs = conn.execute("SELECT * ,Guia_Numero as guia,campo5 + ' ' + campo6 as dire1,campo8 + ' '+ d_map_ad_cityname as dire2 FROM  Solicitudes_API s  where s.exportado=0 and s.ConProblema=0 and campo1='" & infoid & "'")

if rs.eof then response.end
 
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title></title>
    <style>
        /* Estilos generales para la página de impresión */
        body {
            font-family: sans-serif;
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
            column-gap: 0.10cm;
            /* Espaciado entre filas (vertical) */
            row-gap: 5.1cm;
            /* *** AJUSTE DE MÁRGENES AQUÍ *** */
            /* top | right | bottom | left */
            padding: 0 0 0 0; /* Margen superior e izquierdo de 0.5cm, el resto es de 1cm por si acaso */
            background-color: #fff; /* Fondo blanco para las etiquetas */
            box-shadow: 0 0 0 rgba(0, 0, 0, 0); /* Sombra suave para visualización */
        }

        /* Estilos individuales para cada etiqueta */
        .etiqueta {
            width: 5cm;
            height: 2.5cm;
            border: 0px solid #ccc; /* Borde sutil para visualizar cada etiqueta */
            display: flex;
            flex-direction: column;
            justify-content: space-around;
            align-items: flex-start; /* Alinea el texto a la izquierda dentro de la etiqueta */
            overflow: hidden;
            box-sizing: border-box;
            font-size: 0.55em; /* Tamaño de fuente ajustado para 6 líneas */
            line-height: 1; /* Espaciado entre líneas más compacto */
            text-align: left;
            padding: 0.1cm 0.2cm ; /* Pequeño padding interno para el contenido, más pequeño arriba/abajo */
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
    </style>
</head>

<script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.0/dist/JsBarcode.all.min.js"></script>

<body>
    <div class="etiquetas-container">
        <%entro = false
		for i=1 to 1
		while not rs.eof
			entro = true%>
			<div class="etiqueta">
				X1-<%=i%>-<%=rs("d_nombre")%><br />
				<%=rs("dire1")%><br />
				123456789012345678901234567890<br /> 
				<!--<img id="codigo_<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>"/> 
				<%=rs("guia")%>-<%=infoid%>-->
				<center><img   src='https://barcode.tec-it.com/barcode.ashx?data=<%=rs("Guia_Numero")%><%=rs("Guia_Codigo")%>&code=Code128&translate-esc=on' height="50px"   />	</center>
				 
			</div>
			
			 
			<%rs.movenext
		wend
		rs.movefirst
		next
		%>
		

    </div>
</body>
</html>

<% 
 
set rs = nothing
set conn = nothing
%>
 