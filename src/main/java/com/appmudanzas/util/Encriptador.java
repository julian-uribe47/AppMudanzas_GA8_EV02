package com.appmudanzas.util;

import java.security.MessageDigest;

// Clase utilitaria para encriptar contraseñas usando el algoritmo SHA-256
public class Encriptador {

    public static String encriptarSHA256(String texto) {
        try {
            // Crear instancia del algoritmo SHA-256
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            
            // Convertir texto a hash
            byte[] hash = md.digest(texto.getBytes("UTF-8"));

            // Convertir bytes a formato hexadecimal
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }

            return sb.toString();

        } catch (Exception e) {
            
            // Manejo de error en caso de fallo en la encriptación
            throw new RuntimeException("Error al encriptar la contraseña", e);
        }
    }
}
