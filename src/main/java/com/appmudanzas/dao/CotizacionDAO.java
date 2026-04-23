package com.appmudanzas.dao;

import com.appmudanzas.config.Conexion;
import com.appmudanzas.modelo.Cotizacion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CotizacionDAO {

    // Método para listar todas las cotizaciones
    public List<Cotizacion> listarCotizaciones() {
        List<Cotizacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM cotizaciones";

        try {
            Connection con = Conexion.getConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Cotizacion c = new Cotizacion();
                c.setIdCotizacion(rs.getInt("id_cotizacion"));
                c.setIdCliente(rs.getInt("id_cliente"));
                c.setCiudadOrigen(rs.getString("ciudad_origen"));
                c.setCiudadDestino(rs.getString("ciudad_destino"));
                c.setTipoServicio(rs.getString("tipo_servicio"));
                c.setFechaCotizacion(rs.getDate("fecha_cotizacion"));
                c.setValorEstimado(rs.getDouble("valor_estimado"));
                c.setEstado(rs.getString("estado"));

                lista.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Método para insertar una cotización
    public boolean insertarCotizacion(Cotizacion cotizacion) {
        String sql = "INSERT INTO cotizaciones (id_cliente, ciudad_origen, ciudad_destino, tipo_servicio, fecha_cotizacion, valor_estimado, estado) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            Connection con = Conexion.getConexion();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, cotizacion.getIdCliente());
            ps.setString(2, cotizacion.getCiudadOrigen());
            ps.setString(3, cotizacion.getCiudadDestino());
            ps.setString(4, cotizacion.getTipoServicio());
            ps.setDate(5, cotizacion.getFechaCotizacion());
            ps.setDouble(6, cotizacion.getValorEstimado());
            ps.setString(7, cotizacion.getEstado());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}