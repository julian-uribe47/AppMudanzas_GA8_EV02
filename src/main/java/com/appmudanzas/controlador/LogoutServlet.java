package com.appmudanzas.controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// Servlet encargado de cerrar la sesión del usuario
@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener la sesión actual sin crear una nueva
        HttpSession sesion = request.getSession(false);

        if (sesion != null) {
            
            // Invalidar la sesión (cerrar sesión)
            sesion.invalidate(); // destruye la sesión
        }

        // Redirigir al login
        response.sendRedirect("login.jsp");
    }
}