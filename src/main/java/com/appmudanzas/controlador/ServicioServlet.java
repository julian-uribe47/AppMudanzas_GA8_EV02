package com.appmudanzas.controlador;

import com.appmudanzas.dao.ServicioDAO;
import com.appmudanzas.modelo.Servicio;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ServicioServlet")
public class ServicioServlet extends HttpServlet {

    private ServicioDAO servicioDAO;

    @Override
    public void init() throws ServletException {
        servicioDAO = new ServicioDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "listar";
        }

        switch (accion) {
            case "nuevo":
                request.getRequestDispatcher("formularioServicio.jsp").forward(request, response);
                break;

            case "listar":
            default:
                List<Servicio> lista = servicioDAO.listarServicios();
                request.setAttribute("listaServicios", lista);
                request.getRequestDispatcher("listaServicios.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("guardar".equals(accion)) {
            int idCotizacion = Integer.parseInt(request.getParameter("idCotizacion"));
            Date fechaServicio = Date.valueOf(request.getParameter("fechaServicio"));
            String direccionOrigen = request.getParameter("direccionOrigen");
            String direccionDestino = request.getParameter("direccionDestino");
            String estadoServicio = request.getParameter("estadoServicio");
            String observaciones = request.getParameter("observaciones");

            Servicio servicio = new Servicio(
                    idCotizacion,
                    fechaServicio,
                    direccionOrigen,
                    direccionDestino,
                    estadoServicio,
                    observaciones
            );

            servicioDAO.insertarServicio(servicio);
        }

        response.sendRedirect("ServicioServlet?accion=listar");
    }
}
