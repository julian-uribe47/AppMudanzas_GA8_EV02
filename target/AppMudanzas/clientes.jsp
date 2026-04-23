<%@page import="java.util.List"%>
<%@page import="com.appmudanzas.modelo.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    List<Cliente> listaClientes = (List<Cliente>) request.getAttribute("listaClientes");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Listado de Clientes</title>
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
    <div class="container">
    <div class="card">

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="fw-bold">Listado de Clientes</h1>
        <a href="ClienteServlet?accion=nuevo" class="btn btn-danger shadow-sm">
    + Nuevo Cliente
</a>
    </div>

    <div class="card shadow">
        <div class="card-body">
            <%
String mensaje = request.getParameter("mensaje");
if (mensaje != null) {
%>
    <div class="alert alert-success">
        <%= mensaje %>
    </div>
<%
}
%>
            <table class="table table-striped table-hover align-middle">
                <thead class="table-primary">
                    <tr>
                        <th>ID</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Dirección</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if (listaClientes != null && !listaClientes.isEmpty()) {
                        for (Cliente cliente : listaClientes) {
                %>
                    <tr>
                        <td><%= cliente.getIdCliente() %></td>
                        <td><%= cliente.getNombres() %></td>
                        <td><%= cliente.getApellidos() %></td>
                        <td><%= cliente.getTelefono() %></td>
                        <td><%= cliente.getCorreo() %></td>
                        <td><%= cliente.getDireccion() %></td>
                        <td class="text-center">
                            <a href="ClienteServlet?accion=editar&id=<%= cliente.getIdCliente() %>" class="btn btn-warning btn-sm">Editar</a>
                            <a href="ClienteServlet?accion=eliminar&id=<%= cliente.getIdCliente() %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('¿Desea eliminar este cliente?');">Eliminar</a>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="7" class="text-center">No hay clientes registrados.</td>
                    </tr>
                <%
                    }
                %>
                
                </tbody>
            </table>
        </div>
    </div>

    <div class="mt-3 d-flex gap-2">
    <a href="panelAdmin.jsp" class="btn btn-danger shadow-sm">Volver al panel</a>
    <a href="index.jsp" class="btn btn-secondary shadow-sm">Volver al inicio</a>
</div>
</div>
 </div>
</div>
</body>
</html>