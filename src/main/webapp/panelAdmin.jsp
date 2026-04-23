<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("usuarioLogueado") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Panel Principal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-light">

    <div class="header">
        <div class="header-content">
            <div style="background-color: white; padding: 6px 10px; border-radius: 8px;">
                <a href="${pageContext.request.contextPath}/index.jsp">
    <img src="${pageContext.request.contextPath}/img/logo.png" class="logo">
</a>
            </div>
            <span>Panel Administrativo - Mudanzas</span>
        </div>
    </div>

    <div class="container py-5">

        <h1 class="mb-4 fw-bold">Bienvenido al Sistema</h1>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h3>Clientes</h3>
                    <p>Gestión de clientes registrados</p>
                    <a href="ClienteServlet?accion=listar" class="btn btn-danger">Ir a Clientes</a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h3>Cotizaciones</h3>
                    <p>Consultar y gestionar cotizaciones</p>
                    <a href="CotizacionServlet?accion=listar" class="btn btn-danger">Ir a Cotizaciones</a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h3>Servicios</h3>
                    <p>Gestión de servicios de mudanza</p>
                    <a href="ServicioServlet?accion=listar" class="btn btn-danger">Ir a Servicios</a>
                </div>
            </div>

        </div>

        <div class="mt-5 text-center">
            <a href="LogoutServlet" class="btn btn-secondary shadow-sm">Cerrar sesión</a>
        </div>

    </div>

</body>
</html>
