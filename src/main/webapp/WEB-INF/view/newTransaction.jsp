<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>New Transaction</title>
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
        .form-box {
            background: white;
            padding: 30px;
            border-radius: 12px;
            width: 420px;
            margin: 60px auto 20px auto;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.1);
            flex: 1;
        }
        h2 {
            color: #0d6efd;
            font-weight: 700;
            text-align: center;
            margin-bottom: 20px;
        }
        .msg {
            font-weight: bold;
            text-align: center;
        }
        .success { color: green; }
        .error { color: red; }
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

    <script>
        function toggleToAccount() {
            let type = document.getElementById("txnType").value;
            let toAcc = document.getElementById("toAccount");
            if (type === "TRANSFER") {
                toAcc.disabled = false;
            } else {
                toAcc.disabled = true;
                toAcc.value = "";
            }
        }
    </script>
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

<!-- ✅ Transaction Form -->
<div class="form-box">
    <h2>Make a Transaction</h2>

    <% if (request.getAttribute("msg") != null) { %>
        <p class="msg <%= (request.getAttribute("msg").toString().contains("✅")) ? "success" : "error" %>">
            <%= request.getAttribute("msg") %>
        </p>
    <% } %>

    <form method="post" action="<%= request.getContextPath() %>/newTransaction">
        <div class="mb-3">
            <label class="form-label">Transaction Type</label>
            <select class="form-select" id="txnType" name="txnType" required onchange="toggleToAccount()">
                <option value="CREDIT">Credit</option>
                <option value="DEBIT">Debit</option>
                <option value="TRANSFER">Transfer</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Amount</label>
            <input type="number" class="form-control" name="amount" step="0.01" required>
        </div>

        <div class="mb-3">
            <label class="form-label">To Account (for Transfer)</label>
            <input type="text" class="form-control" id="toAccount" name="toAccount" placeholder="Enter account number if Transfer" disabled>
        </div>

        <button type="submit" class="btn btn-primary w-100">Submit</button>
    </form>
</div>

<!-- ✅ Footer -->
<footer>
    <p class="mb-0">&copy; 2025 BankApp | All Rights Reserved</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
