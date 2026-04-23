package com.appmudanzas.util;

public class PruebaEncriptador {
    public static void main(String[] args) {
        String clave = "123456";
        String hash = Encriptador.encriptarSHA256(clave);
        System.out.println("Clave encriptada: " + hash);
    }
}