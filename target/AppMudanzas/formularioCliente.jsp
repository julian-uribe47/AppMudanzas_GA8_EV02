<%@page import="com.appmudanzas.modelo.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Cliente cliente = (Cliente) request.getAttribute("cliente");
    boolean editar = (cliente != null);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= editar ? "Editar Cliente" : "Nuevo Cliente" %></title>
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
        <div class="card shadow" style="width: 100%; max-width: 500px;">
            <div class="card-header text-white" style="background-color: #dc3545;">
                <h3 class="mb-0"><%= editar ? "Editar Cliente" : "Registrar Nuevo Cliente" %></h3>
            </div>

            <div class="card-body">
                <form action="ClienteServlet" method="post">
                    <input type="hidden" name="accion" value="<%= editar ? "actualizar" : "guardar" %>">

                    <% if (editar) { %>
                        <input type="hidden" name="idCliente" value="<%= cliente.getIdCliente() %>">
                    <% } %>

                    <div class="mb-3">
                        <label class="form-label">Nombres</label>
                        <input type="text" name="nombres" class="form-control" required
                               value="<%= editar ? cliente.getNombres() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Apellidos</label>
                        <input type="text" name="apellidos" class="form-control" required
                               value="<%= editar ? cliente.getApellidos() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Teléfono</label>
                        <input type="text" name="telefono" class="form-control" required
                               value="<%= editar ? cliente.getTelefono() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Correo</label>
                        <input type="email" name="correo" class="form-control" required
                               value="<%= editar ? cliente.getCorreo() : "" %>">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Dirección</label>
                        <input type="text" name="direccion" class="form-control" required
                               value="<%= editar ? cliente.getDireccion() : "" %>">
                    </div>

                    <div class="d-flex gap-2 mt-3">
    <button type="submit" class="btn btn-danger">
        <%= editar ? "Actualizar Cliente" : "Guardar Cliente" %>
    </button>

    <a href="ClienteServlet?accion=listar" class="btn btn-secondary">
        Cancelar
    </a>
</div>
                </form>
            </div>
        </div>
    </div>

</body>
</html>