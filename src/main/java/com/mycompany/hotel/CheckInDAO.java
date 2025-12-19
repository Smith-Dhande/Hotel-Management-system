package com.mycompany.hotel;

import java.sql.*;
import java.util.*;

public class CheckInDAO {
    private final String jdbcURL = "jdbc:mysql://localhost:3306/hotel_db";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "Anushka#1";

    public List<String> getAvailableRooms() throws Exception {
        List<String> rooms = new ArrayList<>();

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

        String sql = "SELECT room_no FROM rooms WHERE status='Available'";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            rooms.add(rs.getString("room_no"));
        }

        conn.close();
        return rooms;
    }
}
