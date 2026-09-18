<!-- #include file="includes/conn.asp" -->

<!DOCTYPE html>
<html>
<title>Datatable Demo1 | CoderExample</title>
<head>
    <link href="//maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdn.datatables.net/1.10.16/css/dataTables.bootstrap.min.css" rel="stylesheet"/>

    <!-- scripts -->

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js" integrity="sha384-Tc5IQib027qvyjSMfHjOMaLkfuWVxZxUPnCJA7l2mCWNIpG9mGCD8wGNIcPD7Txa" crossorigin="anonymous"></script>

    <script type="text/javascript" src="https://cdn.datatables.net/r/dt/dt-1.10.9/datatables.min.js"></script>

    <script type="text/javascript" charset="utf8"
            src="https://cdn.datatables.net/1.10.16/js/jquery.dataTables.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/1.10.16/js/dataTables.bootstrap.min.js"></script>
    <script>
        $(document).ready(function () {
            var dataTable = $('#employee-grid').dataTable({
                
                //Opcional, se usa para ocultar columna/s
                //En caso de usarse se deben pasar la cantidad total de columnas
                "columns": [
                { "visible": false },
                { "visible": true },
                { "visible": true },
                { "visible": true },
                { "visible": true }
                ],
                //

                "displayLength": 5,
                "lengthMenu": [[10, 20, 25, 50, -1], [10, 20, 25, 50, 'All']],
                "responsive": true,
                "processing": true,
                "serverSide": true,
                "ajax": {
                    url: "ASP/TBL_Cupones_XHR.asp", // json datasource
                    //data: {action: 'getEMP2'},
                    type: 'post'  // method  , by default get
                },
                error: function () {  // error handling
                    $(".employee-grid-error").html("");
                    $("#employee-grid").append('<tbody class="employee-grid-error"><tr><th colspan="3">No data found in the server</th></tr></tbody>');
                    $("#employee-grid_processing").css("display", "none");
                }
            });
        })
        ;
    </script>
</head>
<body>
<div class="container">
    <div class="header"><h1>Server side DataTable demo in Php,Mysql and Ajax </h1></div>
    <div class="container">
        <table id="employee-grid" class="table table-striped table-bordered" style="width:100%">
            <thead>
            <tr>
                <th>ID</th>
                <th>Codigo</th>
                <th>Descripcion</th>
                <th>Porcentaje</th>
                <th>Usado</th>
            </tr>
            </thead>
        </table>
    </div>
</div>
</body>
</html>