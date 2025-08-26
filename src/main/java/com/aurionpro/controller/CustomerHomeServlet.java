package com.aurionpro.controller;

import java.io.IOException;

import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customerHome")
public class CustomerHomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            // Not logged in → forward to login.jsp
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/login.jsp");
            rd.forward(request, response);
            return;
        }

        // ✅ Forward to customerHome.jsp
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/customerHome.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
