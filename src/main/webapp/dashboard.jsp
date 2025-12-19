<%@page import="com.mycompany.hotel.User"%>

<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Hotel Management</title>
    <meta charset="UTF-8">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f0f0f0;
        }
        header {
            background: #222;
            color: #fff;
            padding: 15px;
            text-align: center;
        }
        header h1 {
            margin: 0;
            font-size: 24px;
        }
        header .welcome {
            font-size: 16px;
            margin-top: 5px;
            color: #66ffcc;
        }
        nav {
            background: #333;
            display: flex;
            justify-content: center;
            padding: 10px 0;
        }
        nav a {
            color: #fff;
            text-decoration: none;
            margin: 0 20px;
            font-weight: bold;
            transition: 0.3s;
        }
        nav a:hover {
            color: #66ffcc;
        }
        .container {
            padding: 40px;
            text-align: center;
        }
        .card {
            display: inline-block;
            width: 220px;
            background: #fff;
            margin: 20px;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.2);
            transition: 0.3s;
        }
        .card:hover {
            transform: scale(1.05);
            background: #e6fff5;
        }
        .card h3 {
            margin-bottom: 15px;
            color: #333;
        }
        .card a {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 15px;
            background: #66ffcc;
            color: #000;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
        }
        .card a:hover {
            background: #33cc99;
        }
        .logout {
            position: absolute;
            right: 20px;
            top: 20px;
            background: #ff6666;
            padding: 8px 15px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-weight: bold;
        }
        .logout:hover {
            background: #cc0000;
        }
    </style>
</head>
<body>
    <header>
        <h1>Hotel Management Dashboard</h1>
        <p class="welcome">Welcome, <%= user.getUsername() %> ?</p>
        <a href="logout.jsp" class="logout">Logout</a>
    </header>

    <nav>
        <a href="checkin.jsp">Check-in</a>
        <a href="checkout.jsp">Checkout</a>
        <a href="manageRooms.jsp">Manage Rooms</a>
        <a href="billing.jsp">Billing</a>
    </nav>

    <div class="container">
        <div class="card">
            <h3>Customer Check-in</h3>
            <a href="checkin.jsp">Go ?</a>
        </div>
        <div class="card">
            <h3>Customer Checkout</h3>
            <a href="checkout.jsp">Go ?</a>
        </div>
        <div class="card">
            <h3>Manage Rooms</h3>
            <a href="manageRooms.jsp">Go ?</a>
        </div>
        <div class="card">
            <h3>Billing & Payments</h3>
            <a href="billDetails.jsp">Go ?</a>
        </div>
    </div>
</body>
</html>
