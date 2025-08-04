<%-- 
    Document   : edit_member_profile
    Created on : Jul 22, 2025, 1:26:54 PM
    Author     : Dell
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, db.DataBaseConnection" %>
<%@ page session="true" %>
<%
    String nic = (String) session.getAttribute("NIC");
    if (nic == null) {
        response.sendRedirect("member_login.jsp");
        return;
    }

    String name = "";
    String phone = "";
    String password = "";

    if (request.getMethod().equals("POST")) {
        name = request.getParameter("name");
        phone = request.getParameter("phone");
        password = request.getParameter("password");

        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement(
                "UPDATE Member SET name=?, phone=?, password=? WHERE NIC=?"
            );
            pst.setString(1, name);
            pst.setString(2, phone);
            pst.setString(3, password);
            pst.setString(4, nic);
            int updated = pst.executeUpdate();
            if (updated > 0) {
%>
                <div class="alert success">✅ Profile updated successfully!</div>
<%
            }
            con.close();
        } catch (Exception e) {
%>
            <div class="alert error"> Error: <%= e.getMessage() %></div>
<%
        }
    } else {
        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement(
                "SELECT name, phone, password FROM Member WHERE NIC=?"
            );
            pst.setString(1, nic);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
                phone = rs.getString("phone");
                password = rs.getString("password");
            }
            con.close();
        } catch (Exception e) {
%>
            <div class="alert error"> Error: <%= e.getMessage() %></div>
<%
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 40px;
            display: flex;
            justify-content: center;
        }

        .container {
            background: white;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 500px;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            font-weight: bold;
            margin-top: 15px;
            display: block;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #007BFF;
            color: white;
            padding: 12px;
            margin-top: 25px;
            width: 100%;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #007BFF;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .alert {
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 6px;
            text-align: center;
        }

        .alert.success {
            background-color: #d4edda;
            color: #155724;
        }

        .alert.error {
            background-color: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Your Profile</h2>
        <form method="post">
            <label for="name">Full Name:</label>
            <input type="text" name="name" id="name" value="<%= name %>" required>

            <label for="phone">Phone Number:</label>
            <input type="text" name="phone" id="phone" value="<%= phone %>" required>

            <label for="password">Password:</label>
            <input type="password" name="password" id="password" value="<%= password %>" required>

            <input type="submit" value="Update Profile">
        </form>

        <a href="member_dashboard.jsp" class="back-link">⬅ Back to Dashboard</a>
    </div>
</body>
</html>
