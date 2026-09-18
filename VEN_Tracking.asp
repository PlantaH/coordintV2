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
<!-- #include file="API/post.asp" -->
<%
Function noErrorSQL(str)
    noErrorSQL = Replace(Trim(str), "'", "''")
End Function

Set conn = Server.CreateObject("ADODB.Connection")
conn.ConnectionString = Application("String")
conn.open


if request("BOTON_ENVIAR")<>"" then
	if  request("BOTON_ENVIAR") = "ENVIAR ESTADO ENTREGADO"  then
		 
			set rEnv = conn.execute("select codSeg_Empresar,isnull(EntregaRecepcion,'') + ' ' + isnull(EntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI from Solicitudes where ID="  & request("SolicitudID"))
			if not rEnv.eof then
				apiRes = Servicio_Entrega(rEnv("codSeg_Empresar"),rEnv("Comentarios"),rEnv("FechaAPI"))
				apiRes = apiRes & "-OK"
			end if
		 
		set rEnv = nothing
	end if

	if  request("BOTON_ENVIAR") = "ENVIAR ESTADO NO ENTREGADO"   then
		 	 
			set rEnv = conn.execute("select codSeg_Empresar, isnull(NoEntregaComentarios,'') as Comentarios ,isnull(STUFF(CONVERT(VARCHAR(50),FechaEntrega, 127) ,20,4,''),CONVERT(VARCHAR(50),FechaEntrega,127)) as FechaAPI,NoEntregaMotivo from Solicitudes where ID="  & request("SolicitudID"))
			if not rEnv.eof then
			
				apiRes = Servicio_NO_Entrega(rEnv("codSeg_Empresar"),rEnv("Comentarios"),rEnv("FechaAPI"),rEnv("NoEntregaMotivo")) 
				apiRes = apiRes & "-NO"
				 
			end if
		 
		set rEnv = nothing
	end if
end if 


'Set connLog = Server.CreateObject("ADODB.Connection")
'connLog.ConnectionString ="Provider=SQLOLEDB; Data Source=WIN-8R8JE5HR53D\BART; Initial Catalog=ServicioInmediato_BACK; User ID=EnviosDonevi; Password=Donevi123321"  
'connLog.open

codseg_Empresar = "" 



sSql = "select s.id as SolicitudID, es.id, es.Estado, convert(varchar(12), sl.fecha,103) + ' ' + convert(varchar(12), sl.fecha,114) as fecha,s.codseg_Empresar from Solicitudes s " &_
"inner join solicitudes_log sl on sl.solicitudId=s.id " &_
"inner join Estados es on es.id=sl.Estadoid " &_
"where s.codseg_Empresar='" & noErrorSQL(request("codseg")) & "' order by sl.fecha"
set rs = conn.execute(sSql)

if session("UsuarioID") = 1149  then
filtroPorLog = "Track guia: " & noErrorSQL(request("codseg"))
conn.execute("insert into LogAccesoNaranja(usuarioid,request) values(" & session("UsuarioID") & ",'" & left(filtroPorLog,500) & "')")
end if
 
SolicitudID = rs("SolicitudID")
%>
<div class="col-xl-4">
    <div class="card">
        <div class="card-body">
            <h4 class="header-title mb-4">Servicio: <%=request("codSeg")%></h4>
            <ul class="list-unstyled activity-wid mb-0">
                
				<%while not rs.eof
				codseg_Empresar = rs("codseg_Empresar")%>
				<li class="activity-list activity-border">
					
					<%if rs("ID")=1 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-shopping-cart font-size-16"></i>
                        </span>
                    </div>
					<%elseif rs("ID")=2 or rs("ID")=7 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-pencil font-size-16"></i>
                        </span>
                    </div>
					<%elseif rs("ID")=3 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-motorcycle font-size-16"></i>
                        </span>
                    </div>
					<%elseif rs("ID")=4 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-check font-size-16"></i>
                        </span>
                    </div>
					<%elseif rs("ID")=5 or  rs("ID")=6 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-times font-size-16"></i>
                        </span>
                    </div>
					<%elseif rs("ID")=8 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-building-o font-size-16"></i>
                        </span>
                    </div>
					<%elseif rs("ID")=9 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-check-square-o font-size-16"></i>
                        </span>
                    </div> 
					<%elseif rs("ID")=10 then%>
					<div class="activity-icon avatar-sm">
                        <span class="avatar-title bg-soft-primary text-primary rounded-circle">
                            <i class="fa fa-archive font-size-16"></i>
                        </span>
                    </div>
					<%end if%>
                    <div class="media">
                        <div class="me-3">
                            <h5 class="font-size-15 mb-1"><%=rs("estado")%></h5> 
                        </div>

                        <div class="media-body">
                            <div class="text-end d-none d-md-block">
                                <p class="text-muted font-size-13 mt-2 pt-1 mb-0"><i class="fa fa-calendar font-size-15 text-primary"></i>
                                    <%=rs("fecha")%></p>
                            </div>
                        </div>

                    </div>
                </li>
				<%rs.movenext
				wend%>
                    


            </ul>

        </div>
    </div>
</div>

<%if codseg_Empresar<>"" and session("Cliente_Master") then
	set rs = conn.execute("select top 10 * from t_API_Log where internalCode='" & codseg_Empresar & "' order by FechaControl desc")%>

	<form name="frm" method="POST" action="https://nhz.com.ar/si/tracking/<%=request("codSeg")%>/">
		<input type="hidden" id="SolicitudID" name="SolicitudID" value="<%=SolicitudID%>" />
		<input type="submit" name="BOTON_ENVIAR" value="ENVIAR ESTADO ENTREGADO" /> <input type="submit" name="BOTON_ENVIAR" value="ENVIAR ESTADO NO ENTREGADO" />
	</form>
	
	<div class="col-xl-12">
		<div class="card">
			<div class="card-body">
				  
					
					<%while not rs.eof%>
						<div class="row">
							<div class="col-12">Fecha envio API: <%=rs("fechaControl")%></div>
						</div>	 
					  
						<div class="row">
							<div class="col-6">
								<textarea cols="80" rows="10"><%=rs("request")%></textarea>
							</div>
							<div class="col-6">
								<textarea cols="50" rows="10"><%=rs("response")%></textarea>
							</div>
						 </div>
						<%rs.movenext
					wend%>
						


				

			</div>
		</div>
	</div>
	 

<%end if
conn.close
Set conn = nothing

'connLog.close
'Set connLog = nothing
%>