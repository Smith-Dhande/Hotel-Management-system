<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Billing - Hotel Management System</title>
  <style>
    body {
      font-family: 'Inter', sans-serif;
      background: #f7f8fa;
      margin: 0;
    }
    header {
      background: #2b7a78;
      color: white;
      padding: 15px;
      text-align: center;
    }
    nav {
      background: #17252a;
      display: flex;
      justify-content: center;
      padding: 10px;
    }
    nav a {
      color: white;
      text-decoration: none;
      margin: 0 20px;
      font-weight: 600;
      transition: color 0.3s;
    }
    nav a:hover { color: #3aafa9; }
    .container {
      width: 80%;
      margin: 30px auto;
      background: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 0 10px #ccc;
    }
    h2 {
      text-align: center;
      color: #2b7a78;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }
    th, td {
      border: 1px solid #ddd;
      padding: 10px;
      text-align: center;
    }
    th {
      background-color: #2b7a78;
      color: white;
    }
    .print-btn {
      background: #2b7a78;
      color: white;
      border: none;
      padding: 10px 20px;
      border-radius: 5px;
      font-weight: 600;
      cursor: pointer;
      display: block;
      margin: 20px auto;
    }
    .print-btn:hover { background: #3aafa9; }
  </style>
</head>
<body>

<header><h1>Hotel Management System</h1></header>

<nav>
  <a href="dashboard.jsp">Dashboard</a>
  <a href="manageRooms.jsp">Manage Rooms</a>
  <a href="checkin.jsp">Check-in</a>
  <a href="checkout.jsp">Checkout</a>
  <a href="billing.jsp">Billing</a>
  <a href="reports.jsp">Reports</a>
</nav>

<div class="container">
  <h2>Generate Bill</h2>

  <form method="get" action="billing.jsp" style="text-align:center;">
    <label>Enter Room Number: </label>
    <input type="number" name="room_no" required>
    <button type="submit" class="print-btn">Show Bill</button>
  </form>

  <%
    String roomNoParam = request.getParameter("room_no");
    if (roomNoParam != null) {
        int roomNo = Integer.parseInt(roomNoParam);
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_db", "root", "Anushka#1");

            String query = "SELECT * FROM checkouts WHERE room_no = ? ORDER BY checkout_time DESC LIMIT 1";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, roomNo);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String customerName = rs.getString("customer_name");
                String phone = rs.getString("phone");
                Timestamp checkinTime = rs.getTimestamp("checkin_time");
                Timestamp checkoutTime = rs.getTimestamp("checkout_time");
                double totalAmount = rs.getDouble("total_amount");

                // Calculate days stayed
                long diff = checkoutTime.getTime() - checkinTime.getTime();
                int days = (int) Math.ceil(diff / (1000 * 60 * 60 * 24.0));

                // Insert into bills table
                String insertBill = "INSERT INTO bills (customer_name, phone, room_no, checkin_time, checkout_time, total_amount, days_stayed) VALUES (?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement ps2 = conn.prepareStatement(insertBill);
                ps2.setString(1, customerName);
                ps2.setString(2, phone);
                ps2.setInt(3, roomNo);
                ps2.setTimestamp(4, checkinTime);
                ps2.setTimestamp(5, checkoutTime);
                ps2.setDouble(6, totalAmount);
                ps2.setInt(7, days);
                ps2.executeUpdate();
  %>

  <h3>Bill Details</h3>
  <table>
    <tr><th>Customer Name</th><td><%= customerName %></td></tr>
    <tr><th>Phone</th><td><%= phone %></td></tr>
    <tr><th>Room Number</th><td><%= roomNo %></td></tr>
    <tr><th>Check-in Time</th><td><%= checkinTime %></td></tr>
    <tr><th>Checkout Time</th><td><%= checkoutTime %></td></tr>
    <tr><th>Days Stayed</th><td><%= days %></td></tr>
    <tr><th>Total Amount (₹)</th><td><%= totalAmount %></td></tr>
  </table>

  <button class="print-btn" onclick="window.print()">🧾 Print Bill</button>

  <%
            } else {
  %>
  <p style="text-align:center; color:red;">❌ No checkout found for this room number.</p>
  <%
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
  %>
</div>

</body>
</html>
