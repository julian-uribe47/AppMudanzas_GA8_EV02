<%@page import="java.util.List"%>
<%@page import="com.appmudanzas.modelo.Servicio"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    List<Servicio> listaServicios = (List<Servicio>) request.getAttribute("listaServicios");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Listado de Servicios</title>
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
            <h1 class="fw-bold">Listado de Servicios</h1>
            <a href="ClienteServlet?accion=nuevo" class="btn btn-danger shadow-sm">
                + Nuevo Servicio
            </a>
        </div>

        <div class="card shadow">
            <div class="card-body">
                <table class="table table-striped table-hover align-middle">
                    <thead>
                        <tr>
                            <th>ID Servicio</th>
                            <th>ID Cotización</th>
                            <th>Fecha Servicio</th>
                            <th>Dirección Origen</th>
                            <th>Dirección Destino</th>
                            <th>Estado</th>
                            <th>Observaciones</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        if (listaServicios != null && !listaServicios.isEmpty()) {
                            for (Servicio servicio : listaServicios) {
                    %>
                        <tr>
                            <td><%= servicio.getIdServicio() %></td>
                            <td><%= servicio.getIdCotizacion() %></td>
                            <td><%= servicio.getFechaServicio() %></td>
                            <td><%= servicio.getDireccionOrigen() %></td>
                            <td><%= servicio.getDireccionDestino() %></td>
                            <td><%= servicio.getEstadoServicio() %></td>
                            <td><%= servicio.getObservaciones() %></td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="7" class="text-center">No hay servicios registrados.</td>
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
