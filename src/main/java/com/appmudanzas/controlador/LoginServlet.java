package com.appmudanzas.controlador;

import com.appmudanzas.dao.UsuarioDAO;
import com.appmudanzas.modelo.Usuario;
import com.appmudanzas.util.Encriptador;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// Servlet encargado de gestionar el proceso de autenticación de usuarios
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() throws ServletException {
        // Inicializa el DAO para acceso a datos de usuario
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Obtener datos enviados desde el formulario de login
        String correo = request.getParameter("correo").trim();
        String clave = request.getParameter("clave").trim();
        
        // Encriptar la contraseña usando SHA-256 antes de validarla
        String claveEncriptada = Encriptador.encriptarSHA256(clave);
        
        // Consultar el usuario en la base de datos por correo
        Usuario usuario = usuarioDAO.buscarPorCorreo(correo);

        // Validar credenciales y estado del usuario
        if (usuario != null
                && usuario.getClave() != null
                && usuario.getEstado() != null
                && usuario.getClave().trim().equals(claveEncriptada.trim())
                && usuario.getEstado().trim().equalsIgnoreCase("activo")) {

            // Crear sesión para el usuario autenticado
            HttpSession sesion = request.getSession();
            sesion.setAttribute("usuarioLogueado", usuario);
            
            // Redirigir al inicio del sistema
            response.sendRedirect(request.getContextPath() + "/panelAdmin.jsp");

        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
        }
    }
}
