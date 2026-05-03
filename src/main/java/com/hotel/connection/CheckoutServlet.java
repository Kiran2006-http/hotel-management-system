package com.hotel.connection;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String guestId = request.getParameter("guestId");
        String roomNo = request.getParameter("roomNo");

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false); // Enable Transaction

            // 1. Delete Guest using the verified column name 'guest_id'
            PreparedStatement ps1 = con.prepareStatement("DELETE FROM guests WHERE guest_id = ?");
            ps1.setString(1, guestId);
            int rowsDeleted = ps1.executeUpdate();

            // 2. Update Room Status back to Available
            PreparedStatement ps2 = con.prepareStatement("UPDATE rooms SET status = 'Available' WHERE room_number = ?");
            ps2.setString(1, roomNo);
            ps2.executeUpdate();

            if (rowsDeleted > 0) {
                con.commit(); // Only save if the guest was found and deleted
            } else {
                con.rollback();
            }
            
            // Redirect to a page that fetches fresh data
            response.sendRedirect("RoomServlet?status=success");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=CheckoutFailed");
        }
    }
}