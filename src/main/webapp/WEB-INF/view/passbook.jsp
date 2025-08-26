<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Passbook</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .container-box {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            width: 90%;
            max-width: 900px;
            margin: 60px auto 20px auto;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.1);
            flex: 1;
        }
        h2 {
            color: #0d6efd;
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
        }
        .msg {
            text-align: center;
            font-weight: bold;
            margin: 10px 0;
        }
        footer {
            background: #000;
            color: #fff;
            text-align: center;
            padding: 14px 0;
            margin-top: auto;
        }
        /* Navbar */
        .navbar {
            background-color: #007bff !important;
        }
        .navbar .nav-link {
            color: white !important;
            opacity: 0.8;
            margin: 0 8px;
            font-weight: 500;
            transition: all 0.2s ease-in-out;
        }
        .navbar .nav-link:hover {
            opacity: 1;
        }
        .navbar .nav-link.active {
            font-weight: bold;
            opacity: 1;
            border-bottom: 2px solid white;
        }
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
		 <li class="nav-item"><a class="nav-link" href="customerHome">Dashboard</a></li>
        <li class="nav-item">
          <a class="nav-link ${activePage == 'newTransaction' ? 'active' : ''}" href="newTransaction">New Transaction</a>
        </li>

        <li class="nav-item">
          <a class="nav-link ${activePage == 'passbook' ? 'active' : ''}" href="passbook">Passbook</a>
        </li>

        <li class="nav-item">
          <a class="nav-link ${activePage == 'editProfile' ? 'active' : ''}" href="editProfile">Edit Profile</a>
        </li>

        <li class="nav-item">
          <a class="nav-link text-white fw-bold" href="logout">Logout</a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<!-- ✅ Passbook Content -->
<div class="container-box">
    <h2>My Passbook</h2>

    <!-- Date Filter Form -->
    <form method="get" action="passbook" class="row g-3 justify-content-center mb-4">
        <div class="col-md-4">
            <label class="form-label">From</label>
            <input type="date" class="form-control" name="fromDate"
                   value="<%= request.getParameter("fromDate") != null ? request.getParameter("fromDate") : "" %>" required>
        </div>
        <div class="col-md-4">
            <label class="form-label">To</label>
            <input type="date" class="form-control" name="toDate"
                   value="<%= request.getParameter("toDate") != null ? request.getParameter("toDate") : "" %>" required>
        </div>
        <div class="col-md-2 align-self-end">
            <button type="submit" class="btn btn-primary w-100">Filter</button>
        </div>
    </form>

    <!-- Show message if exists -->
    <% if (request.getAttribute("msg") != null) { %>
        <p class="msg text-danger"><%= request.getAttribute("msg") %></p>
    <% } %>

    <!-- Transaction Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover text-center align-middle">
            <thead class="table-primary">
                <tr>
                    <th>Txn ID</th>
                    <th>Type</th>
                    <th>Amount</th>
                    <th>To Account</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
            <%
                java.util.List<com.aurionpro.model.Transaction> txns =
                        (java.util.List<com.aurionpro.model.Transaction>) request.getAttribute("transactions");

                if (txns != null && !txns.isEmpty()) {
                    for (com.aurionpro.model.Transaction t : txns) {
            %>
                <tr>
                    <td><%= t.getTxnId() %></td>
                    <td><%= t.getTxnType() %></td>
                    <td><%= t.getAmount() %></td>
                    <td><%= (t.getToAccount() != null) ? t.getToAccount() : "-" %></td>
                    <td><%= t.getTxnDate() %></td>
                </tr>
            <%      }
                } else { %>
                <tr><td colspan="5" class="text-muted">No transactions found.</td></tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>

<!-- ✅ Footer -->
<footer>
    <p class="mb-0">&copy; 2025 BankApp | All Rights Reserved</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
