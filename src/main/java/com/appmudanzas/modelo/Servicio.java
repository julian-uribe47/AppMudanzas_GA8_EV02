package com.appmudanzas.modelo;

import java.sql.Date;

public class Servicio {

    private int idServicio;
    private int idCotizacion;
    private Date fechaServicio;
    private String direccionOrigen;
    private String direccionDestino;
    private String estadoServicio;
    private String observaciones;

    public Servicio() {
    }

    public Servicio(int idServicio, int idCotizacion, Date fechaServicio,
                    String direccionOrigen, String direccionDestino,
                    String estadoServicio, String observaciones) {
        this.idServicio = idServicio;
        this.idCotizacion = idCotizacion;
        this.fechaServicio = fechaServicio;
        this.direccionOrigen = direccionOrigen;
        this.direccionDestino = direccionDestino;
        this.estadoServicio = estadoServicio;
        this.observaciones = observaciones;
    }

    public Servicio(int idCotizacion, Date fechaServicio,
                    String direccionOrigen, String direccionDestino,
                    String estadoServicio, String observaciones) {
        this.idCotizacion = idCotizacion;
        this.fechaServicio = fechaServicio;
        this.direccionOrigen = direccionOrigen;
        this.direccionDestino = direccionDestino;
        this.estadoServicio = estadoServicio;
        this.observaciones = observaciones;
    }

    public int getIdServicio() {
        return idServicio;
    }

    public void setIdServicio(int idServicio) {
        this.idServicio = idServicio;
    }

    public int getIdCotizacion() {
        return idCotizacion;
    }

    public void setIdCotizacion(int idCotizacion) {
        this.idCotizacion = idCotizacion;
    }

    public Date getFechaServicio() {
        return fechaServicio;
    }

    public void setFechaServicio(Date fechaServicio) {
        this.fechaServicio = fechaServicio;
    }

    public String getDireccionOrigen() {
        return direccionOrigen;
    }

    public void setDireccionOrigen(String direccionOrigen) {
        this.direccionOrigen = direccionOrigen;
    }

    public String getDireccionDestino() {
        return direccionDestino;
    }

    public void setDireccionDestino(String direccionDestino) {
        this.direccionDestino = direccionDestino;
    }

    public String getEstadoServicio() {
        return estadoServicio;
    }

    public void setEstadoServicio(String estadoServicio) {
        this.estadoServicio = estadoServicio;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }
}