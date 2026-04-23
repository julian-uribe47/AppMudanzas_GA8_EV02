<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nuevo Servicio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-light">

    <div class="header">
        <div class="header-content">
            <div style="background-color: white; padding: 6px 10px; border-radius: 8px; display: inline-block;">
                <a href="${pageContext.request.contextPath}/index.jsp">
    <img src="${pageContext.request.contextPath}/img/logo.png" class="logo">
</a>
            </div>
            <span>App Cotizaciones - Mudanzas</span>
        </div>
    </div>

    <div class="container py-5 d-flex justify-content-center">
        <div class="card shadow" style="width: 100%; max-width: 650px;">
            <div class="card-header text-white" style="background-color: #dc3545;">
                <h3 class="mb-0">Registrar Nuevo Servicio</h3>
            </div>

            <div class="card-body">
                <form action="ServicioServlet" method="post">
                    <input type="hidden" name="accion" value="guardar">

                    <div class="mb-3">
                        <label class="form-label">ID Cotización</label>
                        <input type="number" name="idCotizacion" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Fecha del Servicio</label>
                        <input type="date" name="fechaServicio" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Dirección Origen</label>
                        <input type="text" name="direccionOrigen" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Dirección Destino</label>
                        <input type="text" name="direccionDestino" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Estado del Servicio</label>
                        <select name="estadoServicio" class="form-control" required>
                            <option value="Programado">Programado</option>
                            <option value="En proceso">En proceso</option>
                            <option value="Finalizado">Finalizado</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Observaciones</label>
                        <textarea name="observaciones" class="form-control" rows="3"></textarea>
                    </div>

                    <div class="d-flex gap-2 mt-3">
                        <button type="submit" class="btn btn-danger">Guardar Servicio</button>
                        <a href="ServicioServlet?accion=listar" class="btn btn-secondary">Cancelar</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</body>
</html>
