<%@page import="jakarta.servlet.http.HttpSession"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Details</title>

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

    .update-box {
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

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin: 12px 0;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="text"]:focus {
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

    <div class="update-box">

        <%  
        String option =  request.getParameter("option");
        session.setAttribute("option" , option); 
        if(option.equals("employeeName"))
        {
        %>
            <form action="update">
                ENTER NEW NAME :
                <input type="text" name="employeeName" />
                <input type="submit" value="update name">
            </form>

        <% } else if(option.equals("email")) { %>

            <form action="update">
                ENTER NEW EMAIL :
                <input type="text" name="email" />
                <input type="submit" value="update email">
            </form>

        <% } else if(option.equals("phoneNumber")) { %> 

            <form action="update">
                ENTER NEW PHONENUMBER :
                <input type="text" name="phoneNumber"/>
                <input type="submit" value="update phoneNumber">
            </form>

        <% } %>

    </div>

</body>
</html>
