<%-- 
    Document   : borrowed_books
    Created on : Jul 28, 2025, 6:27:37 PM
    Author     : Dinid
--%>

<%@ page session="true" %>
<%@ page import="java.sql.*, db.DataBaseConnection" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%
    String userID = (String) session.getAttribute("userID");
    if (userID == null) {
        response.sendRedirect("librarian_login.jsp");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Borrowed Books</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(to right, #f7f9fc, #e6ecf1);
            padding-top: 70px;
        }

        header {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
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
            font-size: 1.5rem;
            font-weight: 600;
        }

        .container {
            max-width: 900px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #1976d2;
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
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            background-color: #1976d2;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: background-color 0.3s ease;
        }

        .back-button:hover {
            background-color: #1565c0;
        }

        @media (max-width: 700px) {
            table th, table td {
                font-size: 14px;
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>Borrowed Books</h1>
    <a href="librarian_dashboard.jsp" class="back-button">Back to Dashboard</a>
</header>

<div class="container">
    <h2>All Borrowed Books</h2>

    <table>
        <thead>
            <tr>
                <th>NIC</th>
                <th>Book ID</th>
                <th>Borrow Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                try {
                    Connection con = DataBaseConnection.initializeDatabase();
                    String query = "SELECT NIC, bookID, borrowDate FROM BorrowedBooks ORDER BY borrowDate DESC";
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery(query);

                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

                    while(rs.next()) {
                        String nic = rs.getString("NIC");
                        String bookID = rs.getString("bookID");
                        Timestamp timestamp = rs.getTimestamp("borrowDate");
                        String formattedDate = sdf.format(timestamp);
            %>
                <tr>
                    <td><%= nic %></td>
                    <td><%= bookID %></td>
                    <td><%= formattedDate %></td>
                </tr>
            <%
                    }
                    con.close();
                } catch(Exception e) {
                    out.println("<tr><td colspan='3' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                }
            %>
            </tbody>

    </table>
</div>

</body>
</html>

