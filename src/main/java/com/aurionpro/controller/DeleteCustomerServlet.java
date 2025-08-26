package com.aurionpro.controller;

import java.io.IOException;

import com.aurionpro.dao.CustomerDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteCustomer")
public class DeleteCustomerServlet extends BaseServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));

        try {
            CustomerDAO dao = new CustomerDAO();
            dao.deleteCustomer(userId);
            response.sendRedirect("viewCustomers?msg=Customer+deleted+successfully");
        } catch (Exception e) {
            response.sendRedirect("viewCustomers?msg=Error+deleting:+"
                    + e.getMessage().replace(" ", "+"));
        }
    }
}
