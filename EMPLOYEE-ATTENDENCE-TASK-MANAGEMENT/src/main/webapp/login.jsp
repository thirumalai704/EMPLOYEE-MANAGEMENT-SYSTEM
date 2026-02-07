<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Login</title>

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

    .login-container {
        background: #ffffff;
        padding: 35px 45px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 380px;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    .form-group {
        display: flex;
        flex-direction: column;
        margin-bottom: 18px;
    }

    label {
        font-weight: bold;
        font-size: 14px;
        color: #444;
        margin-bottom: 5px;
    }

    input[type="text"] {
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="text"]:focus {
        outline: none;
        border-color: #667eea;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background-color: #667eea;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #5a67d8;
    }
</style>
</head>

<body>
    <div class="login-container">
        <h2>🔐 Employee Login</h2>

        <form action="login">

            <div class="form-group">
                <label>ENTER EMAIL</label>
                <input type="text" name="email">
            </div>

            <div class="form-group">
                <label>ENTER PASSWORD</label>
                <input type="text" name="password">
            </div>

            <input type="submit" value="Login" class="btn">
        </form>
    </div>
</body>
</html>
