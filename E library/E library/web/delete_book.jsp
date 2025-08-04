<%-- 
    Document   : delete_book
    Created on : Jul 22, 2025, 11:12:15 PM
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

    String message = null;
    String error = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String bookID = request.getParameter("bookID");
        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement("DELETE FROM Books WHERE bookID=?");
            pst.setString(1, bookID);
            int deleted = pst.executeUpdate();
            if (deleted > 0) {
                message = "Book deleted successfully!";
            } else {
                error = "No book found with ID: " + bookID;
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
    <title>Delete Book</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 500px;
            background-color: white;
            margin: 50px auto;
            padding: 30px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        form input[type="text"] {
            width: 100%;
            padding: 10px;
            margin: 15px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        form input[type="submit"] {
            width: 100%;
            background-color: #dc3545;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        form input[type="submit"]:hover {
            background-color: #c82333;
        }

        .message {
            color: green;
            text-align: center;
            margin: 10px 0;
        }

        .error {
            color: red;
            text-align: center;
            margin: 10px 0;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 15px;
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
        <h2>Delete Book</h2>

        <% if (message != null) { %>
            <div class="message"><%= message %></div>
        <% } %>
        <% if (error != null) { %>
            <div class="error"><%= error %></div>
        <% } %>

        <form method="post">
            <input type="text" name="bookID" placeholder="Enter Book ID to delete" required>
            <input type="submit" value="Delete Book">
        </form>

        <a class="back-link" href="librarian_dashboard.jsp">← Back to Dashboard</a>
    </div>
</body>
</html>
