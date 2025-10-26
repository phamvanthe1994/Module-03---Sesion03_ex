<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Danh sách dự án</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #fff;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background-color: #fff;
            padding: 25px 40px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        .add {
            display: inline-block;
            text-decoration: none;
            background-color: #28a745;
            color: white;
            padding: 8px 15px;
            border-radius: 6px;
            margin-bottom: 15px;
            transition: background-color 0.3s ease;
        }

        .add:hover {
            background-color: #218838;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px 12px;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        .btn {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 5px;
            color: white;
            margin: 0 3px;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        .btn.edit {
            background-color: #17a2b8;
        }

        .btn.edit:hover {
            background-color: #138496;
        }

        .btn.delete {
            background-color: #dc3545;
        }

        .btn.delete:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Danh sách dự án</h2>
    <a href="ex02_addProject.jsp" class="add">Thêm mới dự án</a>
    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Descriptions</th>
            <th>Image</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${projectList}" var="project" varStatus="index">
            <tr>
                <td>${project.id}</td>
                <td>${project.name}</td>
                <td>${project.description}</td>
                <td><img src="${project.image}" alt="img"></td>
                <td>
                    <a href="ex04ShowProjectServlet?id=${project.id}" class="btn edit">Chỉnh sửa</a>
                    <a href="ex03DeleteProjectServlet?id=${project.id}" class="btn delete"
                       onclick="return confirm('Bạn chắc chắn muốn xóa dự án này chứ?')">Xóa</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>