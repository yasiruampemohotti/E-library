<%@ page import="java.sql.*, db.DataBaseConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String bookID = request.getParameter("bookID");
    String nic = (String) session.getAttribute("NIC");

    if (nic == null) {
        response.sendRedirect("member_login.jsp");
        return;
    }

    // Show book details
    String title = "", author = "", genre = "";
    int copiesAvailable = 0;
    String message = null;
    String messageClass = null;
    boolean borrowSuccess = false;

    try {
        Connection conn = DataBaseConnection.initializeDatabase();
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM Books WHERE bookID = ?");
        ps.setString(1, bookID);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            title = rs.getString("title");
            author = rs.getString("author");
            genre = rs.getString("genre");
            copiesAvailable = rs.getInt("copiesAvailable");
        } else {
            message = "Invalid Book ID.";
            messageClass = "error";
        }
        conn.close();
    } catch (Exception e) {
        message = "Error loading book: " + e.getMessage();
        messageClass = "error";
    }

    // Handle borrow confirmation POST
    if ("POST".equalsIgnoreCase(request.getMethod()) && messageClass == null) {
        String password = request.getParameter("password");

        try {
            Connection conn = DataBaseConnection.initializeDatabase();

            // Check how many books this member has borrowed
            PreparedStatement psCount = conn.prepareStatement("SELECT COUNT(*) FROM BorrowedBooks WHERE NIC = ?");
            psCount.setString(1, nic);
            ResultSet rsCount = psCount.executeQuery();
            rsCount.next();
            int borrowCount = rsCount.getInt(1);

            if (borrowCount >= 3) {
                message = "You have already borrowed 3 books. Please return a book before borrowing another.";
                messageClass = "error";
            } else {
                // Verify member password
                PreparedStatement psCheck = conn.prepareStatement("SELECT * FROM Member WHERE NIC = ? AND password = ?");
                psCheck.setString(1, nic);
                psCheck.setString(2, password);
                ResultSet rsCheck = psCheck.executeQuery();

                if (rsCheck.next()) {
                    // Check if copies are available
                    PreparedStatement psAvailable = conn.prepareStatement("SELECT copiesAvailable FROM Books WHERE bookID = ?");
                    psAvailable.setString(1, bookID);
                    ResultSet rsAvailable = psAvailable.executeQuery();

                    if (rsAvailable.next() && rsAvailable.getInt("copiesAvailable") > 0) {
                        // Insert into BorrowedBooks
                        PreparedStatement insert = conn.prepareStatement(
                            "INSERT INTO BorrowedBooks (NIC, bookID, borrowDate) VALUES (?, ?, CURRENT_TIMESTAMP)"
                        );
                        insert.setString(1, nic);
                        insert.setString(2, bookID);
                        insert.executeUpdate();

                        // Update Books table
                        PreparedStatement update = conn.prepareStatement(
                            "UPDATE Books SET copiesAvailable = copiesAvailable - 1 WHERE bookID = ?"
                        );
                        update.setString(1, bookID);
                        update.executeUpdate();

                        message = "Book borrowed successfully!";
                        messageClass = "success";
                        borrowSuccess = true;

                        // Update available copies in UI
                        copiesAvailable = copiesAvailable - 1;
                    } else {
                        message = " No copies available at the moment.";
                        messageClass = "error";
                    }
                } else {
                    message = " Incorrect password. Borrow failed.";
                    messageClass = "error";
                }
            }

            conn.close();
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            messageClass = "error";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Borrow Book Confirmation</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f2f4f8;
            padding: 40px;
        }

        .container {
            background-color: #fff;
            padding: 30px 40px;
            max-width: 600px;
            margin: 0 auto;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        }

        .book-info {
            border-left: 5px solid #1976d2;
            padding-left: 20px;
            margin-bottom: 30px;
        }

        .book-info h2 {
            margin-top: 0;
            color: #1976d2;
            font-weight: 700;
        }

        .book-info p {
            margin: 8px 0;
            font-size: 1.05em;
            color: #333;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        input[type="password"] {
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        input[type="password"]:focus {
            border-color: #1976d2;
            outline: none;
        }

        input[type="submit"], button {
            margin-top: 20px;
            padding: 12px 20px;
            font-size: 1.1em;
            font-weight: 600;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"] {
            background-color: #1976d2;
            color: #fff;
        }
        input[type="submit"]:hover {
            background-color: #0f4a8c;
        }

        button {
            background-color: #bbb;
            color: #444;
        }
        button:hover {
            background-color: #999;
        }

        .message {
            padding: 15px;
            margin-bottom: 30px;
            border-radius: 8px;
            text-align: center;
            font-size: 1.1em;
            font-weight: 600;
            user-select: none;
        }

        .message.success {
            background-color: #e6f4ea;
            color: #2e7d32;
            border: 1.5px solid #2e7d32;
        }

        .message.error {
            background-color: #fbeaea;
            color: #c62828;
            border: 1.5px solid #c62828;
        }

        .back-link {
            display: inline-block;
            margin-top: 10px;
            text-decoration: none;
            color: #1976d2;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">

        <div class="book-info">
            <h2>Confirm Borrowing</h2>
            <p><strong>Book ID:</strong> <%= bookID %></p>
            <p><strong>Title:</strong> <%= title %></p>
            <p><strong>Author:</strong> <%= author %></p>
            <p><strong>Genre:</strong> <%= genre %></p>
            <p><strong>Copies Available:</strong> <%= copiesAvailable %></p>
        </div>

        <% if (message != null) { %>
            <div class="message <%= messageClass %>"><%= message %></div>
        <% } %>

        <% if (!borrowSuccess && messageClass == null) { %>
            <form method="post" novalidate>
                <label for="password">Enter your password to confirm:</label>
                <input type="password" id="password" name="password" required autocomplete="current-password" />
                <input type="submit" value="Confirm Borrow" />
                <button type="button" onclick="window.location.href='member_dashboard.jsp'">Cancel</button>
            </form>
        <% } else { %>
            <button type="button" onclick="window.location.href='member_dashboard.jsp'">Back to Dashboard</button>
        <% } %>

    </div>
</body>
</html>
