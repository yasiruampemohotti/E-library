<%-- 
    Document   : edit_librarian_profile
    Created on : Jul 22, 2025, 1:34:21 PM
    Author     : Dell
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, db.DataBaseConnection" %>
<%@ page session="true" %>

<%
    String userID = (String) session.getAttribute("userID");
    if (userID == null) {
        response.sendRedirect("librarian_login.jsp");
        return;
    }

    String name = "";
    String phone = "";
    String password = "";
    String employeeID = "";
    String message = null;
    String error = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        name = request.getParameter("name");
        phone = request.getParameter("phone");
        password = request.getParameter("password");
        employeeID = request.getParameter("employeeID");

        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement(
                "UPDATE Librarian SET name=?, phone=?, password=?, employeeID=? WHERE userID=?"
            );
            pst.setString(1, name);
            pst.setString(2, phone);
            pst.setString(3, password);
            pst.setString(4, employeeID);
            pst.setString(5, userID);

            int updated = pst.executeUpdate();
            if (updated > 0) {
                message = "Profile updated successfully!";
            }
            con.close();
        } catch (Exception e) {
            error = "Error: " + e.getMessage();
        }
    } else {
        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement(
                "SELECT name, phone, password, employeeID FROM Librarian WHERE userID=?"
            );
            pst.setString(1, userID);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
                phone = rs.getString("phone");
                password = rs.getString("password");
                employeeID = rs.getString("employeeID");
            }
            con.close();
        } catch (Exception e) {
            error = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: #eef2f5;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 600px;
            margin: 50px auto;
            background-color: #ffffff;
            padding: 30px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        form input[type="text"],
        form input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        form input[type="submit"] {
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            border: none;
            color: white;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        form input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .message {
            color: green;
            text-align: center;
            margin-top: 15px;
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 15px;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            text-decoration: none;
            color: #007bff;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Your Profile</h2>

        <% if (message != null) { %>
            <div class="message"><%= message %></div>
        <% } %>
        <% if (error != null) { %>
            <div class="error"><%= error %></div>
        <% } %>

        <form method="post">
            <input type="text" name="name" placeholder="Name" value="<%= name %>" required>
            <input type="text" name="phone" placeholder="Phone" value="<%= phone %>" required>
            <input type="password" name="password" placeholder="Password" value="<%= password %>" required>
            <input type="text" name="employeeID" placeholder="Employee ID" value="<%= employeeID %>" required>
            <input type="submit" value="Update Profile">
        </form>

        <a class="back-link" href="librarian_dashboard.jsp">← Back to Dashboard</a>
    </div>
</body>
</html>
