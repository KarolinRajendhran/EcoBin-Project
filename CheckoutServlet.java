package com.ecobin.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String fullname =
        request.getParameter("fullname");

        request.setAttribute(
        "fullname",
        fullname
        );

        request.getRequestDispatcher(
        "buyer/payment.jsp"
        ).forward(request,response);
    }
}