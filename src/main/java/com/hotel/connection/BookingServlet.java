package com.hotel.connection;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get data from the checkin.jsp form
        String name = request.getParameter("name");
        String contact = request.getParameter("contact");
        String proof = request.getParameter("proof");
        String roomNo = request.getParameter("roomNo");

        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); // Start transaction

            // STEP 1: Insert into 'guests' table and request the generated ID
            String guestSql = "INSERT INTO guests (name, contact_no, id_proof) VALUES (?, ?, ?)";
            PreparedStatement psGuest = con.prepareStatement(guestSql, Statement.RETURN_GENERATED_KEYS);
            psGuest.setString(1, name);
            psGuest.setString(2, contact);
            psGuest.setString(3, proof);
            psGuest.executeUpdate();

            // STEP 2: Capture the newly created guest_id
            ResultSet rs = psGuest.getGeneratedKeys();
            int generatedId = -1;
            if (rs.next()) {
                generatedId = rs.getInt(1);
            }

            // STEP 3: Automatically link Guest ID to Room Number in 'bookings' table
            String bookingSql = "INSERT INTO bookings (room_number, guest_id) VALUES (?, ?)";
            PreparedStatement psBooking = con.prepareStatement(bookingSql);
            psBooking.setString(1, roomNo);
            psBooking.setInt(2, generatedId);
            psBooking.executeUpdate();

            // STEP 4: Update 'rooms' table to mark the room as Occupied
            String roomUpdateSql = "UPDATE rooms SET status = 'Occupied' WHERE room_number = ?";
            PreparedStatement psRoom = con.prepareStatement(roomUpdateSql);
            psRoom.setString(1, roomNo);
            psRoom.executeUpdate();

            con.commit(); // Save all changes to the database
            response.sendRedirect("RoomServlet?msg=CheckInSuccess");

        } catch (Exception e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            e.printStackTrace();
            response.sendRedirect("checkin.jsp?error=DatabaseError");
        }
    }
}