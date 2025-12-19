package com.mycompany.hotel;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.sql.*;

@WebServlet("/CheckInServlet")
public class CheckInServlet extends HttpServlet {
    private final String jdbcURL = "jdbc:mysql://localhost:3306/hotel_db";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "Anushka#1";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerName = request.getParameter("customer_name");
        String phone = request.getParameter("phone");
        int roomNo = Integer.parseInt(request.getParameter("room_no"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            String sql = "INSERT INTO checkin (customer_name, phone, room_no, checkin_time) VALUES (?, ?, ?, NOW())";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, customerName);
            ps.setString(2, phone);
            ps.setInt(3, roomNo);
            ps.executeUpdate();

            // Optional: update room status
            PreparedStatement ps2 = conn.prepareStatement("UPDATE rooms SET status='Occupied' WHERE room_no=?");
            ps2.setInt(1, roomNo);
            ps2.executeUpdate();

            conn.close();
            response.sendRedirect("checkin.jsp?success=true");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkin.jsp?error=true");
        }
    }
}
