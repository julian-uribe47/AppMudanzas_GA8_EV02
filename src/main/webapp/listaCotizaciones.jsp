<%@page import="java.util.List"%>
<%@page import="com.appmudanzas.modelo.Cotizacion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    List<Cotizacion> listaCotizaciones = (List<Cotizacion>) request.getAttribute("listaCotizaciones");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Listado de Cotizaciones</title>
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

    <div class="container py-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1 class="fw-bold">Listado de Cotizaciones</h1>
            <a href="ClienteServlet?accion=nuevo" class="btn btn-danger shadow-sm">
                + Nueva Cotización
            </a>
        </div>

        <div class="card shadow">
            <div class="card-body">
                <table class="table table-striped table-hover align-middle">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>ID Cliente</th>
                            <th>Ciudad Origen</th>
                            <th>Ciudad Destino</th>
                            <th>Tipo Servicio</th>
                            <th>Fecha</th>
                            <th>Valor Estimado</th>
                            <th>Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        if (listaCotizaciones != null && !listaCotizaciones.isEmpty()) {
                            for (Cotizacion cotizacion : listaCotizaciones) {
                    %>
                        <tr>
                            <td><%= cotizacion.getIdCotizacion() %></td>
                            <td><%= cotizacion.getIdCliente() %></td>
                            <td><%= cotizacion.getCiudadOrigen() %></td>
                            <td><%= cotizacion.getCiudadDestino() %></td>
                            <td><%= cotizacion.getTipoServicio() %></td>
                            <td><%= cotizacion.getFechaCotizacion() %></td>
                            <td><%= cotizacion.getValorEstimado() %></td>
                            <td><%= cotizacion.getEstado() %></td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="8" class="text-center">No hay cotizaciones registradas.</td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>

                <div class="mt-3 d-flex gap-2">
    <a href="panelAdmin.jsp" class="btn btn-danger shadow-sm">Volver al panel</a>
    <a href="index.jsp" class="btn btn-secondary shadow-sm">Volver al inicio</a>
</div>
            </div>
        </div>
    </div>

</body>
</html>
