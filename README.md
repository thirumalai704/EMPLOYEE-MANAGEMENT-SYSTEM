# Employee Attendance Task Management System

A Java-based web application built using **Spring MVC** to manage employee details, task assignments, and attendance tracking.

---

## 🚀 Project Overview

The **Employee Attendance Task Management System** is designed to help organizations manage:

- Employee registration and login
- Developer and admin roles
- Task creation and assignment
- Task status updates
- Attendance login/logout
- Viewing developers along with assigned tasks

This project follows the **Spring MVC architecture** and uses **JSP** for the view layer.

---

## 🛠️ Technologies Used

- Java (JDK 17 / 21)
- Spring MVC
- JSP & JSTL
- Hibernate / JPA
- MySQL Database
- Maven
- Apache Tomcat (9 / 10)
- HTML & CSS

---
```
EMPLOYEE-ATTENDENCE-TASK-MANAGEMENT
├── src
│ ├── main
│ │ ├── java # Controllers, Services, Entities
│ │ ├── resources # Application configuration
│ │ └── webapp # JSP pages
│ └── test
├── pom.xml
└── README.md

## 📂 Project Structure
```

---

## ✨ Features

### Admin Module
- Add Developer
- Create Task
- Assign Task to Developer
- View All Developers with Tasks
- Delete Developer
- Logout

### Developer Module
- Login
- Update Profile Details
- Change Task Status
- Logout

### Attendance Module
- Employee Login
- Employee Logout
- Attendance Tracking

---

## 🔐 Roles

- **Admin**: Manages developers and tasks
- **Developer**: Updates details and task status

---

## ⚙️ How to Run the Project

### 1️⃣ Prerequisites
- JDK installed and `JAVA_HOME` configured
- Apache Tomcat installed
- MySQL running

### 2️⃣ Database Setup
- Create a MySQL database
- Update database credentials in your configuration file

### 3️⃣ Build the Project
```bash
mvn clean package


