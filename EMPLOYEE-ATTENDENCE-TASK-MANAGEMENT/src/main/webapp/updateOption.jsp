<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>update Developer</title>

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

    .option-box {
        background: #ffffff;
        padding: 35px 45px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 420px;
        text-align: center;
    }

    form {
        margin-top: 10px;
    }

    select {
        width: 100%;
        padding: 10px;
        margin: 12px 0 18px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 15px;
    }

    select:focus {
        outline: none;
        border-color: #667eea;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #667eea;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #5a67d8;
    }
</style>
</head>

<body>
    <div class="option-box">

        <form action="updateDetails.jsp">
            SELECT OPTION :
            <select name="option">
                <option value="employeeName">name</option>
                <option value="email">email</option>
                <option value="phoneNumber">phone number</option>
            </select>

            <input type="submit" value="next">
        </form>

    </div>
</body>
</html>
