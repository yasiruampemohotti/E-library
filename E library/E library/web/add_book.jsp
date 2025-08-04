<%-- 
    Document   : add_book
    Created on : Jul 22, 2025, 11:14:10 PM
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

    String message = "";

    if (request.getMethod().equals("POST")) {
        String bookID = request.getParameter("bookID");
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String genre = request.getParameter("genre");
        int copies = Integer.parseInt(request.getParameter("copies"));

        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement("INSERT INTO Books VALUES (?, ?, ?, ?, ?)");
            pst.setString(1, bookID);
            pst.setString(2, title);
            pst.setString(3, author);
            pst.setString(4, genre);
            pst.setInt(5, copies);
            pst.executeUpdate();
            message = "✅ Book added successfully!";
            con.close();
        } catch (Exception e) {
            message = "❌ Error: " + e.getMessage();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Book</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;600&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 20px;
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(to right, #f7f9fc, #e6ecf1);
            color: #2c3e50;
        }

        .container {
            max-width: 500px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 600;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 10px;
            font-weight: 500;
        }

        input[type="text"],
        input[type="number"] {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        input[type="submit"] {
            margin-top: 20px;
            padding: 12px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #3498db;
            text-decoration: none;
            font-weight: 500;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .message {
            margin-top: 15px;
            text-align: center;
            font-weight: 500;
        }

        .success {
            color: green;
        }

        .error {
            color: red;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Add New Book</h2>

    <% if (!message.isEmpty()) { %>
        <div class="message <%= message.startsWith("✅") ? "success" : "error" %>">
            <%= message %>
        </div>
    <% } %>

    <form method="post">
        <label for="bookID">Book ID:</label>
        <input type="text" name="bookID" id="bookID" required>

        <label for="title">Title:</label>
        <input type="text" name="title" id="title" required>

        <label for="author">Author:</label>
        <input type="text" name="author" id="author" required>

        <label for="genre">Genre:</label>
        <input type="text" name="genre" id="genre" required>

        <label for="copies">Copies Available:</label>
        <input type="number" name="copies" id="copies" required>

        <input type="submit" value="Add Book">
    </form>

    <a href="librarian_dashboard.jsp" class="back-link">← Back to Dashboard</a>
</div>

</body>
</html>
