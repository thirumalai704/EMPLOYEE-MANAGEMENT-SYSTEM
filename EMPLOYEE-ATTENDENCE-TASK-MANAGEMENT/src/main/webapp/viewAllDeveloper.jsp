<%@page import="com.eatm.entity.Task"%>
<%@page import="com.eatm.entity.Employee"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View All Developer With Task</title>

<style>
    body {
        margin: 0;
        padding: 30px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        font-family: Arial, sans-serif;
    }

    .container {
        max-width: 900px;
        margin: auto;
    }

    .card {
        background: #ffffff;
        padding: 20px 25px;
        margin-bottom: 25px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }

    .label {
        font-weight: bold;
        color: #2d3748;
    }

    h2, h3 {
        margin: 6px 0;
        color: #4a5568;
    }

    .task-box {
        margin-top: 12px;
        padding-top: 10px;
        border-top: 1px solid #e2e8f0;
    }

    .task-title {
        font-weight: bold;
        margin-bottom: 6px;
        color: #2d3748;
    }

    .empty {
        background: #ffffff;
        padding: 20px;
        border-radius: 10px;
        text-align: center;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }
</style>
</head>

<body>
<div class="container">

<%
List<Employee> empList = (List<Employee>) request.getAttribute("employeelist");

if (empList != null && !empList.isEmpty()) {
    for (Employee employee : empList) {
%>

    <div class="card">

        <h2><span class="label">ID :</span> <%=employee.getEmployeeeId()%></h2>
        <h2><span class="label">Email :</span> <%=employee.getEmail()%></h2>
        <h2><span class="label">Name :</span> <%=employee.getEmployeeName()%></h2>
        <h2><span class="label">Phone Number :</span> <%=employee.getPhoneNumber()%></h2>
        <h2><span class="label">Salary :</span> <%=employee.getSalary()%></h2>

        <%
        List<Task> taskList = employee.getTask();
        if (taskList != null && !taskList.isEmpty()) {
        %>
            <div class="task-box">
                <div class="task-title">Task Details</div>

                <%
                for (Task task : taskList) {
                %>
                    <h3><span class="label">Task ID :</span> <%=task.getTaskId()%></h3>
                    <h3><span class="label">Duration :</span> <%=task.getDuration()%> Days</h3>
                    <h3><span class="label">Task Name :</span> <%=task.getTaskname()%></h3>
                <%
                }
                %>
            </div>
        <%
        } else {
        %>
            <h3><span class="label">Task Details :</span> No tasks assigned</h3>
        <%
        }
        %>

    </div>

<%
    }
} else {
%>
    <div class="empty">
        <h2>No developers found</h2>
    </div>
<%
}
%>

</div>
</body>
</html>
