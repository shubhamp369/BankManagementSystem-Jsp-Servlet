<%@ page import="com.aurionpro.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Profile</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .form-container {
            max-width: 500px;
            margin: 60px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.1);
            flex: 1;
        }
        h2 {
            color: #0d6efd;
            font-weight: 600;
            margin-bottom: 25px;
            text-align: center;
        }
        .btn-custom {
            width: 100%;
            font-weight: 500;
        }
        .msg {
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }
        footer {
            background: #000;
            color: #fff;
            text-align: center;
            padding: 14px 0;
            margin-top: auto;
        }
        .navbar {
            background-color: #007bff;
        }
        .navbar .nav-link {
            color: white !important;
            margin-right: 15px;
        }
        .navbar .nav-link.active {
            font-weight: bold;
            border-bottom: 2px solid white;
        }
    </style>
</head>
<body>

<!-- ✅ Same Navbar UI -->
<nav class="navbar navbar-expand-lg">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold text-white" href="customerHome"> BankApp</a>
    <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
      <li class="nav-item"><a class="nav-link" href="customerHome">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="newTransaction">New Transaction</a></li>
        <li class="nav-item"><a class="nav-link" href="passbook">Passbook</a></li>
        <li class="nav-item"><a class="nav-link active" href="editProfile">Edit Profile</a></li>
        <li class="nav-item"><a class="nav-link text-warning fw-bold" href="logout">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- ✅ Edit Profile Form -->
<div class="form-container">
    <h2>Edit Profile</h2>
    
    <form action="editProfile" method="post">
        <div class="mb-3">
            <label class="form-label">First Name</label>
            <input type="text" class="form-control" name="firstName" value="<%= user.getFirstName() %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Last Name</label>
            <input type="text" class="form-control" name="lastName" value="<%= user.getLastName() %>" required>
        </div>

        <!-- Password with eye toggle -->
        <div class="mb-3 position-relative">
            <label class="form-label">Password</label>
            <div class="input-group">
                <input type="password" class="form-control" id="password" name="password" value="<%= user.getPassword() %>" required>
                <span class="input-group-text bg-white" onclick="togglePassword()">
                    👁
                </span>
            </div>
        </div>

        <button type="submit" class="btn btn-primary btn-custom">Update Profile</button>
    </form>

    <div class="msg text-success">
        ${msg}
    </div>
</div>

<!-- ✅ Footer -->
<footer>
    <p class="mb-0">&copy; 2025 BankApp | All Rights Reserved</p>
</footer>

<!-- JS for password toggle -->
<script>
    function togglePassword() {
        const passwordField = document.getElementById("password");
        if (passwordField.type === "password") {
            passwordField.type = "text";
        } else {
            passwordField.type = "password";
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
