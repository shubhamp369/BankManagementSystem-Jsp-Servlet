package com.aurionpro.controller;

import java.io.IOException;

import com.aurionpro.dao.CustomerDAO;
import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/editCustomer")
public class EditCustomerServlet extends BaseServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));

        try {
            CustomerDAO dao = new CustomerDAO();
            for (User u : dao.getAllCustomers()) {
                if (u.getUserId() == userId) {
                    request.setAttribute("customer", u);
                    break;
                }
            }
        } catch (Exception e) {
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/editCustomer.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("userId"));
        String fname = request.getParameter("firstName");
        String lname = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User u = new User();
        u.setUserId(userId);
        u.setFirstName(fname);
        u.setLastName(lname);
        u.setEmail(email);
        u.setPassword(password); // already hashed in DAO

        try {
            CustomerDAO dao = new CustomerDAO();
            dao.updateCustomer(u);
            response.sendRedirect("viewCustomers?msg=Customer+updated+successfully");
        } catch (Exception e) {
            request.setAttribute("msg", "Error updating: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/editCustomer.jsp");
            rd.forward(request, response);
        }
    }
}
