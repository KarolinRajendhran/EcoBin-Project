package com.ecobin.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/updateProduct")
public class UpdateProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String price = request.getParameter("price");

        try{

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ecobin",
                    "root",
                    "root"
            );

            String sql =
            "UPDATE products SET name=?, price=? WHERE id=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, price);
            ps.setString(3, id);

            ps.executeUpdate();

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect("seller/manageProducts.jsp");
    }
}