package com.mycompany.hotel;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.sql.*;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    private final String jdbcURL = "jdbc:mysql://localhost:3306/hotel_db";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "Anushka#1"; // change if needed

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int roomNo = Integer.parseInt(request.getParameter("room_no"));
        double totalAmount = Double.parseDouble(request.getParameter("total_amount"));

        Connection conn = null;
        PreparedStatement ps1 = null, ps2 = null, ps3 = null, ps4 = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            // ✅ Step 1: Find active check-in record
            String selectQuery = "SELECT customer_name, phone, checkin_time FROM checkin WHERE room_no = ? AND checkout_time IS NULL";
            ps1 = conn.prepareStatement(selectQuery);
            ps1.setInt(1, roomNo);
            rs = ps1.executeQuery();

            if (rs.next()) {
                String customerName = rs.getString("customer_name");
                String phone = rs.getString("phone");
                Timestamp checkinTime = rs.getTimestamp("checkin_time");

                // ✅ Step 2: Update checkin record (mark as checked out)
                String updateQuery = "UPDATE checkin SET checkout_time = NOW(), total_amount = ? WHERE room_no = ? AND checkout_time IS NULL";
                ps2 = conn.prepareStatement(updateQuery);
                ps2.setDouble(1, totalAmount);
                ps2.setInt(2, roomNo);
                ps2.executeUpdate();

                // ✅ Step 3: Insert into checkouts table
                String insertQuery = "INSERT INTO checkouts (customer_name, phone, room_no, checkin_time, checkout_time, total_amount) VALUES (?, ?, ?, ?, NOW(), ?)";
                ps3 = conn.prepareStatement(insertQuery);
                ps3.setString(1, customerName);
                ps3.setString(2, phone);
                ps3.setInt(3, roomNo);
                ps3.setTimestamp(4, checkinTime);
                ps3.setDouble(5, totalAmount);
                ps3.executeUpdate();

                // ✅ Step 4: Update room status
                ps4 = conn.prepareStatement("UPDATE rooms SET status = 'Available' WHERE room_no = ?");
                ps4.setInt(1, roomNo);
                ps4.executeUpdate();

                response.sendRedirect("billing.jsp?room_no=" + roomNo);

            } else {
                // No active check-in for this room
                response.sendRedirect("checkout.jsp?error=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=true");
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps1 != null) ps1.close();
                if (ps2 != null) ps2.close();
                if (ps3 != null) ps3.close();
                if (ps4 != null) ps4.close();
                if (conn != null) conn.close();
            } catch (SQLException ignored) {}
        }
    }
}
