package com.ecobin.dao;

import java.sql.*;

public class PaymentDAO {

    private Connection con;

    public PaymentDAO(Connection con){
        this.con = con;
    }

    public boolean savePayment(
            int orderId,
            double amount,
            String paymentId,
            String status){

        boolean result=false;

        try{

            String sql =
            "INSERT INTO payments(order_id,amount,payment_id,status) VALUES(?,?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1,orderId);
            ps.setDouble(2,amount);
            ps.setString(3,paymentId);
            ps.setString(4,status);

            int row =
            ps.executeUpdate();

            if(row>0){
                result=true;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return result;
    }
}