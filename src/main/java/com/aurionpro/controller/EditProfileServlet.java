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

@WebServlet("/editProfile")
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            // Forward to login if no session
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/login.jsp");
            rd.forward(request, response);
            return;
        }

        // ✅ Forward to Edit Profile JSP
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/editProfile.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            // Forward to login if session expired
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/login.jsp");
            rd.forward(request, response);
            return;
        }

        String fname = request.getParameter("firstName");
        String lname = request.getParameter("lastName");
        String password = request.getParameter("password");

        try {
            UserDAO dao = new UserDAO();
            dao.updateUser(user.getUserId(), fname, lname, password);

            // ✅ Update session user object
            user.setFirstName(fname);
            user.setLastName(lname);
            user.setPassword(password);
            session.setAttribute("user", user);

            request.setAttribute("msg", "Profile Updated Successfully!");
        } catch (Exception e) {
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        // ✅ After updating → forward to customer dashboard instead of staying here
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/customerHome.jsp");
        rd.forward(request, response);
    }
}
