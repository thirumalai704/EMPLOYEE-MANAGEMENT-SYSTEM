<!DOCTYPE html>
<html>
<head>
<title>Home</title>
<style>
body {
    margin: 0;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #667eea, #764ba2);
    font-family: Arial, sans-serif;
}

.container {
    background: #fff;
    padding: 40px 60px;
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    text-align: center;
    width: 360px;
}

/* Project title */
h1 {
    margin-bottom: 30px;
    color: #333;
    font-size: 24px;
}

/* Link container */
.action {
    margin: 15px 0;
}

/* Anchor design */
a {
    text-decoration: none;
    color: white;
    background-color: #667eea;
    padding: 14px 0;
    border-radius: 6px;
    font-size: 18px;
    display: block;
    transition: background-color 0.3s ease, transform 0.2s ease;
}

a:hover {
    background-color: #5a67d8;
    transform: translateY(-2px);
}
</style>
</head>

<body>
    <div class="container">

        <!-- Project Name -->
        <h1>Employee Management System</h1>

        <!-- Actions -->
        <div class="action">
            <a href="register.jsp">Register</a>
        </div>

        <div class="action">
            <a href="login.jsp">Login</a>
        </div>

    </div>
</body>
</html>
