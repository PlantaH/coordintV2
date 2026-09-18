<!-- #include file="_nohack.asp" -->

<link rel='stylesheet' href='https://cdn.jsdelivr.net/npm/bootstrap@4.5.0/dist/css/bootstrap.min.css'>

<script src='https://cdn.jsdelivr.net/npm/bootstrap@4.5.0/dist/js/bootstrap.bundle.min.js'></script>
<style>
body{
    background-color: #f5f7fa;
    margin-top:20px;
}
.card {
    margin-bottom: 24px;
    -webkit-box-shadow: 0 2px 4px rgb(126 142 177 / 10%);
    box-shadow: 0 2px 4px rgb(126 142 177 / 10%);
}
.card {
    position: relative;
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    -webkit-box-orient: vertical;
    -webkit-box-direction: normal;
    -ms-flex-direction: column;
    flex-direction: column;
    min-width: 0;
    word-wrap: break-word;
    background-color: #fff;
    background-clip: border-box;
    border: 0 solid #eaedf1;
    border-radius: .25rem;
}

.activity-wid {
    margin-left: 16px;
}
.mb-0 {
    margin-bottom: 0!important;
}
.list-unstyled {
    padding-left: 0;
    list-style: none;
}

.activity-wid .activity-list {
    position: relative;
    padding: 0 0 33px 30px;
}

.activity-border:before {
    content: "";
    position: absolute;
    height: 38px;
    border-left: 3px dashed #eaedf1;
    top: 40px;
    left: 0;
}

.activity-wid .activity-list .activity-icon {
    position: absolute;
    left: -20px;
    top: 0;
    z-index: 2;
}
.avatar-sm {
    height: 2.5rem;
    width: 2.5rem;
}

.media {
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    -webkit-box-align: start;
    -ms-flex-align: start;
    align-items: flex-start;
}

.me-3 {
    margin-right: 1rem!important;
}

.font-size-15 {
    font-size: 15px!important;
}

.font-size-14 {
    font-size: 14px!important;
}
.text-muted {
    color: #74788d!important;
}

.text-end {
    text-align: right!important;
}

.font-size-13 {
    font-size: 13px!important;
}

.avatar-title {
    -webkit-box-align: center;
    -ms-flex-align: center;
    align-items: center;
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    height: 100%;
    -webkit-box-pack: center;
    -ms-flex-pack: center;
    justify-content: center;
    width: 100%;
}
.bg-soft-primary {
    background-color: rgba(82,92,229,.25)!important;
}
.bg-soft-success {
    background-color: rgba(35,197,143,.25)!important;
}
</style>
<link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" />

<%

Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


if request.ServerVariables("REQUEST_METHOD")="POST" and request.form("borrarID")<>"" then
	
	conn.execute("delete from Solicitudes where id=" & request("borrarID"))
	response.write "Ok"
	response.end
end if

sSql = "select  guia_numero , Guia_Codigo  from Solicitudes s " &_
"where s.codseg_Empresar='" & noErrorSQL(request("codseg")) & "'"

set rs = conn.execute(sSql)


sSql = "select s.id, es.Estado, convert(varchar(12), s.fechacontrol,103) + ' ' + convert(varchar(12), s.fechacontrol,114) as fecha, s.codseg,s.guia_numero,s.Guia_Codigo from Solicitudes s " &_
"inner join Estados es on es.id=s.Estadoid " &_
"where s.guia_numero='" & noErrorSQL(rs("guia_numero")) & "' and  s.Guia_Codigo='" & noErrorSQL(rs("Guia_Codigo")) & "' order by s.fechacontrol desc"
set rs = conn.execute(sSql)
%>
<div class="col-xl-4">
    <div class="card">
        <div class="card-body">
            <h4 class="header-title mb-4">Servicio: <%=rs("guia_numero")%><%=rs("Guia_Codigo")%></h4>
            <ul class="list-unstyled activity-wid mb-0">
                
				<%while not rs.eof%>
				<li class="activity-list activity-border">
					
					 
                    <div class="media">
						 <div class="me-3">
                            <h5 class="font-size-15 mb-1"><%=rs("codseg")%></h5> 
                        </div>
                        <div class="me-3">
                            <h5 class="font-size-15 mb-1"><%=rs("estado")%></h5> 
                        </div>
						<div class="me-3">
                            <h5 class="font-size-15 mb-1"><%=rs("fecha")%></h5> 
                        </div>
                         
						<div class="me-3">
                            <form action="" method="POST" onsubmit="return validar()">
								<input type="hidden" name="codseg" value="<%=request("codSeg")%>" />
								<input type="hidden" name="borrarID" value="<%=rs("id")%>" />
								<button type="submit" name="Borrar">Borrar</button>
							</form>
                        </div>

                    </div>
                </li>
				<%rs.movenext
				wend%>
                    


            </ul>

        </div>
    </div>
</div>
<script>
function validar(){

	return confirm('Seguro de eliminar?')
}
</script>

<%
conn.close
Set conn = nothing
%>