<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Checkout - Hotel Management System</title>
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
      width: 90%;
      margin: 30px auto;
      background: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 0 10px #ccc;
    }
    h2 { color: #2b7a78; text-align: center; }
    form {
      display: flex;
      flex-direction: column;
      max-width: 400px;
      margin: 0 auto;
    }
    label {
      font-weight: 600;
      margin-top: 10px;
    }
    input[type="number"], input[type="text"] {
      padding: 10px;
      margin: 8px 0;
      border: 1px solid #ccc;
      border-radius: 5px;
    }
    button {
      padding: 10px;
      background: #2b7a78;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-weight: 600;
      margin-top: 10px;
      transition: background 0.3s;
    }
    button:hover { background: #3aafa9; }
    .message, .error {
      text-align: center;
      font-weight: bold;
      margin-top: 20px;
    }
    .message { color: green; }
    .error { color: red; }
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
  <h2>Checkout Guest</h2>

  <form action="CheckoutServlet" method="post">
    <label>Room Number:</label>
    <input type="number" name="room_no" required>

    <label>Total Amount (₹):</label>
    <input type="number" step="0.01" name="total_amount" required>

    <button type="submit">Complete Checkout</button>
  </form>

  <% if ("true".equals(request.getParameter("success"))) { %>
    <p class="message">✅ Checkout completed successfully!</p>
  <% } else if ("true".equals(request.getParameter("error"))) { %>
    <p class="error">❌ Error completing checkout. Please try again.</p>
  <% } %>
</div>

</body>
</html>
