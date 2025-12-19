<%@ page import="com.mycompany.hotel.ReportDAO, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Reports - Hotel Management System</title>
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
      width: 90%;
      margin: 30px auto;
      background: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 0 10px #ccc;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }
    th, td {
      padding: 10px;
      border: 1px solid #ccc;
      text-align: center;
    }
    th { background: #2b7a78; color: white; }
    h2 { color: #2b7a78; }
    .total {
      text-align: right;
      font-weight: bold;
      margin-top: 20px;
      font-size: 18px;
      color: #17252a;
    }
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
  <h2>Hotel Reports (Completed Checkouts)</h2>

  <table>
    <tr>
      <th>ID</th>
      <th>Customer Name</th>
      <th>Phone</th>
      <th>Room Number</th>
      <th>Check-in Date</th>
      <th>Checkout Date</th>
      <th>Total Amount (₹)</th>
    </tr>
<%
    double totalRevenue = 0;
    try {
        ReportDAO dao = new ReportDAO();
        List<Map<String, Object>> list = dao.getAllReports();

        if(list != null && !list.isEmpty()) {
            for(Map<String, Object> report : list) {
                Object id = report.get("id");
                Object name = report.get("customer_name");
                Object phone = report.get("phone");
                Object room = report.get("room_number");
                Object checkin = report.get("checkin_date");
                Object checkout = report.get("checkout_date");
                Object amountObj = report.get("total_amount");

                double amount = 0;
                if(amountObj != null) {
                    amount = ((Number) amountObj).doubleValue();
                    totalRevenue += amount;
                }
%>
    <tr>
      <td><%= id != null ? id : "-" %></td>
      <td><%= name != null ? name : "-" %></td>
      <td><%= phone != null ? phone : "-" %></td>
      <td><%= room != null ? room : "-" %></td>
      <td><%= checkin != null ? checkin : "-" %></td>
      <td><%= checkout != null ? checkout : "-" %></td>
      <td>₹<%= amount %></td>
    </tr>
<%
            }
        } else {
%>
    <tr>
      <td colspan="7">No records found.</td>
    </tr>
<%
        }
    } catch(Exception e) {
        e.printStackTrace();
%>
    <tr>
      <td colspan="7">Error loading reports.</td>
    </tr>
<%
    }
%>
  </table>

  <p class="total">Total Revenue: ₹<%= totalRevenue %></p>
</div>
</body>
</html>
