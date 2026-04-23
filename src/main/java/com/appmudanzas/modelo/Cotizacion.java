package com.appmudanzas.modelo;

import java.sql.Date;

public class Cotizacion {

    private int idCotizacion;
    private int idCliente;
    private String ciudadOrigen;
    private String ciudadDestino;
    private String tipoServicio;
    private Date fechaCotizacion;
    private double valorEstimado;
    private String estado;

    public Cotizacion() {
    }

    public Cotizacion(int idCotizacion, int idCliente, String ciudadOrigen, String ciudadDestino,
                      String tipoServicio, Date fechaCotizacion, double valorEstimado, String estado) {
        this.idCotizacion = idCotizacion;
        this.idCliente = idCliente;
        this.ciudadOrigen = ciudadOrigen;
        this.ciudadDestino = ciudadDestino;
        this.tipoServicio = tipoServicio;
        this.fechaCotizacion = fechaCotizacion;
        this.valorEstimado = valorEstimado;
        this.estado = estado;
    }

    public Cotizacion(int idCliente, String ciudadOrigen, String ciudadDestino,
                      String tipoServicio, Date fechaCotizacion, double valorEstimado, String estado) {
        this.idCliente = idCliente;
        this.ciudadOrigen = ciudadOrigen;
        this.ciudadDestino = ciudadDestino;
        this.tipoServicio = tipoServicio;
        this.fechaCotizacion = fechaCotizacion;
        this.valorEstimado = valorEstimado;
        this.estado = estado;
    }

    public int getIdCotizacion() {
        return idCotizacion;
    }

    public void setIdCotizacion(int idCotizacion) {
        this.idCotizacion = idCotizacion;
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public String getCiudadOrigen() {
        return ciudadOrigen;
    }

    public void setCiudadOrigen(String ciudadOrigen) {
        this.ciudadOrigen = ciudadOrigen;
    }

    public String getCiudadDestino() {
        return ciudadDestino;
    }

    public void setCiudadDestino(String ciudadDestino) {
        this.ciudadDestino = ciudadDestino;
    }

    public String getTipoServicio() {
        return tipoServicio;
    }

    public void setTipoServicio(String tipoServicio) {
        this.tipoServicio = tipoServicio;
    }

    public Date getFechaCotizacion() {
        return fechaCotizacion;
    }

    public void setFechaCotizacion(Date fechaCotizacion) {
        this.fechaCotizacion = fechaCotizacion;
    }

    public double getValorEstimado() {
        return valorEstimado;
    }

    public void setValorEstimado(double valorEstimado) {
        this.valorEstimado = valorEstimado;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}
