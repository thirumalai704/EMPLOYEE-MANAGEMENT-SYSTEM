<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Registration</title>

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

    .form-container {
        background: #ffffff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 800px;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 18px 30px;
    }

    .form-group {
        display: flex;
        flex-direction: column;
    }

    label {
        font-weight: bold;
        font-size: 14px;
        color: #444;
        margin-bottom: 5px;
    }

    input[type="text"] {
        padding: 8px 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="text"]:focus {
        outline: none;
        border-color: #667eea;
    }

    .btn {
        margin-top: 25px;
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
    <div class="form-container">
        <h2>📝 Employee Registration</h2>

        <form action="register">

            <div class="form-grid">

                <div class="form-group">
                    <label>ENTER NAME</label>
                    <input type="text" name="employeeName">
                </div>

                <div class="form-group">
                    <label>ENTER EMAIL</label>
                    <input type="text" name="email">
                </div>

                <div class="form-group">
                    <label>ENTER PASSWORD</label>
                    <input type="text" name="password">
                </div>

                <div class="form-group">
                    <label>ENTER SALARY</label>
                    <input type="text" name="salary">
                </div>

                <div class="form-group">
                    <label>ENTER PHONENUMBER</label>
                    <input type="text" name="phoneNumber">
                </div>

                <div class="form-group">
                    <label>ENTER HOUSE NUMBER</label>
                    <input type="text" name="houseNumber">
                </div>

                <div class="form-group">
                    <label>ENTER AREA</label>
                    <input type="text" name="area">
                </div>

                <div class="form-group">
                    <label>ENTER CITY</label>
                    <input type="text" name="city">
                </div>

                <div class="form-group">
                    <label>ENTER STATE</label>
                    <input type="text" name="state">
                </div>

                <div class="form-group">
                    <label>ENTER COUNTRY</label>
                    <input type="text" name="country">
                </div>

                <div class="form-group">
                    <label>ENTER PINCODE</label>
                    <input type="text" name="pincode">
                </div>

            </div>

            <input type="submit" value="REGISTER" class="btn"/>

        </form>
    </div>
</body>
</html>
