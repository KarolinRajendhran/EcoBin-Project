package com.ecobin.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ecobin.utils.DBConnection;

@WebServlet("/deleteProduct")
public class DeleteProductServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String id =
        request.getParameter("id");

        try{

            Connection con =
            DBConnection.getConnection();

            String sql =
            "DELETE FROM products WHERE id=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,id);

            int row =
            ps.executeUpdate();

            if(row>0){

                System.out.println(
                "PRODUCT DELETED"
                );

            }else{

                System.out.println(
                "DELETE FAILED"
                );

            }

        }catch(Exception e){

            e.printStackTrace();

        }

        response.sendRedirect(
        "seller/manageProducts.jsp"
        );
    }
}