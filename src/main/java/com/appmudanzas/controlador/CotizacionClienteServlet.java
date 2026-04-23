package com.appmudanzas.controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.appmudanzas.dao.ClienteDAO;
import com.appmudanzas.dao.CotizacionDAO;
import com.appmudanzas.modelo.Cliente;
import com.appmudanzas.modelo.Cotizacion;
import java.sql.Date;

@WebServlet("/CotizacionClienteServlet")
public class CotizacionClienteServlet extends HttpServlet {

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String nombreCliente = request.getParameter("nombreCliente");
    String telefono = request.getParameter("telefono");
    String correo = request.getParameter("correo");
    String ciudadOrigen = request.getParameter("ciudadOrigen");
    String ciudadDestino = request.getParameter("ciudadDestino");
    String tipoInmuebleOrigen = request.getParameter("tipoInmuebleOrigen");
    String pisoOrigenStr = request.getParameter("pisoOrigen");
    String tipoInmuebleDestino = request.getParameter("tipoInmuebleDestino");
    String pisoDestinoStr = request.getParameter("pisoDestino");
    String ascensor = request.getParameter("ascensor");
    String tipoServicio = request.getParameter("tipoServicio");
    String habitacionesStr = request.getParameter("habitaciones");
    String electrodomesticos = request.getParameter("electrodomesticos");
    String embalaje = request.getParameter("embalaje");

    int pisoOrigen = (pisoOrigenStr == null || pisoOrigenStr.isEmpty()) ? 0 : Integer.parseInt(pisoOrigenStr);
    int pisoDestino = (pisoDestinoStr == null || pisoDestinoStr.isEmpty()) ? 0 : Integer.parseInt(pisoDestinoStr);
    int habitaciones = (habitacionesStr == null || habitacionesStr.isEmpty()) ? 0 : Integer.parseInt(habitacionesStr);

    double valorEstimado = 0;

    // Valor base según el tipo de servicio
    if ("Mudanza local".equals(tipoServicio)) {
        valorEstimado = 200000;
    } else if ("Mudanza nacional".equals(tipoServicio)) {
        valorEstimado = 800000;
    } else if ("Mudanza compartida".equals(tipoServicio)) {
        valorEstimado = 500000;
    }

    // Recargo por pisos
    valorEstimado += (pisoOrigen * 20000);
    valorEstimado += (pisoDestino * 20000);

    // Recargo si no tiene ascensor
    if ("No".equalsIgnoreCase(ascensor)) {
        valorEstimado += 50000;
    }

    // Recargo por habitaciones
    valorEstimado += (habitaciones * 30000);

    // Recargo por electrodomésticos grandes
    if ("Si".equalsIgnoreCase(electrodomesticos)) {
        valorEstimado += 80000;
    }

    // Recargo por embalaje
    if ("Si".equalsIgnoreCase(embalaje)) {
        valorEstimado += 100000;
    }

    // Crear cliente automáticamente
    Cliente cliente = new Cliente();
    cliente.setNombres(nombreCliente);
    cliente.setApellidos("");
    cliente.setTelefono(telefono);
    cliente.setCorreo(correo);
    cliente.setDireccion("No especificada");

    ClienteDAO clienteDAO = new ClienteDAO();
    int idCliente = clienteDAO.insertarClienteYRetornarId(cliente);

    // Guardar cotización en la base de datos
    Cotizacion cotizacion = new Cotizacion(
            idCliente,
            ciudadOrigen,
            ciudadDestino,
            tipoServicio,
            new Date(System.currentTimeMillis()),
            valorEstimado,
            "Pendiente"
    );

    CotizacionDAO cotizacionDAO = new CotizacionDAO();
    cotizacionDAO.insertarCotizacion(cotizacion);

    // Enviar datos a la vista de resultado
    request.setAttribute("nombreCliente", nombreCliente);
    request.setAttribute("telefono", telefono);
    request.setAttribute("correo", correo);
    request.setAttribute("ciudadOrigen", ciudadOrigen);
    request.setAttribute("ciudadDestino", ciudadDestino);
    request.setAttribute("tipoInmuebleOrigen", tipoInmuebleOrigen);
    request.setAttribute("pisoOrigen", pisoOrigen);
    request.setAttribute("tipoInmuebleDestino", tipoInmuebleDestino);
    request.setAttribute("pisoDestino", pisoDestino);
    request.setAttribute("ascensor", ascensor);
    request.setAttribute("tipoServicio", tipoServicio);
    request.setAttribute("habitaciones", habitaciones);
    request.setAttribute("electrodomesticos", electrodomesticos);
    request.setAttribute("embalaje", embalaje);
    request.setAttribute("valorEstimado", valorEstimado);

    request.getRequestDispatcher("resultadoCotizacion.jsp").forward(request, response);
}
}
