<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.aurionpro.model.User" %>
<%
    List<User> customers = (List<User>) request.getAttribute("customers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Customers</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background:#f8f9fa; display:flex; flex-direction:column; min-height:100vh; }
        .container-box { flex:1; margin-top:40px; }
        footer { background:#000; color:#fff; text-align:center; padding:14px 0; margin-top:auto; }
        .navbar { background:#007bff !important; }
        .navbar .nav-link { color:white !important; opacity:0.8; margin:0 8px; }
        .navbar .nav-link.active, .navbar .nav-link:hover { opacity:1; font-weight:bold; border-bottom:2px solid white; }
    </style>
</head>
<body>

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold text-white" href="dashboard">🏦 BankApp</a>
    <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
      
      	<li class="nav-item"><a class="nav-link ${activePage == 'adminHome' ? 'active' : ''}" href="adminHome">Dashboard</a></li>
      	
        <li class="nav-item"><a class="nav-link ${activePage == 'viewCustomers' ? 'active' : ''}" href="viewCustomers">View Customers</a></li>
        <li class="nav-item"><a class="nav-link ${activePage == 'viewTransactions' ? 'active' : ''}" href="viewTransactions">View Transactions</a></li>
        <li class="nav-item"><a class="nav-link ${activePage == 'addCustomer' ? 'active' : ''}" href="addCustomer">Add Customer</a></li>
        <li class="nav-item"><a class="nav-link text-white fw-bold" href="logout">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- ✅ Customer Table -->
<div class="container container-box">
    <h2 class="text-center text-primary fw-bold mb-4">All Customers</h2>
    <div class="msg text-center text-success fw-bold mb-3">
        <%= request.getParameter("msg") != null ? request.getParameter("msg") : "" %>
    </div>
    <div class="table-responsive">
        <table class="table table-bordered table-hover text-center align-middle shadow-sm">
            <thead class="table-primary">
                <tr>
                    <th>ID</th><th>First Name</th><th>Last Name</th><th>Email</th><th>Role</th><th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% if (customers != null) {
                    for (User u : customers) { %>
                    <tr>
                        <td><%= u.getUserId() %></td>
                        <td><%= u.getFirstName() %></td>
                        <td><%= u.getLastName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getRole() %></td>
                        <td>
                            <a class="btn btn-success btn-sm" href="editCustomer?id=<%= u.getUserId() %>">Edit</a>
                            <a class="btn btn-danger btn-sm" href="deleteCustomer?id=<%= u.getUserId() %>" 
                               onclick="return confirm('Are you sure you want to delete this customer?');">Delete</a>
                        </td>
                    </tr>
                <% } } else { %>
                    <tr><td colspan="6" class="text-muted">No customers found.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<!-- ✅ Footer -->
<footer>
  <p class="mb-0">&copy; 2025 BankApp | All Rights Reserved</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
