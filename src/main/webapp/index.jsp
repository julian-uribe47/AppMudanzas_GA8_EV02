<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inicio - App Mudanzas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-light">

    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <div style="background-color: white; padding: 6px 10px; border-radius: 8px;">
                <a href="${pageContext.request.contextPath}/index.jsp">
    <img src="${pageContext.request.contextPath}/img/logo.png" class="logo">
</a>
            </div>
            <span>App Cotizaciones - Mudanzas</span>
        </div>
    </div>

    <!-- Contenido -->
    <div class="container py-5 text-center">

        <h1 class="mb-4 fw-bold">Bienvenido</h1>
        <p class="mb-5">Solicita tu cotización de mudanza de manera rápida y sencilla.</p>

        <div class="row justify-content-center g-4">

            <!-- Cliente -->
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h3>Cotizar Mudanza</h3>
                    <p>Calcula el valor estimado de tu mudanza</p>
                    <a href="cotizar.jsp" class="btn btn-danger">Cotizar ahora</a>
                </div>
            </div>

            <!-- Admin -->
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h3>Administrador</h3>
                    <p>Accede al panel de gestión del sistema</p>
                    <a href="login.jsp" class="btn btn-secondary">Ingresar</a>
                </div>
            </div>

        </div>

    </div>

</body>
</html>