<!-- #include file="../includes/conn.asp" -->
<%
rNombre = FixToXHTML(request("rNombre"))
rApellido = FixToXHTML(request("rApellido"))
rUsuario = FixToXHTML(request("rUsuario"))
rClave = FixToXHTML(request("rClave"))
rIdioma = request("rIdioma")

Espanol = false
if rIdioma="0" or rIdioma="" then Espanol = true
%>
<div id="RSS">
	<style type="text/css">
	.rss_bodyMail{
		width:534px;   	
	}
	.rss_infoEnvio{
		text-align:right;
		padding:6px;
		vertical-align:bottom;
		font:normal 10px Verdana, Arial, Helvetica, sans-serif;
		color:#999;
	}
	.rss_infoEnvio strong{
		font-size:11px;
		color:#1B7A8E;
	}
	.rss_textEmp{
		vertical-align:bottom;
	}
	.rss_h5Emp {
		font:normal 14px/17px Arial, Helvetica, sans-serif;
		padding:8px 0;
		margin:0;
		color: #689299;
	}
	.rss_pEmp {
		color:#777;
		font:normal 12px/16px Arial, Helvetica, sans-serif;
		padding:0 0 10px 0;
		margin:0;
	}
	.rss_textEmp a{
		text-decoration:none;
		color:#369;
	}
	.rss_textEmp a:hover{
		text-decoration:underline;
		color:#b33;
	}
	
	.rss_body{
		background:#fff;	
		padding:0 9px;		
	}
	.rss_desc{
		padding:0 10px 10px 10px;
		border-left:1px solid #EBE9ED;
		border-right:1px solid #EBE9ED;
	}
	.rss_form{	
		background:#F8F7F9;
		padding:10px;
	}
	.rss_nombre{
		padding:7px 0;
		font:bold 13px Tahoma, Arial, sans-serif;
		color: #689299;
	}
	.rss_acceso{
		padding:6px;
		font:normal 11px Tahoma, Arial, sans-serif;
		color:#444;
		background:#fff;
		line-height:18px;
	}
	</style>
    <table cellspacing="0" cellpadding="0" class="rss_bodyMail" align="center">
        <tr>
            <td style="padding-bottom:5px;">
				<table width="100%" cellpadding="0" cellspacing="0">
                    <tr>
                        <td><a href="http://<%=Application("Dominio")%>" target="_blank"><img src="<%=Application("pathImagenes")%>/dist/img/logo-hotelypago-interno.png" border="0" alt="<%=Application("Dominio")%>" /></a></td>
                        <td class="rss_infoEnvio"><%=FechaHoy() & ", " & FormatDateTime(now(),vbshorttime)%></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td><img src="<%=Application("pathImagenes")%>/winemailprint/imgolvido/mail_top.jpg" alt="" /></td>
        </tr>
        <tr>
            <td class="rss_body">
                <div class="rss_desc">                                
                    <table cellpadding="0" cellspacing="0" width="100%">
                        <tr>
                            <td><!--<img src="<%'=Application("pathImagenes")%>/winemailprint/imgolvido/mail_t_olv.gif" alt="" />--></td>
                        </tr>
                        <tr>
                        	<td class="rss_form">
                            	<table cellpadding="0" cellspacing="0" width="100%">
                                	<tr>
                                        <td class="rss_nombre" colspan="2"><%=rNombre & "&nbsp;" & rApellido%>,&nbsp;<%if Espanol then%>Gracias por activar su cuenta!<%else%>Obrigado por ativar sua conta!<%end if%></td>
                                    </tr>
									
									<tr>
                                        <td class="rss_nombre" colspan="2">Datos de la cuenta</td>
                                    </tr>
                                	<tr>
                                        <td class="rss_acceso">                                            
											Usuario: <strong><%=rUsuario%></strong><br />
                                            Clave: <strong><%=rClave%></strong>                                            											
                                        </td>
                                        <td width="80" align="right"><a href="<%=Application("Dominio")%>" target="_blank"><img src="<%=Application("pathImagenes")%>/winemailprint/imgolvido/mail_sub_ingresar.jpg" border="0" alt="" /></a></td>
                                    </tr>									
                                </table>
                            </td>
                        </tr>                                            
                    </table>                       
                </div>
            </td>
        </tr>        
        <tr>
            <td>
				<table width="100%" cellspacing="6">
                    <tr>
                        <td>						
							<h5 class="rss_h5Emp"><strong>HotelyPago.com</strong> </h5>							
						</td> 
                    </tr>					
                </table>
            </td>
        </tr>
    </table>
</div>