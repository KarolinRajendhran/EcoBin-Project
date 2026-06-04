package com.ecobin.utils;

import java.security.MessageDigest;

public class PasswordUtil {

    public static String hashPassword(String password){

        String hashedPassword = "";

        try{

            MessageDigest md =
            MessageDigest.getInstance("SHA-256");

            byte[] bytes =
            md.digest(password.getBytes());

            StringBuilder sb =
            new StringBuilder();

            for(byte b : bytes){

                sb.append(
                String.format("%02x", b)
                );

            }

            hashedPassword =
            sb.toString();

        }catch(Exception e){
            e.printStackTrace();
        }

        return hashedPassword;
    }

    public static boolean verifyPassword(
            String plainPassword,
            String hashedPassword){

        String newHash =
        hashPassword(plainPassword);

        return newHash.equals(hashedPassword);
    }
}