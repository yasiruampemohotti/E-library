<%-- 
    Document   : update_book
    Created on : Jul 22, 2025, 11:10:53 PM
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

    String bookID = request.getParameter("bookID") != null ? request.getParameter("bookID") : "";
    String title = "";
    String author = "";
    String genre = "";
    int copies = 0;

    if ("GET".equalsIgnoreCase(request.getMethod()) && request.getParameter("load") != null && !bookID.isEmpty()) {
        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement("SELECT * FROM Books WHERE bookID=?");
            pst.setString(1, bookID);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                title = rs.getString("title");
                author = rs.getString("author");
                genre = rs.getString("genre");
                copies = rs.getInt("copiesAvailable");
            } else {
                request.setAttribute("error", "No book found with ID: " + bookID);
            }
            con.close();
        } catch (Exception e) {
            request.setAttribute("error", "Error loading book: " + e.getMessage());
        }
    }

    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("bookID") != null) {
        bookID = request.getParameter("bookID").trim();
        title = request.getParameter("title");
        author = request.getParameter("author");
        genre = request.getParameter("genre");
        copies = Integer.parseInt(request.getParameter("copies"));

        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement pst = con.prepareStatement(
                "UPDATE Books SET title=?, author=?, genre=?, copiesAvailable=? WHERE bookID=?"
            );
            pst.setString(1, title);
            pst.setString(2, author);
            pst.setString(3, genre);
            pst.setInt(4, copies);
            pst.setString(5, bookID);
            int updated = pst.executeUpdate();
            if (updated > 0) {
                request.setAttribute("message", "Book updated successfully!");
            } else {
                request.setAttribute("error", "No book updated. Check Book ID.");
            }
            con.close();
        } catch (Exception e) {
            request.setAttribute("error", "Error updating book: " + e.getMessage());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Book</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 500px;
            background: white;
            margin: 50px auto;
            padding: 30px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        form input[type="text"],
        form input[type="number"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        form input[type="submit"] {
            width: 100%;
            background-color: #007bff;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        form input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .message {
            text-align: center;
            margin: 10px 0;
            color: green;
        }

        .error {
            text-align: center;
            margin: 10px 0;
            color: red;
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
        <h2>Update Book</h2>

        <!-- Error / Success Messages -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
        <% } %>
        <% if (request.getAttribute("message") != null) { %>
            <div class="message"><%= request.getAttribute("message") %></div>
        <% } %>

        <!-- Load Book Form -->
        <form method="get">
            <input type="text" name="bookID" placeholder="Enter Book ID" value="<%= bookID %>" required>
            <input type="submit" name="load" value="Load Book">
        </form>

        <!-- Update Book Form -->
        <% if (!title.isEmpty()) { %>
        <form method="post">
            <input type="hidden" name="bookID" value="<%= bookID %>">
            <input type="text" name="title" value="<%= title %>" placeholder="Title" required>
            <input type="text" name="author" value="<%= author %>" placeholder="Author" required>
            <input type="text" name="genre" value="<%= genre %>" placeholder="Genre" required>
            <input type="number" name="copies" value="<%= copies %>" placeholder="Copies Available" required>
            <input type="submit" value="Update Book">
        </form>
        <% } %>

        <a class="back-link" href="librarian_dashboard.jsp">← Back to Dashboard</a>
    </div>
</body>
</html>

