<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String nombreCliente = (String) request.getAttribute("nombreCliente");
    String telefono = (String) request.getAttribute("telefono");
    String ciudadOrigen = (String) request.getAttribute("ciudadOrigen");
    String ciudadDestino = (String) request.getAttribute("ciudadDestino");
    String tipoServicio = (String) request.getAttribute("tipoServicio");
    Double valorEstimado = (Double) request.getAttribute("valorEstimado");
    String correo = (String) request.getAttribute("correo");
    String tipoInmuebleOrigen = (String) request.getAttribute("tipoInmuebleOrigen");
    Integer pisoOrigen = (Integer) request.getAttribute("pisoOrigen");
    String tipoInmuebleDestino = (String) request.getAttribute("tipoInmuebleDestino");
    Integer pisoDestino = (Integer) request.getAttribute("pisoDestino");
    String ascensor = (String) request.getAttribute("ascensor");
    Integer habitaciones = (Integer) request.getAttribute("habitaciones");
    String electrodomesticos = (String) request.getAttribute("electrodomesticos");
    String embalaje = (String) request.getAttribute("embalaje");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado Cotización</title>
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
                <h3 class="mb-0">Resumen de Cotización</h3>
            </div>

            <div class="card-body">
                <p><strong>Cliente:</strong> <%= nombreCliente %></p>
                <p><strong>Teléfono:</strong> <%= telefono %></p>
                <p><strong>Ciudad Origen:</strong> <%= ciudadOrigen %></p>
                <p><strong>Ciudad Destino:</strong> <%= ciudadDestino %></p>
                <p><strong>Tipo de Servicio:</strong> <%= tipoServicio %></p>
                <p><strong>Valor Estimado:</strong> $ <%= String.format("%,.0f", valorEstimado) %></p>
                <p><strong>Correo:</strong> <%= correo %></p>
                <p><strong>Tipo inmueble origen:</strong> <%= tipoInmuebleOrigen %></p>
                <p><strong>Piso origen:</strong> <%= pisoOrigen %></p>
                <p><strong>Tipo inmueble destino:</strong> <%= tipoInmuebleDestino %></p>
                <p><strong>Piso destino:</strong> <%= pisoDestino %></p>
                <p><strong>Ascensor:</strong> <%= ascensor %></p>
                <p><strong>Habitaciones:</strong> <%= habitaciones %></p>
                <p><strong>Electrodomésticos grandes:</strong> <%= electrodomesticos %></p>
                <p><strong>Servicio de embalaje:</strong> <%= embalaje %></p>

                <div class="d-flex gap-2 mt-4">
                    <button onclick="window.print()" class="btn btn-danger">Imprimir Cotización</button>
                    <a href="cotizar.jsp" class="btn btn-secondary">Nueva Cotización</a>
                </div>
            </div>
        </div>
    </div>

</body>
</html>