<!DOCTYPE html>
<html>
<head>
    <title>Register - Hotel Management</title>
    <meta charset="UTF-8">
    <style>
        body { font-family: Arial, sans-serif; background:#111; color:#fff; display:flex; justify-content:center; align-items:center; height:100vh; }
        .form-box { background:#222; padding:40px; border-radius:12px; width:350px; text-align:center; }
        h2 { color:#66ff66; }
        input { width:100%; padding:12px; margin:10px 0; border:none; border-radius:6px; }
        button { width:100%; padding:12px; background:#66ff66; border:none; border-radius:6px; cursor:pointer; font-weight:bold; }
        button:hover { background:#33cc33; }
        a { color:#66ff66; text-decoration:none; display:block; margin-top:12px; }
    </style>
</head>
<body>
    <div class="form-box">
        <h2>User Registration</h2>
        <form action="RegisterServlet" method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="email" name="email" placeholder="Enter Email" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <button type="submit">Register</button>
        </form>
        <a href="login.jsp">Already have an account? Login</a>
    </div>
</body>
</html>
