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

@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String name = request.getParameter("name");
            String category = request.getParameter("category");
            String price = request.getParameter("price");
            String processor = request.getParameter("processor");
            String ram = request.getParameter("ram");
            String storage = request.getParameter("storage");
            String condition = request.getParameter("condition");
            String description = request.getParameter("description");
            String image = request.getParameter("image");

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO products(name, category, price, processor, ram, storage, product_condition, description, image) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, category);
            ps.setString(3, price);
            ps.setString(4, processor);
            ps.setString(5, ram);
            ps.setString(6, storage);
            ps.setString(7, condition);
            ps.setString(8, description);
            ps.setString(9, image);

            int result = ps.executeUpdate();

            if(result > 0) {

                response.sendRedirect(
                    request.getContextPath() + "/products.jsp"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/seller/addProduct.jsp"
                );
            }

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(e.getMessage());
        }
    }
}