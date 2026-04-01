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
</head>
<body class="bg-light">

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="text-primary">Listado de Clientes</h1>
        <a href="ClienteServlet?accion=nuevo" class="btn btn-success">+ Nuevo Cliente</a>
    </div>

    <div class="card shadow">
        <div class="card-body">
            <table class="table table-bordered table-hover table-striped align-middle">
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

    <a href="index.jsp" class="btn btn-secondary mt-3">Volver al inicio</a>
</div>

</body>
</html>