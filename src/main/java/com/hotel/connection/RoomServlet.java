package com.hotel.connection;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RoomServlet")
public class RoomServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Map<String, String>> roomList = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM rooms";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> room = new HashMap<>();
                room.put("roomNo", rs.getString("room_number"));
                // Handle potential nulls in Java as a fallback
                room.put("type", rs.getString("room_type") != null ? rs.getString("room_type") : "Standard");
                room.put("price", rs.getString("price") != null ? rs.getString("price") : "0.00");
                room.put("status", rs.getString("status"));
                roomList.add(room);
            }
            request.setAttribute("roomList", roomList);
            request.getRequestDispatcher("viewRooms.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}