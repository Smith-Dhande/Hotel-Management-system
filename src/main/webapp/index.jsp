
<!DOCTYPE html>
<html>
<head>
    <title>Hotel Management System</title>
    <meta charset="UTF-8">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: url('hotel-bg.jpg') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .welcome-box {
            background: rgba(0, 0, 0, 0.7);
            padding: 50px;
            border-radius: 12px;
            text-align: center;
            color: #fff;
            width: 450px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.6);
        }

        h1 {
            font-size: 32px;
            margin-bottom: 20px;
            color: #66ffcc;
        }

        p {
            font-size: 16px;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .btn {
            display: block;
            margin: 12px auto;
            padding: 14px;
            width: 80%;
            background: #66ffcc;
            color: #000;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .btn:hover {
            background: #33cc99;
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <div class="welcome-box">
        <h1>Welcome to Hotel Management System</h1>
        <p>Manage customers, rooms, check-in, check-out, billing, and payments easily from one place.</p>
        <a href="register.jsp" class="btn">Register</a>
        <a href="login.jsp" class="btn">Login</a>
    </div>
</body>
</html>
```
