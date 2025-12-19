package com.mycompany.hotel;

import java.sql.*;
import java.util.*;

public class RoomDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/hotel_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "Anushka#1";

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // Add new room
    public void addRoom(Room room) throws Exception {
        String sql = "INSERT INTO rooms (room_no, room_type, price, status) VALUES (?, ?, ?, ?)";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, room.getRoomNumber());
            ps.setString(2, room.getRoomType());
            ps.setDouble(3, room.getPrice());
            ps.setString(4, room.getStatus());
            ps.executeUpdate();
        }
    }

    // Get all rooms
    public List<Room> getAllRooms() throws Exception {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms ORDER BY id DESC";
        try (Connection con = getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getInt("id"));
                r.setRoomNumber(rs.getInt("room_no"));
                r.setRoomType(rs.getString("room_type"));
                r.setPrice(rs.getDouble("price"));
                r.setStatus(rs.getString("status"));
                list.add(r);
            }
        }
        return list;
    }

    // Get room by ID
    public Room getRoomById(int id) throws Exception {
        Room r = null;
        String sql = "SELECT * FROM rooms WHERE id=?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                r = new Room();
                r.setRoomId(rs.getInt("id"));
                r.setRoomNumber(rs.getInt("room_no"));
                r.setRoomType(rs.getString("room_type"));
                r.setPrice(rs.getDouble("price"));
                r.setStatus(rs.getString("status"));
            }
        }
        return r;
    }

    // Update room
    public void updateRoom(Room room) throws Exception {
        String sql = "UPDATE rooms SET room_no=?, room_type=?, price=?, status=? WHERE id=?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, room.getRoomNumber());
            ps.setString(2, room.getRoomType());
            ps.setDouble(3, room.getPrice());
            ps.setString(4, room.getStatus());
            ps.setInt(5, room.getRoomId());
            ps.executeUpdate();
        }
    }

    // Delete room
    public void deleteRoom(int id) throws Exception {
        String sql = "DELETE FROM rooms WHERE id=?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
