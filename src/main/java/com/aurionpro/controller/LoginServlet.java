package com.aurionpro.controller;

import java.io.IOException;

import com.aurionpro.dao.UserDAO;
import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            UserDAO dao = new UserDAO();
            User user = dao.validateUser(email, password);

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/adminHome.jsp");
                    rd.forward(request, response);
                } else {
                    RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/customerHome.jsp");
                    rd.forward(request, response);
                }
            } else {
                request.setAttribute("error", "Invalid Credentials");
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/login.jsp");
                rd.forward(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Login error: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/login.jsp");
        rd.forward(request, response);
    }
}
