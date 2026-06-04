package com.ecobin.dao;

import java.sql.*;

public class UserDAO {

    private Connection con;

    public UserDAO(Connection con){
        this.con = con;
    }

    public boolean registerUser(
            String name,
            String email,
            String password,
            String role){

        boolean status = false;

        try{

            String sql =
            "INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,name);
            ps.setString(2,email);
            ps.setString(3,password);
            ps.setString(4,role);

            int row = ps.executeUpdate();

            if(row>0){
                status=true;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

    public boolean loginUser(
            String email,
            String password){

        boolean status=false;

        try{

            String sql =
            "SELECT * FROM users WHERE email=? AND password=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,email);
            ps.setString(2,password);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){
                status=true;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }
}