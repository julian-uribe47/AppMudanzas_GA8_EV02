package com.appmudanzas.dao;

import com.appmudanzas.modelo.Usuario;
import com.appmudanzas.config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

// Clase DAO encargada de gestionar las operaciones de acceso a datos de usuarios
public class UsuarioDAO {

    // Método que busca un usuario en la base de datos por su correo
    public Usuario buscarPorCorreo(String correo) {
        Usuario usuario = null;

        // Consulta SQL utilizando PreparedStatement para evitar inyección SQL
        String sql = "SELECT * FROM usuarios WHERE correo = ?";

        try {
            // Obtener conexión a la base de datos
            Connection con = Conexion.getConexion();
            
            // Preparar la consulta
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, correo.trim());

            // Ejecutar consulta
            ResultSet rs = ps.executeQuery();

            // Si encuentra el usuario, llenar el objeto
            if (rs.next()) {
                usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setCorreo(rs.getString("correo"));
                usuario.setClave(rs.getString("clave"));
                usuario.setEstado(rs.getString("estado"));
            }

        } catch (Exception e) {
            // Mostrar error en consola en caso de fallo
            e.printStackTrace();
        }

        return usuario;
    }
}
