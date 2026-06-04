package com.ecobin.utils;

public class ValidationUtil {

    public static boolean isEmpty(String value){

        return value == null ||
               value.trim().equals("");

    }

    public static boolean isValidEmail(String email){

        String emailRegex =
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$";

        return email.matches(emailRegex);
    }

    public static boolean isValidPhone(String phone){

        return phone.matches("[0-9]{10}");
    }

    public static boolean isValidPrice(String price){

        try{

            Double.parseDouble(price);
            return true;

        }catch(Exception e){

            return false;

        }
    }

    public static boolean isStrongPassword(String password){

        return password.length() >= 6;
    }
}