package com.appmudanzas.controlador;

import com.appmudanzas.dao.CotizacionDAO;
import com.appmudanzas.modelo.Cotizacion;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CotizacionServlet")
public class CotizacionServlet extends HttpServlet {

    private CotizacionDAO cotizacionDAO;

    @Override
    public void init() throws ServletException {
        cotizacionDAO = new CotizacionDAO();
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
                request.getRequestDispatcher("formularioCotizacion.jsp").forward(request, response);
                break;

            case "listar":
            default:
                List<Cotizacion> lista = cotizacionDAO.listarCotizaciones();
                request.setAttribute("listaCotizaciones", lista);
                request.getRequestDispatcher("listaCotizaciones.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("guardar".equals(accion)) {
            int idCliente = Integer.parseInt(request.getParameter("idCliente"));
            String ciudadOrigen = request.getParameter("ciudadOrigen");
            String ciudadDestino = request.getParameter("ciudadDestino");
            String tipoServicio = request.getParameter("tipoServicio");
            Date fechaCotizacion = Date.valueOf(request.getParameter("fechaCotizacion"));
            double valorEstimado = Double.parseDouble(request.getParameter("valorEstimado"));
            String estado = request.getParameter("estado");

            Cotizacion cotizacion = new Cotizacion(
                    idCliente,
                    ciudadOrigen,
                    ciudadDestino,
                    tipoServicio,
                    fechaCotizacion,
                    valorEstimado,
                    estado
            );

            cotizacionDAO.insertarCotizacion(cotizacion);
        }

        response.sendRedirect("CotizacionServlet?accion=listar");
    }
}
