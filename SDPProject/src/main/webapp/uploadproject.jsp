<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <form method="get" action="uploadsuccess">
    <title>Upload Project</title>
    <style>
        /* Main container to hold the sidebar and content */
        .main-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-color: #f9f9f9;
        }

        /* Sidebar (Placeholder for the student navbar) */
        .sidebar {
            width: 200px;
            background-color: #333;
        }

        /* Outer Square Container */
        .outer-square {
            width: 500px;
            height: 500px;
            background-color: #e0e0e0;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        /* Middle Square Container */
        .middle-square {
            width: 420px;
            height: 420px;
            background-color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        /* Inner Square Container */
        .upload-box {
            width: 360px;
            height: 360px;
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            align-items: center;
            text-align: center;
        }

        .upload-header {
            font-size: 24px;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
        }

        /* Form Group */
        .form-group {
            width: 100%;
            text-align: left;
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            margin-bottom: 5px;
            color: #555;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            font-size: 14px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }

        /* Button */
        .upload-btn {
            background-color: #007bff;
            color: #fff;
            padding: 10px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s ease;
        }

        .upload-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="main-container">
    <div class="sidebar">
        <%@include file="studentnavbar.jsp" %>
    </div>

    <div class="outer-square">
        <div class="middle-square">
            <div class="upload-box">
                <div class="upload-header">UPLOAD PROJECT</div>

                <form action="uploadProject" method="post" enctype="multipart/form-data">
                    <!-- Project Folder -->
                    <div class="form-group">
                        <label for="projectFolder">Project Folder:</label>
                        <input type="file" id="projectFolder" name="projectFolder" required>
                    </div>

                    <!-- Role Description -->
                    <div class="form-group">
                        <label for="roleDescription">Enter Your Role:</label>
                        <input type="text" id="roleDescription" name="roleDescription" required>
                    </div>

                    <!-- Skills Acquired -->
                    <div class="form-group">
                        <label for="skills">Skills Acquired:</label>
                        <input type="text" id="skills" name="skills" required>
                    </div>

                    <!-- Upload Button -->
                    <div class="form-group">
                        <button type="submit" class="upload-btn">Upload</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
