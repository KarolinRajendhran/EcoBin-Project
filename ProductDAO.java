package com.ecobin.dao;

import java.sql.*;
import java.util.*;

public class ProductDAO {

    private Connection con;

    public ProductDAO(Connection con){
        this.con = con;
    }

    public boolean addProduct(
            String name,
            String category,
            String price,
            String processor,
            String ram,
            String storage,
            String condition,
            String description,
            String image){

        boolean status=false;

        try{

            String sql =
            "INSERT INTO products(name,category,price,processor,ram,storage,product_condition,description,image) VALUES(?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,name);
            ps.setString(2,category);
            ps.setString(3,price);
            ps.setString(4,processor);
            ps.setString(5,ram);
            ps.setString(6,storage);
            ps.setString(7,condition);
            ps.setString(8,description);
            ps.setString(9,image);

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

    public ResultSet getAllProducts(){

        ResultSet rs=null;

        try{

            String sql =
            "SELECT * FROM products";

            PreparedStatement ps =
            con.prepareStatement(sql);

            rs = ps.executeQuery();

        }catch(Exception e){
            e.printStackTrace();
        }

        return rs;
    }

    public boolean deleteProduct(int id){

        boolean status=false;

        try{

            String sql =
            "DELETE FROM products WHERE id=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1,id);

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