package com.ecobin.dao;

import java.sql.*;

public class CartDAO {

    private Connection con;

    public CartDAO(Connection con){
        this.con = con;
    }

    public boolean addToCart(
            int userId,
            int productId){

        boolean status=false;

        try{

            String sql =
            "INSERT INTO cart(user_id,product_id) VALUES(?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1,userId);
            ps.setInt(2,productId);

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