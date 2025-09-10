<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Project Details</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>
    <div class="project-detail-box">
        <h2>Project Details</h2>
        
        <c:if test="${not empty project}">
            <p><strong>Role:</strong> ${project.roleDescription}</p>
            <p><strong>Skills Acquired:</strong> ${project.skillsAcquired}</p>
            <p><strong>Project Folder:</strong> <a href="${project.projectFolder}" target="_blank">Download</a></p>
        </c:if>

        <c:if test="${empty project}">
            <p>Project not found.</p>
        </c:if>
    </div>

    <a href="studenthome">Back to Dashboard</a>
</body>
</html>
