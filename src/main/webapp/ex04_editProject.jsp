<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>EDIT PROJECT</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 400px;
            margin: 80px auto;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 25px 30px;

        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333333;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-bottom: 5px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .btn {
            background-color: #007bff;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .back {
            display: inline-block;
            text-decoration: none;
            color: #007bff;
            margin-top: 15px;
            text-align: center;
        }

        .back:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Cập nhật dự án</h2>
    <form action="ex04EditProjectServlet" method="post">
        <input type="hidden" name="id" value="${project.id}">

        <label for="name">Tên dự án</label>
        <input type="text" id="name" name="name" value="${project.name}" required>

        <label for="description">Mô tả</label>
        <input type="text" id="description" name="description" value="${project.description}">

        <label for="image">Image URL:</label>
        <input type="text" id="image" name="image" value="${project.image}">

        <button type="submit" class="btn">Cập nhật dự án</button>
    </form>
    <a href="ex01Servlet" class="back">Quay lại danh sách</a>


</div>

</body>
</html>
