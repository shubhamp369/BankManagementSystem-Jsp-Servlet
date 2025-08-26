<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Login - Banking App</title>
    <style>
        body { font-family: Arial; background-color: #f4f4f4; }
        .container { width: 350px; margin: 100px auto; padding: 20px; background: white; border-radius: 8px; box-shadow: 0px 0px 10px gray; }
        h2 { text-align: center; }
        input[type="text"], input[type="password"], input[type="email"] {
            width: 95%; padding: 10px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;
        }
        input[type="submit"] {
            width: 100%; background-color: #007bff; color: white; padding: 10px; border: none; border-radius: 4px;
        }
        input[type="submit"]:hover { background-color: #0056b3; }
        .error { color: red; text-align: center; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Login</h2>
        <form action="login" method="post">
            <input type="email" name="email" placeholder="Enter Email" required /><br/>
            <input type="password" name="password" placeholder="Enter Password" required /><br/>
            <input type="submit" value="Login"/>
        </form>
        <div class="error">
            <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
        </div>
    </div>
</body>
</html>
