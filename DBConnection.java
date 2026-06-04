package com.ecobin.utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection con = null;

    public static Connection getConnection() {

        try {

            if(con == null || con.isClosed()) {

                Class.forName("com.mysql.cj.jdbc.Driver");

                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ecobin?useSSL=false&serverTimezone=UTC",
                    "root",
                    ""
                );

                System.out.println("DATABASE CONNECTED SUCCESSFULLY");
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return con;
    }
}