package com.aurionpro.controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import com.aurionpro.dao.TransactionDAO;
import com.aurionpro.model.Transaction;
import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/passbook")
public class PassbookServlet extends BaseServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        String fromDateStr = request.getParameter("fromDate");
        String toDateStr = request.getParameter("toDate");

        try {
            TransactionDAO dao = new TransactionDAO();
            List<Transaction> transactions;

            if (fromDateStr != null && toDateStr != null 
                    && !fromDateStr.isEmpty() && !toDateStr.isEmpty()) {

                // Convert String → java.sql.Date
                Date fromDate = Date.valueOf(fromDateStr);
                Date toDate = Date.valueOf(toDateStr);

                transactions = dao.getTransactionsByUserAndDate(user.getUserId(), fromDate, toDate);
                request.setAttribute("msg", "Showing transactions from " + fromDateStr + " to " + toDateStr);
            } else {
                transactions = dao.getTransactionsByUser(user.getUserId());
            }

            // ✅ Set correct attribute name (matches JSP)
            request.setAttribute("transactions", transactions);

        } catch (Exception e) {
            request.setAttribute("msg", "❌ Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/passbook.jsp");
        rd.forward(request, response);
    }
}
