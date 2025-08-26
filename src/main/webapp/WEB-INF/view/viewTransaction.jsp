<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.aurionpro.model.Transaction" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Transactions</title>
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
    <a class="navbar-brand fw-bold text-white" href="adminHome">🏦 BankApp</a>
    <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="adminHome">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="viewCustomers">View Customers</a></li>
        <li class="nav-item"><a class="nav-link active" href="viewTransactions">View Transactions</a></li>
        <li class="nav-item"><a class="nav-link" href="addCustomer">Add Customer</a></li>
        <li class="nav-item"><a class="nav-link text-white fw-bold" href="logout">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- ✅ Transactions -->
<div class="container container-box">
    <h2 class="text-center text-primary fw-bold mb-4">Transaction History</h2>

    <!-- ✅ Search by Account Number -->
    <form method="get" action="viewTransactions" class="row g-3 mb-4 justify-content-center">
        <div class="col-md-4">
            <input type="text" class="form-control" name="accountNumber" placeholder="Enter Account Number to search"
                   value="<%= request.getParameter("accountNumber") != null ? request.getParameter("accountNumber") : "" %>">
        </div>
        <div class="col-md-2">
            <button type="submit" class="btn btn-primary w-100">Search</button>
        </div>
    </form>

    <!-- ✅ Message -->
    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="alert alert-info text-center"><%= msg %></div>
    <% } %>

    <!-- ✅ Transaction Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover text-center align-middle shadow-sm">
            <thead class="table-primary">
                <tr>
                    <th>Txn ID</th>
                    <th>Account Number</th>
                    <th>User Name</th> <!-- ✅ Added -->
                    <th>Type</th>
                    <th>Amount</th>
                    <th>To Account</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Transaction> txns = (List<Transaction>) request.getAttribute("txns");
                    if (txns != null && !txns.isEmpty()) {
                        for (Transaction t : txns) {
                %>
                <tr>
                    <td><%= t.getTxnId() %></td>
                    <td><%= t.getAccountNumber() %></td>
                    <td><%= t.getUserName() %></td> <!-- ✅ Show User Name -->
                    <td>
                        <% if("CREDIT".equalsIgnoreCase(t.getTxnType())) { %>
                            <span class="badge bg-success">CREDIT</span>
                        <% } else if("DEBIT".equalsIgnoreCase(t.getTxnType())) { %>
                            <span class="badge bg-danger">DEBIT</span>
                        <% } else { %>
                            <span class="badge bg-warning text-dark">TRANSFER</span>
                        <% } %>
                    </td>
                    <td>₹ <%= t.getAmount() %></td>
                    <td><%= (t.getToAccount() != null) ? t.getToAccount() : "-" %></td>
                    <td><%= t.getTxnDate() %></td>
                </tr>
                <%      }
                    } else { %>
                <tr><td colspan="7" class="text-muted">No transactions found.</td></tr>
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
