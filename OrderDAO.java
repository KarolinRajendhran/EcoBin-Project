package com.ecobin.dao;

import java.sql.*;

public class OrderDAO {

    private Connection con;

    public OrderDAO(Connection con){
        this.con = con;
    }

    public boolean placeOrder(
            int userId,
            double amount,
            String paymentStatus){

        boolean status=false;

        try{

            String sql =
            "INSERT INTO orders(user_id,total_amount,payment_status) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1,userId);
            ps.setDouble(2,amount);
            ps.setString(3,paymentStatus);

            int row =
            ps.executeUpdate();

            if(row>0){
                status=true;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }
}