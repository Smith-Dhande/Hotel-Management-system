<!DOCTYPE html>
<html>
<head>
    <title>Login - Hotel Management</title>
    <meta charset="UTF-8">
    <style>
        body { font-family: Arial, sans-serif; background:#222; color:#fff; display:flex; justify-content:center; align-items:center; height:100vh; }
        .form-box { background:#333; padding:40px; border-radius:12px; width:350px; text-align:center; }
        h2 { color:#66ccff; }
        input { width:100%; padding:12px; margin:10px 0; border:none; border-radius:6px; }
        button { width:100%; padding:12px; background:#66ccff; border:none; border-radius:6px; cursor:pointer; font-weight:bold; }
        button:hover { background:#3399ff; }
        a { color:#66ccff; text-decoration:none; display:block; margin-top:12px; }
    </style>
</head>
<body>
    <div class="form-box">
        <h2>User Login</h2>
        <form action="LoginServlet" method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <button type="submit">Login</button>
        </form>
        <a href="register.jsp">Don?t have an account? Register</a>
    </div>
</body>
</html>
