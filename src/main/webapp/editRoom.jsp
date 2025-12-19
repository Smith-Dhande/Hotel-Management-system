<%@page import="com.mycompany.hotel.Room"%>
<%@page import="com.mycompany.hotel.RoomDAO"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Room room = null;
    try {
        RoomDAO dao = new RoomDAO();
        room = dao.getRoomById(id);
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Room</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f7f8fa; }
        .container { width: 400px; margin: 50px auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px #ccc; }
        input, select { width: 100%; padding: 8px; margin: 10px 0; }
        button { padding: 10px 15px; background: #3aafa9; color: white; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #2b7a78; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Room</h2>
        <form action="EditRoomServlet" method="post">
            <input type="hidden" name="roomId" value="<%=room.getRoomId()%>">
            <label>Room Number:</label>
            <input type="number" name="roomNumber" value="<%=room.getRoomNumber()%>" required>
            <label>Room Type:</label>
            <input type="text" name="roomType" value="<%=room.getRoomType()%>" required>
            <label>Price:</label>
            <input type="number" step="0.01" name="price" value="<%=room.getPrice()%>" required>
            <label>Status:</label>
            <select name="status">
                <option value="Available" <%= "Available".equals(room.getStatus()) ? "selected" : "" %>>Available</option>
                <option value="Booked" <%= "Booked".equals(room.getStatus()) ? "selected" : "" %>>Booked</option>
            </select>
            <button type="submit">Update Room</button>
        </form>
    </div>
</body>
</html>
