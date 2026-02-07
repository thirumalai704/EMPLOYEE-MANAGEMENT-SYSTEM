<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Developer</title>

<style>
    body {
        margin: 0;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #667eea, #764ba2);
        font-family: Arial, sans-serif;
    }

    .dev-menu {
        background: #ffffff;
        padding: 40px 50px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 420px;
        text-align: center;
    }

    h1 {
        margin: 18px 0;
        font-size: 22px;
    }

    a {
        text-decoration: none;
        display: block;
        padding: 14px;
        border-radius: 8px;
        background-color: #667eea;
        color: white;
        transition: all 0.3s ease;
    }

    a:hover {
        background-color: #5a67d8;
        transform: scale(1.03);
    }

    h1:last-child a {
        background-color: #e53e3e;
    }

    h1:last-child a:hover {
        background-color: #c53030;
    }
</style>
</head>

<body>
    <div class="dev-menu">

        <h1><a href="updateOption.jsp">Update Details</a></h1>
        <h1><a href="SetStatus.jsp">Change Task Status</a></h1>
        <h1><a href="logout.jsp">logout</a></h1>

    </div>
</body>
</html>
