package com.ecobin.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecobin.utils.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try{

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

            "SELECT * FROM users WHERE email=? AND password=? AND role=?"

            );

            ps.setString(1, email);

            ps.setString(2, password);

            ps.setString(3, role);

            ResultSet rs =
            ps.executeQuery();

            /* USER EXISTS */

            if(rs.next()){

                HttpSession session =
                request.getSession();

                session.setAttribute(
                "email",
                email
                );

                session.setAttribute(
                "role",
                role
                );

                /* ROLE BASED REDIRECT */

                if("seller".equals(role)){

                    response.sendRedirect(
                    "seller/dashboard.jsp"
                    );

                }
                else if("buyer".equals(role)){

                    response.sendRedirect(
                    "home.jsp"
                    );

                }
                else{

                    response.sendRedirect(
                    "admin/dashboard.jsp"
                    );

                }

            }
            else{

                response.sendRedirect(
                "login.jsp?error=1"
                );

            }

        }catch(Exception e){

            e.printStackTrace();

        }

    }

}