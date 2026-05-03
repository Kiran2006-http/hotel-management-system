package com.hotel.connection;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Prevent caching so results update immediately after checkout
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        
        String name = request.getParameter("guestName");
        List<Map<String, String>> results = new ArrayList<>();
        
        try (Connection con = DBConnection.getConnection()) {
            // This query joins your confirmed table structures
            String sql = "SELECT g.guest_id, g.name, g.contact_no, g.id_proof, b.room_number " +
                         "FROM guests g " +
                         "LEFT JOIN bookings b ON g.guest_id = b.guest_id " +
                         "WHERE g.name LIKE ?";
            
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "%" + name + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("id", rs.getString("guest_id")); 
                row.put("name", rs.getString("name"));
                row.put("contact", rs.getString("contact_no"));
                row.put("proof", rs.getString("id_proof"));
                
                // Get room_number from the joined bookings table
                String roomNo = rs.getString("room_number");
                row.put("room", (roomNo != null) ? roomNo : "N/A");
                
                results.add(row);
            }
            
            request.setAttribute("resultsList", results);
            request.getRequestDispatcher("searchResults.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=SQL_Join_Error");
        }
    }
}