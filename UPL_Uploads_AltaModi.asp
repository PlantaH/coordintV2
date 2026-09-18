<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Carga de CSV a SQL Server</title>
</head>
<body>
    <h2>Subir archivo CSV de Envíos</h2>
    <form action="UPL_Uploads_AltaModi_Upload.asp" method="post" enctype="multipart/form-data">
        <input type="file" name="fileCSV" accept=".csv" required />
        <button type="submit">Procesar e Insertar</button>
    </form>
</body>
</html>