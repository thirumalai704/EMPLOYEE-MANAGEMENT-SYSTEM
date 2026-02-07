<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Developer</title>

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

    .form-box {
        background: #ffffff;
        padding: 35px 45px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 750px;
    }

    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        column-gap: 30px;
    }

    .form-group {
        margin-bottom: 14px;
    }

    input[type="text"] {
        width: 100%;
        padding: 9px 10px;
        margin-top: 6px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="text"]:focus {
        outline: none;
        border-color: #667eea;
    }

    .submit-box {
        margin-top: 20px;
        grid-column: span 2;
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
    <div class="form-box">

        <form action="addDeveloper">

            <div class="form-grid">

                <div class="form-group">
                    ENTER NAME :
                    <input type="text" name="employeeName">
                </div>

                <div class="form-group">
                    ENTER EMAIL :
                    <input type="text" name="email">
                </div>

                <div class="form-group">
                    ENTER PASSWORD :
                    <input type="text" name="password">
                </div>

                <div class="form-group">
                    ENTER SALARY :
                    <input type="text" name="salary">
                </div>

                <div class="form-group">
                    ENTER PHONENUMBER :
                    <input type="text" name="phoneNumber">
                </div>

                <div class="form-group">
                    ENTER HOUSE NUMBER :
                    <input type="text" name="houseNumber">
                </div>

                <div class="form-group">
                    ENTER AREA :
                    <input type="text" name="area">
                </div>

                <div class="form-group">
                    ENTER CITY :
                    <input type="text" name="city">
                </div>

                <div class="form-group">
                    ENTER STATE :
                    <input type="text" name="state">
                </div>

                <div class="form-group">
                    ENTER COUNTRY :
                    <input type="text" name="country">
                </div>

                <div class="form-group">
                    ENTER PINCODE :
                    <input type="text" name="pincode">
                </div>

                <div class="submit-box">
                    <input type="submit" value="REGISTER" />
                </div>

            </div>
        </form>

    </div>
</body>
</html>
