<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Failed</title>

<style>
    body {
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #e53e3e, #fc8181);
        font-family: Arial, sans-serif;
    }

    .error-box {
        background: #ffffff;
        padding: 40px 60px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        text-align: center;
    }

    h1 {
        color: #c53030;
        font-size: 32px;
        margin-bottom: 25px;
    }

    button {
        padding: 12px 26px;
        background-color: #667eea;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease, transform 0.2s ease;
    }

    button:hover {
        background-color: #5a67d8;
        transform: translateY(-2px);
    }
</style>
</head>

<body>
    <div class="error-box">
        <h1>login failed</h1>

        <!-- Back button -->
        <button onclick="history.back()">Back</button>
    </div>
</body>
</html>
