<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Room Management</title>
    <style>
        body { background-color: #000; color: white; font-family: 'Segoe UI', sans-serif; padding: 40px; }
        .room-table { width: 100%; border-collapse: collapse; margin-top: 20px; box-shadow: 0 0 20px rgba(255,140,0,0.2); }
        .room-table th { background-color: #ff8c00; color: black; padding: 15px; text-transform: uppercase; letter-spacing: 1px; }
        .room-table td { padding: 15px; border: 1px solid #333; text-align: center; background: #121212; }
        .status-available { color: #00ff00; font-weight: bold; }
        .status-occupied { color: #ff4444; font-weight: bold; }
        
        /* Back to Dashboard Button */
        .btn-back {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 25px;
            background-color: transparent;
            color: #ff8c00;
            text-decoration: none;
            border: 2px solid #ff8c00;
            border-radius: 5px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-back:hover {
            background-color: #ff8c00;
            color: black;
            transform: translateX(-5px);
        }
    </style>
</head>
<body>
    <div style="display: flex; justify-content: space-between; align-items: center;">
        <h2>🏨 Current Room Inventory</h2>
        <a href="index.jsp" class="btn-back">🏠 Back to Dashboard</a>
    </div>

    <table class="room-table">
        <tr>
            <th>Room No</th>
            <th>Type</th>
            <th>Price/Day</th>
            <th>Status</th>
        </tr>
        <% 
            List<Map<String, String>> rooms = (List<Map<String, String>>) request.getAttribute("roomList");
            if (rooms != null) {
                for (Map<String, String> r : rooms) {
        %>
        <tr>
            <td><%= r.get("roomNo") %></td>
            <td><%= r.get("type") %></td>
            <td>₹<%= r.get("price") %></td>
            <td class="<%= r.get("status").equalsIgnoreCase("Available") ? "status-available" : "status-occupied" %>">
                <%= r.get("status") %>
            </td>
        </tr>
        <% 
                }
            } else {
        %>
        <tr><td colspan="4">No room data found in database.</td></tr>
        <% } %>
    </table>

    <p style="color: #666; margin-top: 20px; font-size: 0.9rem;">
        * Management records updated as of May 2026.
    </p>
</body>
</html>