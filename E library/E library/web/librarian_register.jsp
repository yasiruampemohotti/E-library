<%-- 
    Document   : librarian_register
    Created on : Jul 22, 2025, 9:34:55 PM
    Author     : Dell
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="db.DataBaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Librarian Register</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Roboto', sans-serif;
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 420px;
        }

        h2 {
            text-align: center;
            margin-bottom: 24px;
            color: #2c3e50;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
            transition: border 0.3s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #3498db;
            outline: none;
        }

        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background-color: #3498db;
            color: white;
            border: none;
            font-size: 16px;
            font-weight: bold;
            border-radius: 6px;
            margin-top: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        .message {
            margin-top: 20px;
            text-align: center;
            font-weight: bold;
        }

        .success {
            color: #27ae60;
        }

        .error {
            color: #c0392b;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #3498db;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Librarian Registration</h2>

    <%-- Server-side processing --%>
    <%
        if (request.getMethod().equalsIgnoreCase("POST")) {
            String userID = request.getParameter("userID");
            String name = request.getParameter("name");
            String password = request.getParameter("password");
            String phone = request.getParameter("phone");
            String employeeID = request.getParameter("employeeID");

            try {
                Connection con = DataBaseConnection.initializeDatabase();
                PreparedStatement pst = con.prepareStatement("INSERT INTO Librarian VALUES (?, ?, ?, ?, ?)");
                pst.setString(1, userID);
                pst.setString(2, name);
                pst.setString(3, employeeID);
                pst.setString(4, phone);
                pst.setString(5, password);
                pst.executeUpdate();
    %>
                <div class="message success">Registration successful!</div>
    <%
            } catch (Exception e) {
    %>
                <div class="message error">Error: <%= e.getMessage() %></div>
    <%
            }
        }
    %>

    <form method="post">
        <input type="text" name="userID" placeholder="User ID" required>
        <input type="text" name="name" placeholder="Name" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="text" name="phone" placeholder="Phone" required>
        <input type="text" name="employeeID" placeholder="Employee ID" required>
        <input type="submit" value="Register">
    </form>

    <a href="index.html">← Back to Home</a>
</div>

</body>
</html>
