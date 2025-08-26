package com.aurionpro.controller;

import java.io.IOException;

import com.aurionpro.dao.CustomerDAO;
import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addCustomer")
public class AddCustomerServlet extends BaseServlet  {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    
        // Just forward to JSP form
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/addCustomer.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
        String fname = request.getParameter("firstName");
        String lname = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User u = new User();
        u.setFirstName(fname);
        u.setLastName(lname);
        u.setEmail(email);
        u.setPassword(password);
        u.setRole("CUSTOMER");

        try {
            CustomerDAO dao = new CustomerDAO();
            dao.addCustomer(u); // ✅ pass the user object
            request.setAttribute("msg", "Customer added successfully!");
        } catch (Exception e) {
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/addCustomer.jsp");
        rd.forward(request, response);
    }
}
