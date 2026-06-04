package com.ecobin.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecobin.utils.DBConnection;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try{

            String name =
            request.getParameter("name");

            String email =
            request.getParameter("email");

            String password =
            request.getParameter("password");

            String role =
            request.getParameter("role");

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(

            "INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)"

            );

            ps.setString(1, name);

            ps.setString(2, email);

            ps.setString(3, password);

            ps.setString(4, role);

            ps.executeUpdate();

            response.sendRedirect(
            "login.jsp"
            );

        }catch(Exception e){

            e.printStackTrace();

        }

    }

}