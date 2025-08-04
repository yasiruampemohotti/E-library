<%-- 
    Document   : member_dashboard
    Created on : Jul 22, 2025, 10:52:51 AM
    Author     : Dell
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, db.DataBaseConnection" %>
<%@ page session="true" %>

<%
    String NIC = (String) session.getAttribute("NIC");
    String name = "Member";

    if (NIC != null) {
        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement ps = con.prepareStatement("SELECT name FROM Member WHERE NIC = ?");
            ps.setString(1, NIC);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
            }
            con.close();
        } catch (Exception e) {
            out.println("<div class='message error'>Error retrieving name: " + e.getMessage() + "</div>");
        }
    } else {
        response.sendRedirect("member_login.jsp");
        return;
    }

    if (request.getParameter("borrowBookID") != null) {
        String bookID = request.getParameter("borrowBookID");
        try {
            Connection conn = DataBaseConnection.initializeDatabase();
            PreparedStatement checkPs = conn.prepareStatement("SELECT copiesAvailable FROM Books WHERE bookID = ?");
            checkPs.setString(1, bookID);
            ResultSet rsCheck = checkPs.executeQuery();
            if (rsCheck.next()) {
                int available = rsCheck.getInt("copiesAvailable");
                if (available > 0) {
                    response.sendRedirect("borrow_book.jsp?bookID=" + bookID);
                } else {
%>
<div class="message error">Not enough copies available for Book ID: <%= bookID %></div>
<%
                }
            }
            conn.close();
        } catch (Exception e) {
            out.println("<div class='message error'>Error: " + e.getMessage() + "</div>");
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Member Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #3498db;
            color: white;
            padding: 12px 20px;
        }

        header h2 {
            margin: 0;
        }

        .logout-button {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 14px;
            border-radius: 5px;
            cursor: pointer;
        }

        .logout-button:hover {
            background-color: #c0392b;
        }

        .main-content {
            padding: 20px;
            text-align: center;
        }

        .dashboard-links {
            display: flex;
            justify-content: center;
            margin: 30px 0;
        }

        .card-link {
            background: #ffffff;
            padding: 20px 30px;
            margin: 10px;
            border-radius: 10px;
            text-decoration: none;
            color: #2c3e50;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            font-size: 18px;
            font-weight: bold;
        }

        .card-link:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .action-buttons {
            margin-bottom: 20px;
        }

        .action-buttons button {
            background-color: #3498db;
            color: white;
            padding: 10px 16px;
            margin: 5px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
        }

        .action-buttons button:hover {
            background-color: #2980b9;
        }

        table {
            border-collapse: collapse;
            width: 95%;
            margin: 0 auto;
            background-color: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #ecf0f1;
        }

        input[type="submit"] {
            background-color: #27ae60;
            color: white;
            padding: 6px 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #1e8449;
        }

        .message {
            text-align: center;
            padding: 10px;
            margin: 15px auto;
            width: 80%;
            border-radius: 5px;
        }

        .message.error {
            background-color: #e74c3c;
            color: white;
        }

        .message.success {
            background-color: #2ecc71;
            color: white;
        }

        .search-bar {
            text-align: center;
            margin-bottom: 25px;
        }

        .search-bar input[type="text"] {
            padding: 8px;
            width: 250px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        .search-bar input[type="submit"] {
            background-color: #3498db;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .search-bar input[type="submit"]:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>

<header>
    <h2>Welcome, <%= name %></h2>
    <form method="post" action="member_login.jsp" style="margin:0;">
        <button class="logout-button">Log Out</button>
    </form>
</header>

<div class="main-content">

    <div class="dashboard-links">
        <a href="view_borrowed_books.jsp" class="card-link"> My Borrowed Books</a>
    </div>

    <div class="action-buttons">
        <button onclick="location.href='edit_member_profile.jsp'">Edit Profile</button>
    </div>

    <h3>Available Books</h3>

    <!-- Search Bar -->
    <div class="search-bar">
        <form method="get">
            <input type="text" name="titleSearch" placeholder="Search by book title"
                   value="<%= request.getParameter("titleSearch") != null ? request.getParameter("titleSearch") : "" %>" />
            <input type="submit" value="Search" />
        </form>
    </div>

    <!-- Books Table -->
    <table>
        <tr>
            <th>Book ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Genre</th>
            <th>Copies Available</th>
            <th>Action</th>
        </tr>
        <%
            try {
                Connection conn = DataBaseConnection.initializeDatabase();
                String searchTerm = request.getParameter("titleSearch");
                PreparedStatement ps;

                if (searchTerm != null && !searchTerm.trim().isEmpty()) {
                    ps = conn.prepareStatement("SELECT * FROM Books WHERE copiesAvailable > 0 AND LOWER(title) LIKE ?");
                    ps.setString(1, "%" + searchTerm.toLowerCase() + "%");
                } else {
                    ps = conn.prepareStatement("SELECT * FROM Books WHERE copiesAvailable > 0");
                }

                ResultSet rs = ps.executeQuery();
                boolean hasResults = false;

                while(rs.next()) {
                    hasResults = true;
                    String bookID = rs.getString("bookID");
        %>
        <tr>
            <td><%= bookID %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>
            <td><%= rs.getString("genre") %></td>
            <td><%= rs.getInt("copiesAvailable") %></td>
            <td>
                <form method="post" style="margin:0;">
                    <input type="hidden" name="borrowBookID" value="<%= bookID %>" />
                    <input type="submit" value="Borrow Book" />
                </form>
            </td>
        </tr>
        <%
                }

                if (!hasResults) {
        %>
        <tr>
            <td colspan="6">No books found matching your search.</td>
        </tr>
        <%
                }

                conn.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</div>

</body>
</html>
