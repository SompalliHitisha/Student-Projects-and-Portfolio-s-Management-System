<%@ page import="com.klef.jfsd.springboot.model.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
Student emp = (Student) session.getAttribute("student");
if (emp == null) {
    response.sendRedirect("studentsessionexp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Home</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        margin: 0;
        padding: 0;
    }

    /* Centering the main container */
    .main-container {
        display: flex; /* Flexbox container */
        justify-content: center; /* Centers horizontally */
        align-items: center; /* Centers vertically */
        height: 100vh; /* Full viewport height */
        padding: 20px;
    }

    /* Profile Box styling */
    .profile-box {
        width: 350px; /* Fixed width */
        height: auto; /* Dynamic height based on content */
        padding: 20px;
        border: 2px solid #333;
        border-radius: 15px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        background-color: #fff;
        text-align: left; /* Align text to the left */
        overflow: auto;
    }

    /* Profile information inside the box */
    .profile-box p {
        font-size: 14px;
        margin: 10px 0;
    }

    .profile-box b {
        font-size: 16px;
    }

    /* Heading styling */
    h3 {
        text-align: center;
        text-decoration: underline;
        margin-bottom: 20px;
    }

    /* Add some space between the content and borders */
    .profile-box p b {
        margin-right: 10px;
    }
</style>
</head>
<body>

<%@include file="studentnavbar.jsp" %>

<!-- Main Container for Profile Box -->
<div class="main-container">

    <div>
        <h3>My Profile</h3>

        <!-- Profile Information in a Square Box -->
        <div class="profile-box">
            <p><b>ID:</b> <%= emp.getId() %></p>
            <p><b>NAME:</b> <%= emp.getName() %></p>
            <p><b>GENDER:</b> <%= emp.getGender() %></p>
            <p><b>DATE OF BIRTH:</b> <%= emp.getDateofbirth() %></p>
            <p><b>DEPARTMENT:</b> <%= emp.getDepartment() %></p>
            <p><b>SALARY:</b> <%= emp.getGpa() %></p>
            <p><b>LOCATION:</b> <%= emp.getLocation() %></p>
            <p><b>EMAIL:</b> <%= emp.getEmail() %></p>
            <p><b>CONTACT:</b> <%= emp.getContact() %></p>
            <p><b>STATUS:</b> <%= emp.getStatus() %></p>
        </div>
    </div>

</div>

</body>
</html>
