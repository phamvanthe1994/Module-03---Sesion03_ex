<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>ADD PROJECT</title>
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
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
            padding: 25px 30px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }

        .btn {
            background-color: #007bff;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            transition: background-color 0.2s ease;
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
    <h2>Thêm dự án</h2>
    <form action="ex02AddProjectServlet" method="post">
        <label for="name">Tên dự án:</label>
        <input type="text" id="name" name="name" required>

        <label for="description">Mô tả:</label>
        <input type="text" id="description" name="description" required>

        <label for="image">Image URL:</label>
        <input type="text" id="image" name="image" placeholder="images/ten_anh.jpg" required>

        <button type="submit" class="btn">Thêm dự án</button>
    </form>
    <a href="ex01Servlet" class="back">Quay trở lại danh sách</a>

</div>

</body>
</html>
