<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <style>
        body { background-color: #121212; color: #e0e0e0; font-family: 'Segoe UI', sans-serif; margin: 0; padding: 50px; }
        .container { max-width: 1000px; margin: auto; background: #1e1e1e; padding: 30px; border-radius: 15px; border: 1px solid #ff8c00; }
        table { width: 100%; border-collapse: collapse; margin-top: 25px; }
        th, td { padding: 15px; border-bottom: 1px solid #333; text-align: left; }
        th { background: #ff8c00; color: #000; }
        tr:hover { background: #2a2a2a; }
        .back-btn { display: inline-block; margin-top: 20px; color: #ff8c00; text-decoration: none; border: 1px solid #ff8c00; padding: 10px 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔍 Directory Results</h1>
        <% 
            List<Map<String, String>> results = (List<Map<String, String>>) request.getAttribute("resultsList");
            if (results != null && !results.isEmpty()) {
        %>
        <table>
            <tr>
                <th>ID</th>
                <th>Guest Name</th>
                <th>Contact</th>
                <th>ID Proof</th>
                <th style="background: #00ff00; color: black;">Room No</th> <!-- New Header -->
            </tr>
            <% for (Map<String, String> row : results) { %>
            <tr>
                <td><%= row.get("id") %></td>
                <td><%= row.get("name") %></td>
                <td><%= row.get("contact") %></td>
                <td><%= row.get("proof") %></td>
                <td style="font-weight: bold; color: #00ff00;"><%= row.get("room") %></td> <!-- New Data -->
            </tr>
            <% } %>
        </table>
        <% } else { %>
            <p>No records found.</p>
        <% } %>
        <a href="searchGuest.jsp" class="back-btn">← Back to Search</a>
    </div>
</body>
</html>