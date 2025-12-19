package com.mycompany.hotel;

import java.sql.*;
import java.util.*;

public class ReportDAO {

    private final String jdbcURL = "jdbc:mysql://localhost:3306/hotel_db";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "Anushka#1"; // change as needed

    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // ✅ For dashboard stats
    public Map<String, Integer> getReportData() {
        Map<String, Integer> report = new HashMap<>();

        try (Connection conn = getConnection()) {
            // Total Rooms
            String totalRoomsQuery = "SELECT COUNT(*) AS total FROM rooms";
            try (PreparedStatement ps = conn.prepareStatement(totalRoomsQuery);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) report.put("totalRooms", rs.getInt("total"));
            }

            // Occupied Rooms
            String occupiedRoomsQuery = "SELECT COUNT(DISTINCT room_no) AS occupied FROM checkin WHERE checkout_time IS NULL";
            try (PreparedStatement ps = conn.prepareStatement(occupiedRoomsQuery);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) report.put("occupiedRooms", rs.getInt("occupied"));
            }

            // Total Check-ins
            String totalCheckinsQuery = "SELECT COUNT(*) AS totalCheckins FROM checkin";
            try (PreparedStatement ps = conn.prepareStatement(totalCheckinsQuery);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) report.put("totalCheckins", rs.getInt("totalCheckins"));
            }

            // Total Checkouts
            String totalCheckoutsQuery = "SELECT COUNT(*) AS totalCheckouts FROM checkouts";
            try (PreparedStatement ps = conn.prepareStatement(totalCheckoutsQuery);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) report.put("totalCheckouts", rs.getInt("totalCheckouts"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return report;
    }

    // ✅ For reports.jsp (list of completed checkouts)
    public List<Map<String, Object>> getAllReports() {
        List<Map<String, Object>> reports = new ArrayList<>();

        String query = "SELECT id, customer_name, phone, room_no AS room_number, checkin_time AS checkin_date, " +
                       "checkout_time AS checkout_date, total_amount FROM checkouts ORDER BY checkout_time DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> record = new HashMap<>();
                record.put("id", rs.getInt("id"));
                record.put("customer_name", rs.getString("customer_name"));
                record.put("phone", rs.getString("phone"));
                record.put("room_number", rs.getString("room_number"));
                record.put("checkin_date", rs.getTimestamp("checkin_date"));
                record.put("checkout_date", rs.getTimestamp("checkout_date"));
                record.put("total_amount", rs.getDouble("total_amount"));
                reports.add(record);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reports;
    }
}
