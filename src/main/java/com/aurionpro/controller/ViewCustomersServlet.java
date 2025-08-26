package com.aurionpro.controller;

import java.io.IOException;
import java.util.List;

import com.aurionpro.dao.CustomerDAO;
import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewCustomers")
public class ViewCustomersServlet extends BaseServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            CustomerDAO dao = new CustomerDAO();
            List<User> customers = dao.getAllCustomers(); // ✅ fetch all customers
            request.setAttribute("customers", customers);
        } catch (Exception e) {
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/viewCustomers.jsp");
        rd.forward(request, response);
    }
}
