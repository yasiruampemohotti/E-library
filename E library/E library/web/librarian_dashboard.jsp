<%-- 
    Document   : librarian_dashboard
    Created on : Jul 22, 2025, 10:52:01 AM
    Author     : Dell
--%>

<%@ page session="true" %>
<%@ page import="java.sql.*, db.DataBaseConnection" %>
<%
    String userID = (String) session.getAttribute("userID");
    String name = "Librarian";

    if (userID != null) {
        try {
            Connection con = DataBaseConnection.initializeDatabase();
            PreparedStatement ps = con.prepareStatement(
                "SELECT name FROM Librarian WHERE userID = ?"
            );
            ps.setString(1, userID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
            }
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red; text-align:center;'>Error retrieving name: " + e.getMessage() + "</p>");
        }
    } else {
        response.sendRedirect("librarian_login.jsp");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Librarian Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;600&display=swap" rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(to right, #f7f9fc, #e6ecf1);
            color: #2c3e50;
            min-height: 100vh;
            padding-top: 70px; /* space for fixed header */
        }

        /* Fixed header bar */
        header {
            position: fixed;
            top: 0; left: 0; right: 0;
            height: 60px;
            background-color: #1976d2;
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        header h1 {
            font-weight: 600;
            font-size: 1.5rem;
            margin: 0;
        }

        header button.logout-btn {
            background-color: #ef5350;
            border: none;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        header button.logout-btn:hover {
            background-color: #d32f2f;
        }

        .dashboard {
            max-width: 1000px;
            margin: auto;
            background: white;
            padding: 30px 40px 40px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 600;
            color: #1976d2;
        }

        .nav-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            justify-content: center;
            margin-bottom: 30px;
        }

        .nav-buttons a,
        .nav-buttons button {
            padding: 12px 24px;
            border: none;
            background-color: #1976d2;
            color: white;
            font-size: 16px;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            box-shadow: 0 4px 8px rgba(25, 118, 210, 0.3);
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }

        .nav-buttons a:hover,
        .nav-buttons button:hover {
            background-color: #1565c0;
            box-shadow: 0 6px 12px rgba(21, 101, 192, 0.4);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        thead {
            background-color: #1976d2;
            color: white;
            font-weight: 600;
        }

        th, td {
            padding: 14px 12px;
            text-align: center;
        }

        tbody tr:nth-child(even) {
            background-color: #f9fbfd;
        }

        tbody tr:hover {
            background-color: #d0e4fc;
            cursor: pointer;
        }

        @media (max-width: 700px) {
            .nav-buttons {
                flex-direction: column;
                align-items: center;
            }

            table th, table td {
                font-size: 14px;
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>Welcome, <%= name %></h1>
    <button class="logout-btn" onclick="window.location.href='librarian_login.jsp'">Log Out</button>
</header>

<div class="dashboard">
    <div class="nav-buttons">
        <a href="add_book.jsp">Add Book</a>
        <a href="update_book.jsp">Update Book</a>
        <a href="delete_book.jsp">Delete Book</a>
        <a href="borrowed_books.jsp">Borrowed Books</a>
        <button onclick="window.location.href='edit_librarian_profile.jsp'">Edit Profile</button>
    </div>

    <h2>All Available Books</h2>

    <table>
        <thead>
            <tr>
                <th>Book ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>Genre</th>
                <th>Copies Available</th>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                Connection con = DataBaseConnection.initializeDatabase();
                String query = "SELECT * FROM Books WHERE copiesAvailable > 0";
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(query);

                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("bookID") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("author") %></td>
                <td><%= rs.getString("genre") %></td>
                <td><%= rs.getInt("copiesAvailable") %></td>
            </tr>
        <%
                }
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='5' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>
