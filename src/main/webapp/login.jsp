<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - App Mudanzas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">

    <div class="card p-4 shadow" style="width: 100%; max-width: 400px;">

        <div class="text-center mb-3">
            <a href="${pageContext.request.contextPath}/index.jsp">
    <img src="${pageContext.request.contextPath}/img/logo.png" class="logo">
</a>
            <h3 class="fw-bold">Iniciar Sesión</h3>
        </div>

        <form action="LoginServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Correo</label>
                <input type="email" name="correo" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Contraseña</label>
                <input type="password" name="clave" class="form-control" required>
            </div>

            <% 
                String error = request.getParameter("error");
                if (error != null) {
            %>
                <div class="alert alert-danger text-center">
                    Correo o contraseña incorrectos
                </div>
            <% } %>

            <button type="submit" class="btn btn-danger w-100">Ingresar</button>

        </form>

    </div>

</body>
</html>
