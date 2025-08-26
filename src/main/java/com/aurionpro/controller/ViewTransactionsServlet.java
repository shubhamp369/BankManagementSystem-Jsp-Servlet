package com.aurionpro.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.aurionpro.dao.TransactionDAO;
import com.aurionpro.model.Transaction;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewTransactions")
public class ViewTransactionsServlet extends BaseServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accountNumber = request.getParameter("accountNumber");
        String userName = request.getParameter("userName");

        if (accountNumber != null) accountNumber = accountNumber.trim();
        if (userName != null) userName = userName.trim();

        try {
            TransactionDAO dao = new TransactionDAO();
            List<Transaction> txns;

            // 1) Primary filter via DAO by account number (fast, DB-level)
            if (accountNumber != null && !accountNumber.isEmpty()) {
                txns = dao.getTransactionsByAccountNumber(accountNumber);
            } else {
                // 2) Otherwise, load all and optionally filter by userName in-memory
                txns = dao.getAllTransactions();
            }

            // 3) Optional: filter by userName in servlet (case-insensitive)
            if (userName != null && !userName.isEmpty()) {
                String needle = userName.toLowerCase();
                List<Transaction> filtered = new ArrayList<>();
                for (Transaction t : txns) {
                    String fullName = t.getUserName(); // make sure Transaction has getUserName()
                    if (fullName != null && fullName.toLowerCase().contains(needle)) {
                        filtered.add(t);
                    }
                }
                txns = filtered;
            }

            request.setAttribute("txns", txns);

            if (txns == null || txns.isEmpty()) {
                request.setAttribute("msg", "No transactions found for the given criteria.");
            }

        } catch (Exception e) {
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/viewTransaction.jsp");
        rd.forward(request, response);
    }
}
