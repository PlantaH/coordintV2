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
 
<!-- include file="API/post.asp" -->
		 
<%
Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open
 


sSql = "select *,'EVE-' + right(convert(varchar(10),100000 + s.id),5) as codigoID, " &_
"convert(varchar,fechacontrol,113) as fechaadmisionMos ,"  &_
"convert(varchar,fechaentramite,113) as fechaentramiteMos ,"  &_
"convert(varchar,fechaasignado,113) as fechaasignadoMos ,"  &_
"convert(varchar,fecharetiro,113) as fecharetiroMos ,"  &_
"convert(varchar,fechaentrega,113) as fechaentregaMos ," &_
"convert(varchar,fechahistorico,113) as fechahistoricoMos ,"&_
"convert(varchar,fechaentrega,113) as fechaEntregaMos , convert(varchar,fechaexportado,113)as fechaexportadoMos "&_
"from Solicitudes_Eventuales s  left join Pedido_Estados_NoEntrega pde on s.NoEntregaMotivo = pde.ID " &_
"where s.ID='" & noErrorSQL(request("codseg")) & "' "
set rs = conn.execute(sSql)
   
%>
<div class="col-xl-4">
    <div class="card">
        <div class="card-body">
            <h4 class="header-title mb-4">Servicio: <%=rs("codigoID")%></h4>
            <ul class="list-unstyled activity-wid mb-0">
                
				<%if not rs.eof then%>
					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								<i class="fa fa-shopping-cart font-size-16"></i>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<h5 class="font-size-15 mb-1">Admision</h5> 
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fechaadmisionMos")%></p>
								</div>
							</div>

						</div>
					</li>
					
					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								 <i class="fa fa-pencil font-size-16"></i>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<h5 class="font-size-15 mb-1">Clasificacion</h5> 
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fechaasignadoMos")%></p>
								</div>
							</div>

						</div>
					</li>

					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								 <i class="fa fa-pencil font-size-16"></i>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<h5 class="font-size-15 mb-1">En Tramite</h5> 
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fechaentramiteMos")%></p>
								</div>
							</div>

						</div>
					</li>
					
					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								 <i class="fa fa-motorcycle font-size-16"></i>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<h5 class="font-size-15 mb-1">Retiro</h5> 
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fecharetiroMos")%></p>
								</div>
							</div>

						</div>
					</li>
					
					 
					
					<%if rs("estadoID")= 4 or rs("estadoID")=5 then %> 
					
					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								<%if rs("estadoID")=4 then%><i class="fa fa-check font-size-16"></i><%end if%>
								<%if rs("estadoID")=5 then%><i class="fa fa-times font-size-16"></i><%end if%>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<%if rs("estadoID")=4 then%><h5 class="font-size-15 mb-1">Entregado</h5> <%end if%>
								<%if rs("estadoID")=5 then%><h5 class="font-size-15 mb-1">NO Entregado / <%=rs("motivo")%></h5> <%end if%>
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fechaentregaMos")%></p>
								</div>
							</div>

						</div>
					</li>
					
					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								 <i class="fa fa-building-o font-size-16"></i>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<h5 class="font-size-15 mb-1">Finalizado</h5> 
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fechahistoricoMos")%></p>
								</div>
							</div>

						</div>
					</li>
					
					<li class="activity-list activity-border">
						<div class="activity-icon avatar-sm">
							<span class="avatar-title bg-soft-primary text-primary rounded-circle">
								 <i class="fa fa-archive font-size-16"></i>
							</span>
						</div>
						<div class="media">
							<div class="me-3">
								<h5 class="font-size-15 mb-1">Archivado</h5> 
							</div>

							<div class="media-body">
								<div class="text-end d-none d-md-block">
									<p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
										<%=rs("fechaexportadoMos")%></p>
								</div>
							</div>

						</div>
					</li>
					<%end if%>
					 
				<%end if%>
                    


            </ul>

        </div>
    </div>
</div>
 <%
conn.close
Set conn = nothing
 
%>