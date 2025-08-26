<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.aurionpro.model.User" %>
<%
    User customer = (User) request.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Customer</title>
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
            max-width: 500px;
            margin: 60px auto 20px auto;
            padding: 30px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.1);
            flex: 1;
        }
        h2 {
            color: #0d6efd;
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
        }
        input, button {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
        }
        button {
            background: #0d6efd;
            border: none;
            color: #fff;
            font-weight: 500;
            border-radius: 6px;
            transition: 0.2s ease-in-out;
        }
        button:hover {
            background: #084298;
        }
        .back-link {
            display: inline-block;
            margin-top: 12px;
            text-decoration: none;
            color: #0d6efd;
            font-weight: 500;
        }
        footer {
            background: #000;
            color: #fff;
            text-align: center;
            padding: 14px 0;
            margin-top: auto;
        }

        /* ✅ Navbar Styling */
        .navbar {
            background-color: #007bff !important;
        }
        .navbar .nav-link {
            color: white !important;
            opacity: 0.8;
            font-weight: 500;
            margin: 0 8px;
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

        <li class="nav-item">
          <a class="nav-link ${activePage == 'viewCustomers' ? 'active' : ''}" href="viewCustomers">View Customers</a>
        </li>

        <li class="nav-item">
          <a class="nav-link ${activePage == 'viewTransactions' ? 'active' : ''}" href="viewTransactions">View Transactions</a>
        </li>

        <li class="nav-item">
          <a class="nav-link ${activePage == 'addCustomer' ? 'active' : ''}" href="addCustomer">Add Customer</a>
        </li>

        <li class="nav-item">
          <a class="nav-link text-white fw-bold" href="logout">Logout</a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<!-- ✅ Edit Customer Form -->
<div class="container-box">
    <h2>Edit Customer</h2>
    <form action="editCustomer" method="post">
        <input type="hidden" name="userId" value="<%= customer.getUserId() %>" />

        <div class="mb-3">
            <label class="form-label">First Name</label>
            <input type="text" class="form-control" name="firstName" value="<%= customer.getFirstName() %>" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Last Name</label>
            <input type="text" class="form-control" name="lastName" value="<%= customer.getLastName() %>" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" class="form-control" name="email" value="<%= customer.getEmail() %>" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" class="form-control" name="password" placeholder="Enter new password" required />
        </div>

        <button type="submit" class="btn btn-primary">Update Customer</button>
    </form>

    <p class="text-danger mt-2">
        <%= request.getAttribute("msg") != null ? request.getAttribute("msg") : "" %>
    </p>

    <a href="viewCustomers" class="back-link">⬅ Back to Customers</a>
</div>

<!-- ✅ Footer -->
<footer>
    <p class="mb-0">&copy; 2025 BankApp | All Rights Reserved</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
