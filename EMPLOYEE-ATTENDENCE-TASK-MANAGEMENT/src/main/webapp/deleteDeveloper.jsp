<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Developer</title>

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

    .delete-box {
        background: #ffffff;
        padding: 35px 45px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 400px;
        text-align: center;
    }

    form {
        margin-top: 10px;
    }

    input[type="number"] {
        width: 100%;
        padding: 10px;
        margin: 12px 0 18px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="number"]:focus {
        outline: none;
        border-color: #e53e3e;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #e53e3e;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #c53030;
    }
</style>
</head>

<body>
    <div class="delete-box">

        <form action="delete">
            ENTER DEVELOPER ID
            <input type="number" name="employeeeId" />
            <input type="submit" value="DELETE"/>
        </form>

    </div>
</body>
</html>
