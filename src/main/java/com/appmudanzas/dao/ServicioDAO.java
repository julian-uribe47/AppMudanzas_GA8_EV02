package com.appmudanzas.dao;

import com.appmudanzas.config.Conexion;
import com.appmudanzas.modelo.Servicio;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ServicioDAO {

    // Método para listar todos los servicios
    public List<Servicio> listarServicios() {
        List<Servicio> lista = new ArrayList<>();
        String sql = "SELECT * FROM servicios";

        try {
            Connection con = Conexion.getConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Servicio s = new Servicio();
                s.setIdServicio(rs.getInt("id_servicio"));
                s.setIdCotizacion(rs.getInt("id_cotizacion"));
                s.setFechaServicio(rs.getDate("fecha_servicio"));
                s.setDireccionOrigen(rs.getString("direccion_origen"));
                s.setDireccionDestino(rs.getString("direccion_destino"));
                s.setEstadoServicio(rs.getString("estado_servicio"));
                s.setObservaciones(rs.getString("observaciones"));

                lista.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Método para insertar un servicio
    public boolean insertarServicio(Servicio servicio) {
        String sql = "INSERT INTO servicios (id_cotizacion, fecha_servicio, direccion_origen, direccion_destino, estado_servicio, observaciones) VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Connection con = Conexion.getConexion();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, servicio.getIdCotizacion());
            ps.setDate(2, servicio.getFechaServicio());
            ps.setString(3, servicio.getDireccionOrigen());
            ps.setString(4, servicio.getDireccionDestino());
            ps.setString(5, servicio.getEstadoServicio());
            ps.setString(6, servicio.getObservaciones());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}