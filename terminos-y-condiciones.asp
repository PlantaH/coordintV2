<%pagename="terminos"%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

    <head>

        <!-- head -->
        <!-- #include file="home/includes/head.asp" -->

    </head>

    <body data-spy="scroll" data-target=".navbar-fixed-top">

        <!-- header -->
        <!-- #include file="home/includes/header.asp" -->

        <!--SERVICE SECTION-->
        <section class="wrapper-page">
            <div class="container">
                <div class="row text-center">
                    <div class="col-md-12">
                        <h1>Términos y condiciones</h1>
                    </div>
                </div>

                <div class="row pad-top home">

                    <div class="col-md-12">
                        <div class="service-item">

                            <%set rsTer = conn.execute("select * from terminoscondiciones")
                            if not rsTer.eof then

                                response.write rsTer("Terminos")
                                
                            end if%>

                        </div>
                    </div>

                </div>

            </div>

        </section>  
        <!--END SERVICIOS SECTION-->

        <!-- footer -->
        <!-- #include file="home/includes/footer.asp" -->
        
    </body>

</html>