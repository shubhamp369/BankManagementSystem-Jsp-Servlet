package com.aurionpro.dao;

import java.sql.*;
import java.util.*;
import javax.naming.InitialContext;
import javax.sql.DataSource;

import com.aurionpro.model.User;

public class CustomerDAO {
    private DataSource dataSource;

    public CustomerDAO() throws Exception {
        dataSource = (DataSource) new InitialContext().lookup("java:comp/env/jdbc/bankdb");
    }

    // ✅ Insert new customer and create account
    public void addCustomer(User user) throws Exception {
        String insertUser = "INSERT INTO users(first_name, last_name, email, password, role) VALUES (?,?,?,?,?)";
        String insertAccount = "INSERT INTO accounts(account_number, user_id, balance) VALUES (?, ?, ?)";

        try (Connection conn = dataSource.getConnection()) {
            conn.setAutoCommit(false);

            int userId;
            try (PreparedStatement ps = conn.prepareStatement(insertUser, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, user.getFirstName());
                ps.setString(2, user.getLastName());
                ps.setString(3, user.getEmail());
                ps.setString(4, user.getPassword()); // already hashed
                ps.setString(5, user.getRole());
                ps.executeUpdate();

                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) {
                    userId = keys.getInt(1);
                } else {
                    throw new Exception("User insert failed!");
                }
            }

            // generate random account number
            String accNo = "AC" + System.currentTimeMillis();

            try (PreparedStatement ps = conn.prepareStatement(insertAccount)) {
                ps.setString(1, accNo);
                ps.setInt(2, userId);
                ps.setDouble(3, 0.0); // starting balance
                ps.executeUpdate();
            }

            conn.commit();
        }
    }

    // ✅ Fetch all customers
    public List<User> getAllCustomers() throws Exception {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role='CUSTOMER'";
        try (Connection conn = dataSource.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                User u = new User();
                u.setUserId(rs.getInt("user_id"));
                u.setFirstName(rs.getString("first_name"));
                u.setLastName(rs.getString("last_name"));
                u.setEmail(rs.getString("email"));
                u.setRole(rs.getString("role"));
                list.add(u);
            }
        }
        return list;
    }

    // ✅ Update existing customer
    public void updateCustomer(User user) throws Exception {
        String sql = "UPDATE users SET first_name=?, last_name=?, email=?, password=? WHERE user_id=?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getFirstName());
            ps.setString(2, user.getLastName());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPassword()); // hashed password
            ps.setInt(5, user.getUserId());
            ps.executeUpdate();
        }
    }

    // ✅ Delete customer (and their accounts)
    public void deleteCustomer(int userId) throws Exception {
        String deleteAccounts = "DELETE FROM accounts WHERE user_id=?";
        String deleteUser = "DELETE FROM users WHERE user_id=?";

        try (Connection conn = dataSource.getConnection()) {
            conn.setAutoCommit(false);

            try (PreparedStatement ps1 = conn.prepareStatement(deleteAccounts)) {
                ps1.setInt(1, userId);
                ps1.executeUpdate();
            }

            try (PreparedStatement ps2 = conn.prepareStatement(deleteUser)) {
                ps2.setInt(1, userId);
                ps2.executeUpdate();
            }

            conn.commit();
        }
    }
}
