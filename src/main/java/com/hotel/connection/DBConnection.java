package com.hotel.connection;
import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            // This loads the MySQL driver JAR you added to your lib folder[cite: 2]
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Connects to the database you created earlier
            // REPLACE 'YOUR_PASSWORD' with your actual MySQL password
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_management_db", "root", "root");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}