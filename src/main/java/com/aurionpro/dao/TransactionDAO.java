package com.aurionpro.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;
import javax.naming.InitialContext;
import javax.sql.DataSource;
import com.aurionpro.model.Transaction;

public class TransactionDAO {
    private DataSource dataSource;

    public TransactionDAO() throws Exception {
        dataSource = (DataSource) new InitialContext().lookup("java:comp/env/jdbc/bankdb");
    }

    // ✅ Admin: Get all transactions (with account number + user name)
    public List<Transaction> getAllTransactions() throws Exception {
        List<Transaction> list = new ArrayList<>();
        String sql = "SELECT t.*, a.account_number, u.first_name, u.last_name " +
                     "FROM transactions t " +
                     "JOIN accounts a ON t.account_id=a.account_id " +
                     "JOIN users u ON a.user_id=u.user_id " +
                     "ORDER BY t.txn_date DESC";

        try (Connection conn = dataSource.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Transaction t = extractTransaction(rs);
                list.add(t);
            }
        }
        return list;
    }

    // ✅ Search by Account Number (with user name)
    public List<Transaction> getTransactionsByAccountNumber(String accountNumber) throws Exception {
        List<Transaction> list = new ArrayList<>();
        String sql = "SELECT t.*, a.account_number, u.first_name, u.last_name " +
                     "FROM transactions t " +
                     "JOIN accounts a ON t.account_id=a.account_id " +
                     "JOIN users u ON a.user_id=u.user_id " +
                     "WHERE a.account_number=? " +
                     "ORDER BY t.txn_date DESC";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, accountNumber);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Transaction t = extractTransaction(rs);
                list.add(t);
            }
        }
        return list;
    }

    // ✅ Customer: Get all transactions for a user (with account number + user name)
    public List<Transaction> getTransactionsByUser(int userId) throws Exception {
        List<Transaction> list = new ArrayList<>();
        String sql = "SELECT t.*, a.account_number, u.first_name, u.last_name " +
                     "FROM transactions t " +
                     "JOIN accounts a ON t.account_id=a.account_id " +
                     "JOIN users u ON a.user_id=u.user_id " +
                     "WHERE a.user_id=? " +
                     "ORDER BY t.txn_date DESC";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Transaction t = extractTransaction(rs);
                list.add(t);
            }
        }
        return list;
    }

    // ✅ Customer: Get transactions filtered by date range (with user name)
    public List<Transaction> getTransactionsByUserAndDate(int userId, Date fromDate, Date toDate) throws Exception {
        List<Transaction> list = new ArrayList<>();
        String sql = "SELECT t.*, a.account_number, u.first_name, u.last_name " +
                     "FROM transactions t " +
                     "JOIN accounts a ON t.account_id=a.account_id " +
                     "JOIN users u ON a.user_id=u.user_id " +
                     "WHERE a.user_id=? AND DATE(t.txn_date) BETWEEN ? AND ? " +
                     "ORDER BY t.txn_date DESC";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setDate(2, fromDate);
            ps.setDate(3, toDate);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Transaction t = extractTransaction(rs);
                list.add(t);
            }
        }
        return list;
    }

    // ✅ Perform Credit / Debit / Transfer
    public void performTransaction(int userId, String type, double amount, String toAcc) throws Exception {
        if (amount <= 0) {
            throw new Exception("Amount must be greater than zero");
        }

        Connection conn = null;
        try {
            conn = dataSource.getConnection();
            conn.setAutoCommit(false);

            // get sender account
            String accSql = "SELECT account_id, balance FROM accounts WHERE user_id=?";
            int accountId = 0;
            double balance = 0;
            try (PreparedStatement ps = conn.prepareStatement(accSql)) {
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    accountId = rs.getInt("account_id");
                    balance = rs.getDouble("balance");
                } else {
                    throw new Exception("Account not found for user");
                }
            }

            // validate balance
            if ("DEBIT".equalsIgnoreCase(type) && balance < amount) {
                throw new Exception("Insufficient Balance");
            }
            if ("TRANSFER".equalsIgnoreCase(type) && balance < amount) {
                throw new Exception("Insufficient Balance for Transfer");
            }

            // update sender balance
            double newBalance = balance;
            if ("CREDIT".equalsIgnoreCase(type)) newBalance += amount;
            else if ("DEBIT".equalsIgnoreCase(type)) newBalance -= amount;
            else if ("TRANSFER".equalsIgnoreCase(type)) newBalance -= amount;

            try (PreparedStatement ps = conn.prepareStatement(
                    "UPDATE accounts SET balance=? WHERE account_id=?")) {
                ps.setDouble(1, newBalance);
                ps.setInt(2, accountId);
                ps.executeUpdate();
            }

            // insert sender transaction
            try (PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO transactions(account_id, txn_type, amount, to_account) VALUES (?,?,?,?)")) {
                ps.setInt(1, accountId);
                ps.setString(2, type.toUpperCase());
                ps.setDouble(3, amount);
                ps.setString(4, toAcc);
                ps.executeUpdate();
            }

            // If Transfer, credit recipient
            if ("TRANSFER".equalsIgnoreCase(type) && toAcc != null && !toAcc.isEmpty()) {
                int recipientAccountId = 0;

                // update recipient balance
                String updateTarget = "UPDATE accounts SET balance=balance+? WHERE account_number=?";
                try (PreparedStatement ps = conn.prepareStatement(updateTarget)) {
                    ps.setDouble(1, amount);
                    ps.setString(2, toAcc);
                    int rows = ps.executeUpdate();
                    if (rows == 0) {
                        throw new Exception("Recipient account not found");
                    }
                }

                // find recipient account_id
                String findRecipient = "SELECT account_id FROM accounts WHERE account_number=?";
                try (PreparedStatement ps = conn.prepareStatement(findRecipient)) {
                    ps.setString(1, toAcc);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        recipientAccountId = rs.getInt("account_id");
                    }
                }

                // insert recipient CREDIT transaction
                if (recipientAccountId != 0) {
                    try (PreparedStatement ps = conn.prepareStatement(
                            "INSERT INTO transactions(account_id, txn_type, amount, to_account) VALUES (?,?,?,?)")) {
                        ps.setInt(1, recipientAccountId);
                        ps.setString(2, "CREDIT");
                        ps.setDouble(3, amount);
                        ps.setString(4, "From Transfer");
                        ps.executeUpdate();
                    }
                }
            }

            conn.commit();
        } catch (Exception e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) conn.close();
        }
    }

    // ✅ Helper: Map ResultSet → Transaction
    private Transaction extractTransaction(ResultSet rs) throws SQLException {
        Transaction t = new Transaction();
        t.setTxnId(rs.getInt("txn_id"));
        t.setAccountId(rs.getInt("account_id"));
        t.setAccountNumber(rs.getString("account_number")); 
        t.setTxnType(rs.getString("txn_type"));
        t.setAmount(rs.getDouble("amount"));
        t.setToAccount(rs.getString("to_account"));
        t.setTxnDate(rs.getTimestamp("txn_date"));
        // ✅ Now also set User Name
        try {
            String first = rs.getString("first_name");
            String last = rs.getString("last_name");
            if (first != null && last != null) {
                t.setUserName(first + " " + last);
            }
        } catch (SQLException ignored) {}
        return t;
    }
 // ✅ Search by User Name
    public List<Transaction> getTransactionsByUserName(String userName) throws Exception {
        List<Transaction> list = new ArrayList<>();
        String sql = "SELECT t.*, a.account_number, CONCAT(u.firstname, ' ', u.lastname) AS user_name " +
                     "FROM transactions t " +
                     "JOIN accounts a ON t.account_id=a.account_id " +
                     "JOIN users u ON a.user_id=u.user_id " +
                     "WHERE CONCAT(u.firstname, ' ', u.lastname) LIKE ? " +
                     "ORDER BY t.txn_date DESC";

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + userName + "%"); // partial match
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Transaction t = extractTransaction(rs);
                t.setUserName(rs.getString("user_name"));
                list.add(t);
            }
        }
        return list;
    }

}
