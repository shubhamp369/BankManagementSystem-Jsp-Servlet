<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Customer</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .form-container {
            max-width: 600px;
            margin: 40px auto;
            padding: 40px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #0d6efd;
            font-weight: 700;
            margin-bottom: 25px;
        }
        .btn-primary {
            background: #0d6efd;
            border: none;
        }
        .btn-primary:hover {
            background: #084298;
        }
        .password-toggle {
            cursor: pointer;
        }
        footer {
            margin-top: auto;
            background: #000;   /* ✅ Black footer */
            color: #fff;
            text-align: center;
            padding: 14px 0;
            font-size: 15px;
            letter-spacing: 0.5px;
        }
        .nav-link {
            color: #e9ecef !important;
            opacity: 0.8;
            transition: 0.2s;
        }
        .nav-link:hover {
            opacity: 1;
        }
        .nav-link.active {
            font-weight: bold;
            color: #fff !important;
            border-bottom: 2px solid #fff;
            opacity: 1;
        }
    </style>
</head>
<body>

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="adminDashboard">🏦 BankApp</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
            
            	<li class="nav-item"><a class="nav-link ${activePage == 'adminHome' ? 'active' : ''}" href="adminHome">Dashboard</a></li>
            	

                <li class="nav-item">
                    <a class="nav-link" href="viewCustomers">View Customers</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="viewTransactions">View Transactions</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="addCustomer">Add Customer</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link text-warning fw-bold" href="logout">Logout</a>
                </li>

            </ul>
        </div>
    </div>
</nav>

<!-- ✅ Main Content -->
<div class="form-container">
    <h2>Add New Customer</h2>

    <!-- ✅ Show message from servlet -->
    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="alert alert-info text-center"><%= msg %></div>
    <% } %>

    <form action="addCustomer" method="post">
        <div class="mb-3">
            <label for="firstName" class="form-label">First Name</label>
            <input type="text" class="form-control" id="firstName" name="firstName" required>
        </div>

        <div class="mb-3">
            <label for="lastName" class="form-label">Last Name</label>
            <input type="text" class="form-control" id="lastName" name="lastName" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email Address</label>
            <input type="email" class="form-control" id="email" name="email" required>
        </div>

        <!-- Password with eye toggle -->
        <div class="mb-3 position-relative">
            <label for="password" class="form-label">Password</label>
            <div class="input-group">
                <input type="password" class="form-control" id="password" name="password" required>
                <span class="input-group-text bg-white password-toggle" onclick="togglePassword()">
                    <i class="bi bi-eye-fill" id="eyeIcon" style="color:black;"></i>
                </span>
            </div>
        </div>

        <button type="submit" class="btn btn-primary w-100">Add Customer</button>
    </form>
</div>

<!-- ✅ Footer -->
<footer>
    <p class="mb-0">&copy; 2025 BankApp. All Rights Reserved.</p>
</footer>

<!-- JS for password toggle -->
<script>
    function togglePassword() {
        const passwordField = document.getElementById("password");
        const eyeIcon = document.getElementById("eyeIcon");
        if (passwordField.type === "password") {
            passwordField.type = "text";
            eyeIcon.classList.remove("bi-eye-fill");
            eyeIcon.classList.add("bi-eye-slash-fill");
        } else {
            passwordField.type = "password";
            eyeIcon.classList.remove("bi-eye-slash-fill");
            eyeIcon.classList.add("bi-eye-fill");
        }
    }
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
