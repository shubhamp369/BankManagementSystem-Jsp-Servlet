package com.aurionpro.controller;

import java.io.IOException;

import com.aurionpro.dao.TransactionDAO;
import com.aurionpro.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/newTransaction")
public class NewTransactionServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/newTransaction.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            request.setAttribute("msg", "⚠️ Session expired. Please log in again.");
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/login.jsp");
            rd.forward(request, response);
            return;
        }

        String type = request.getParameter("txnType");
        String amountStr = request.getParameter("amount");
        String toAcc = request.getParameter("toAccount");

        try {
            double amount = Double.parseDouble(amountStr);

            TransactionDAO dao = new TransactionDAO();
            dao.performTransaction(user.getUserId(), type, amount, toAcc);

            request.setAttribute("msg", "✅ Transaction Successful!");
        } catch (NumberFormatException e) {
            request.setAttribute("msg", "⚠️ Invalid amount entered.");
        } catch (Exception e) {
            request.setAttribute("msg", "❌ Transaction Failed: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/view/newTransaction.jsp");
        rd.forward(request, response);
    }

}
