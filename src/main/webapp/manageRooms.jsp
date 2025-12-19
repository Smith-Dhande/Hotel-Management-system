<%@page import="java.util.List"%>
<%@page import="com.mycompany.hotel.Room"%>
<%@page import="com.mycompany.hotel.RoomDAO"%>
<!DOCTYPE html>
<html>
<head>
  <title>Manage Rooms</title>
  <style>
    body { font-family: 'Inter', sans-serif; background: #f7f8fa; margin: 0; }
    header { background: #2b7a78; color: white; padding: 15px; text-align: center; }
    nav a { color: white; text-decoration: none; margin: 0 15px; }
    nav a:hover { text-decoration: underline; }
    .container { width: 90%; margin: 20px auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px #ccc; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
    th { background: #2b7a78; color: white; }
    a.btn, button { background: #3aafa9; color: white; padding: 5px 10px; border-radius: 5px; border: none; cursor: pointer; text-decoration: none; }
    a.btn:hover, button:hover { background: #2b7a78; }
    input, select { padding: 8px; margin: 5px 0; width: 200px; }
  </style>
</head>
<body>
  <header>
    <h1>Hotel Management System</h1>
    <nav>
      <a href="dashboard.jsp">Dashboard</a>
      <a href="manageRooms.jsp">Manage Rooms</a>
      <a href="checkin.jsp">Check-in</a>
      <a href="checkout.jsp">Checkout</a>
      <a href="reports.jsp">Reports</a>
    </nav>
  </header>

  <div class="container">
    <h2>Add New Room</h2>
    <form action="AddRoomServlet" method="post">
      <input type="number" name="room_no" placeholder="Room Number" required><br>
      <input type="text" name="room_type" placeholder="Room Type (Single/Double/Deluxe)" required><br>
      <input type="number" step="0.01" name="price" placeholder="Price" required><br>
      <select name="status">
        <option value="Available">Available</option>
        <option value="Booked">Booked</option>
      </select><br><br>
      <button type="submit">Add Room</button>
    </form>

    <h2>All Rooms</h2>
    <table>
      <tr>
        <th>ID</th><th>Room No</th><th>Type</th><th>Price</th><th>Status</th><th>Actions</th>
      </tr>
      <%
        try {
            RoomDAO dao = new RoomDAO();
            List<Room> rooms = dao.getAllRooms();
            if (rooms != null && !rooms.isEmpty()) {
                for(Room r : rooms) {
      %>
      <tr>
        <td><%= r.getRoomId() %></td>
        <td><%= r.getRoomNumber() %></td>
        <td><%= r.getRoomType() %></td>
        <td><%= r.getPrice() %></td>
        <td><%= r.getStatus() %></td>
        <td>
          <a class="btn" href="editRoom.jsp?id=<%=r.getRoomId()%>">Edit</a>
          <a class="btn" href="DeleteRoomServlet?id=<%=r.getRoomId()%>">Delete</a>
        </td>
      </tr>
      <%
                }
            } else {
      %>
      <tr><td colspan="6">No rooms available</td></tr>
      <%
            }
        } catch(Exception e) { e.printStackTrace(); }
      %>
    </table>
  </div>
</body>
</html>
