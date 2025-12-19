<%@page import="com.mycompany.hotel.CheckInDAO"%>
<%@page import="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
  <title>Customer Check-in</title>
  <style>
    body { font-family: 'Inter', sans-serif; background: #f7f8fa; margin: 0; }
    header { background: #2b7a78; color: white; padding: 15px; text-align: center; }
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
      width: 80%; margin: 30px auto; background: white; padding: 20px;
      border-radius: 8px; box-shadow: 0 0 10px #ccc;
    }
    input, select {
      width: 100%; padding: 10px; margin: 10px 0;
      border: 1px solid #ccc; border-radius: 5px;
    }
    button {
      background: #3aafa9; color: white; border: none;
      padding: 10px 20px; border-radius: 5px; cursor: pointer;
    }
    button:hover { background: #2b7a78; }
  </style>
</head>
<body>
<header><h1>Hotel Management System</h1></header>

<nav>
  <a href="dashboard.jsp">Dashboard</a>
  <a href="manageRooms.jsp">Manage Rooms</a>
  <a href="checkin.jsp">Check-in</a>
  <a href="checkout.jsp">Checkout</a>
  <a href="reports.jsp">Reports</a>
</nav>

<div class="container">
  <h2>Customer Check-in</h2>
  <form action="CheckInServlet" method="post">
    <input type="text" name="customer_name" placeholder="Customer Name" required>
    <input type="text" name="phone" placeholder="Phone Number" required>

    <select name="room_no" required>
      <option value="">Select Available Room</option>
      <%
        try {
          CheckInDAO dao = new CheckInDAO();
          List<String> rooms = dao.getAvailableRooms();
          for(String r : rooms) {
      %>
        <option value="<%=r%>"><%=r%></option>
      <% } } catch(Exception e) { e.printStackTrace(); } %>
    </select>

    <button type="submit">Check In</button>
  </form>
</div>
</body>
</html>
