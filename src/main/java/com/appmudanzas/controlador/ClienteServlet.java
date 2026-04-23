package com.appmudanzas.controlador;

import com.appmudanzas.dao.ClienteDAO;
import com.appmudanzas.modelo.Cliente;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ClienteServlet", urlPatterns = {"/ClienteServlet"})
public class ClienteServlet extends HttpServlet {

    private final ClienteDAO clienteDAO = new ClienteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        procesarSolicitud(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        procesarSolicitud(request, response);
    }

    protected void procesarSolicitud(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null || accion.isEmpty()) {
            accion = "listar";
        }

        switch (accion) {
            case "nuevo":
                request.getRequestDispatcher("formularioCliente.jsp").forward(request, response);
                break;

            case "guardar":
                guardarCliente(request, response);
                break;

            case "editar":
                editarCliente(request, response);
                break;

            case "actualizar":
                actualizarCliente(request, response);
                break;

            case "eliminar":
                eliminarCliente(request, response);
                break;

            case "listar":
            default:
                listarClientes(request, response);
                break;
        }
    }

    private void listarClientes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Cliente> listaClientes = clienteDAO.listarClientes();
        request.setAttribute("listaClientes", listaClientes);
        request.getRequestDispatcher("clientes.jsp").forward(request, response);
    }

    private void guardarCliente(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String nombres = request.getParameter("nombres");
        String apellidos = request.getParameter("apellidos");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String direccion = request.getParameter("direccion");

        Cliente cliente = new Cliente(nombres, apellidos, telefono, correo, direccion);
        clienteDAO.insertarCliente(cliente);

        response.sendRedirect("ClienteServlet?accion=listar&mensaje=Cliente guardado correctamente");
    }

    private void editarCliente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idCliente = Integer.parseInt(request.getParameter("id"));
        Cliente cliente = clienteDAO.buscarClientePorId(idCliente);

        request.setAttribute("cliente", cliente);
        request.getRequestDispatcher("formularioCliente.jsp").forward(request, response);
    }

    private void actualizarCliente(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int idCliente = Integer.parseInt(request.getParameter("idCliente"));
        String nombres = request.getParameter("nombres");
        String apellidos = request.getParameter("apellidos");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String direccion = request.getParameter("direccion");

        Cliente cliente = new Cliente(idCliente, nombres, apellidos, telefono, correo, direccion);
        clienteDAO.actualizarCliente(cliente);

        response.sendRedirect("ClienteServlet?accion=listar");
    }

    private void eliminarCliente(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int idCliente = Integer.parseInt(request.getParameter("id"));
        clienteDAO.eliminarCliente(idCliente);

        response.sendRedirect("ClienteServlet?accion=listar");
    }
}