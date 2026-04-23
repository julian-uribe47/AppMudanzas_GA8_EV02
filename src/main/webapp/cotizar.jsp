<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cotizar Mudanza</title>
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
                <h3 class="mb-0">Solicitar Cotización</h3>
            </div>

            <div class="card-body">
                <form action="CotizacionClienteServlet" method="post">

                    <div class="mb-3">
                        <label class="form-label">Nombre completo</label>
                        <input type="text" name="nombreCliente" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Teléfono</label>
                        <input type="text" name="telefono" class="form-control" required>
                    </div>
                    <div class="mb-3">
    <label class="form-label">Correo</label>
    <input type="email" name="correo" class="form-control" required>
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
    <label class="form-label">Tipo de inmueble origen</label>
    <select name="tipoInmuebleOrigen" class="form-control">
        <option>Casa</option>
        <option>Apartamento</option>
    </select>
</div>

<div class="mb-3">
    <label class="form-label">Piso origen</label>
    <input type="number" name="pisoOrigen" class="form-control">
</div>

<div class="mb-3">
    <label class="form-label">Tipo de inmueble destino</label>
    <select name="tipoInmuebleDestino" class="form-control">
        <option>Casa</option>
        <option>Apartamento</option>
    </select>
</div>

<div class="mb-3">
    <label class="form-label">Piso destino</label>
    <input type="number" name="pisoDestino" class="form-control">
</div>

<div class="mb-3">
    <label class="form-label">¿Tiene ascensor?</label>
    <select name="ascensor" class="form-control">
        <option value="Si">Sí</option>
        <option value="No">No</option>
    </select>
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
    <label class="form-label">Cantidad de habitaciones</label>
    <input type="number" name="habitaciones" class="form-control">
</div>

<div class="mb-3">
    <label class="form-label">¿Incluye electrodomésticos grandes?</label>
    <select name="electrodomesticos" class="form-control">
        <option value="Si">Sí</option>
        <option value="No">No</option>
    </select>
</div>

<div class="mb-3">
    <label class="form-label">¿Requiere servicio de embalaje?</label>
    <select name="embalaje" class="form-control">
        <option value="Si">Sí</option>
        <option value="No">No</option>
    </select>
</div>

                    <div class="d-flex gap-2 mt-3">
                        <button type="submit" class="btn btn-danger">Calcular Cotización</button>
                        <a href="login.jsp" class="btn btn-secondary">Volver</a>
                    </div>

                </form>
            </div>
        </div>
    </div>

</body>
</html>