<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nueva Cotización</title>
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
        <div class="card shadow" style="width: 100%; max-width: 600px;">
            <div class="card-header text-white" style="background-color: #dc3545;">
                <h3 class="mb-0">Registrar Nueva Cotización</h3>
            </div>

            <div class="card-body">
                <form action="CotizacionServlet" method="post">
                    <input type="hidden" name="accion" value="guardar">

                    <div class="mb-3">
                        <label class="form-label">ID Cliente</label>
                        <input type="number" name="idCliente" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Ciudad Origen</label>
                        <input type="text" name="ciudadOrigen" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Ciudad Destino</label>
                        <input type="text" name="ciudadDestino" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Tipo de Servicio</label>
                        <select name="tipoServicio" class="form-control" required>
                            <option value="">Seleccione</option>
                            <option value="Mudanza local">Mudanza local</option>
                            <option value="Mudanza nacional">Mudanza nacional</option>
                            <option value="Mudanza compartida">Mudanza compartida</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Fecha de Cotización</label>
                        <input type="date" name="fechaCotizacion" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Valor Estimado</label>
                        <input type="number" step="0.01" name="valorEstimado" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Estado</label>
                        <select name="estado" class="form-control" required>
                            <option value="Pendiente">Pendiente</option>
                            <option value="Aprobada">Aprobada</option>
                            <option value="Rechazada">Rechazada</option>
                        </select>
                    </div>

                    <div class="d-flex gap-2 mt-3">
                        <button type="submit" class="btn btn-danger">Guardar Cotización</button>
                        <a href="CotizacionServlet?accion=listar" class="btn btn-secondary">Cancelar</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</body>
</html>
