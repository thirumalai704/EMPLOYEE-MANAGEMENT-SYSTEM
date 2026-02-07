<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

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

    .dashboard {
        background: #ffffff;
        padding: 35px 45px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 420px;
        text-align: center;
    }

    h2 {
        margin-bottom: 25px;
        color: #333;
    }

    h3 {
        margin: 12px 0;
    }

    a {
        text-decoration: none;
        display: block;
        padding: 12px 0;
        border-radius: 6px;
        background-color: #667eea;
        color: white;
        font-size: 16px;
        transition: background-color 0.3s ease, transform 0.2s ease;
    }

    a:hover {
        background-color: #5a67d8;
        transform: translateX(4px);
    }

    .logout a {
        background-color: #e53e3e;
    }

    .logout a:hover {
        background-color: #c53030;
    }
</style>
</head>

<body>
    <div class="dashboard">

        <h2>Admin Dashboard</h2>

        <h3><a href="addDeveloer.jsp">ADD DEVELOPER</a></h3>
        <h3><a href="createTask.jsp">CREATE TASK</a></h3>
        <h3><a href="assignTask.jsp">ASSIGN TASK</a></h3>
        <h3><a href="viewAllDeveloper">VIEW ALL DEVELOPERWITHTASK</a></h3>
        <h3><a href="deleteDeveloper.jsp">DELETE DEVELOPER</a></h3>

        <h3 class="logout"><a href="logout.jsp">LOGOUT</a></h3>

    </div>
</body>
</html>
