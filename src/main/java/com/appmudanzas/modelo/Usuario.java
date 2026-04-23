package com.appmudanzas.modelo;

public class Usuario {

    private int idUsuario;
    private String nombreUsuario;
    private String correo;
    private String clave;
    private String estado;

    public Usuario() {
    }

    public Usuario(int idUsuario, String nombreUsuario, String correo, String clave, String estado) {
        this.idUsuario = idUsuario;
        this.nombreUsuario = nombreUsuario;
        this.correo = correo;
        this.clave = clave;
        this.estado = estado;
    }

    public Usuario(String nombreUsuario, String correo, String clave, String estado) {
        this.nombreUsuario = nombreUsuario;
        this.correo = correo;
        this.clave = clave;
        this.estado = estado;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombreUsuario() {
        return nombreUsuario;
    }

    public void setNombreUsuario(String nombreUsuario) {
        this.nombreUsuario = nombreUsuario;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}
