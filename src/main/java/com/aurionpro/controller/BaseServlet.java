package com.aurionpro.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public abstract class BaseServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String uri = request.getRequestURI();

        // ✅ Allow login, logout and index.jsp without session check
        if (uri.endsWith("login") || uri.endsWith("logout") || uri.endsWith("index.jsp")) {
            super.service(request, response);
            return;
        }

        // ✅ If session expired → redirect to public sessionTimeout.jsp
        if (session == null || session.getAttribute("user") == null) {
        	RequestDispatcher rd = request.getRequestDispatcher("/sessionTimeout.jsp");
        	rd.forward(request, response);

        	return;
        }

        // ✅ Session valid → continue
        super.service(request, response);
    }
}
