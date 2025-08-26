<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="com.aurionpro.model.User" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Customer Dashboard</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #eaf1ff, #f9fbff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .dashboard-container {
            max-width: 900px;
            margin: 60px auto 20px auto;
            padding: 40px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            flex: 1;
        }
        h2 {
            color: #0d6efd;
            font-weight: 700;
            margin-bottom: 30px;
            text-align: center;
        }
        .card {
            border-radius: 12px;
            transition: transform 0.2s ease-in-out;
            cursor: pointer;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        .card h5 {
            font-weight: 600;
        }
        .logout-btn {
            margin-top: 25px;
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
    <a class="navbar-brand fw-bold text-white" href="customerDashboard">💳 BankApp</a>
    <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">

        <li class="nav-item">
          <a class="nav-link ${activePage == 'newTransaction' ? 'active' : ''}" href="newTransaction">Make Transaction</a>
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

<!-- ✅ Customer Dashboard Content -->
<div class="dashboard-container">
    <h2>
      Welcome, <%= ((User) session.getAttribute("user")).getFirstName() %>!
    </h2>

    <div class="row g-4">
        <div class="col-md-6">
            <a href="newTransaction" class="text-decoration-none">
                <div class="card p-4 text-center bg-light border-0">
                    <h5 class="text-success">💸 Make a Transaction</h5>
                    <p class="text-muted mb-0">Transfer money securely to another account.</p>
                </div>
            </a>
        </div>

        <div class="col-md-6">
            <a href="passbook" class="text-decoration-none">
                <div class="card p-4 text-center bg-light border-0">
                    <h5 class="text-primary">📖 View Passbook</h5>
                    <p class="text-muted mb-0">Check your transaction history anytime.</p>
                </div>
            </a>
        </div>

        <div class="col-md-6">
            <a href="editProfile" class="text-decoration-none">
                <div class="card p-4 text-center bg-light border-0">
                    <h5 class="text-warning">👤 Edit Profile</h5>
                    <p class="text-muted mb-0">Update your personal information & password.</p>
                </div>
            </a>
        </div>

        <div class="col-md-6">
            <a href="logout" class="text-decoration-none">
                <div class="card p-4 text-center bg-light border-0">
                    <h5 class="text-danger">🚪 Logout</h5>
                    <p class="text-muted mb-0">Securely log out from your account.</p>
                </div>
            </a>
        </div>
    </div>

    <div class="logout-btn text-center">
        <a href="logout" class="btn btn-danger px-4 py-2">Logout</a>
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
