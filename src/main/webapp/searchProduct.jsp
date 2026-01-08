<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Search Product</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #74ebd5, #ACB6E5);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    form {
        background: #ffffff;
        padding: 30px 40px;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        text-align: center;
    }

    h2 {
        color: #0078d7;
        margin-bottom: 20px;
    }

    input[type="text"] {
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
        width: 250px;
        font-size: 15px;
        transition: 0.3s;
    }

    input[type="text"]:focus {
        border-color: #0078d7;
        outline: none;
        box-shadow: 0 0 5px rgba(0, 120, 215, 0.5);
    }

    input[type="submit"] {
        margin-top: 15px;
        padding: 10px 20px;
        background-color: #0078d7;
        color: white;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 15px;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #005fa3;
        transform: scale(1.05);
    }

    a {
        display: block;
        margin-top: 20px;
        color: #0078d7;
        text-decoration: none;
        font-weight: bold;
        transition: 0.3s;
    }

    a:hover {
        color: #004a99;
        text-decoration: underline;
    }
</style>
</head>

<body>
    <form action="ProductServlet" method="post">
        <h2> Search Product</h2>
        <label>Enter Product ID:</label><br>
        <input type="text" name="pid" required><br><br>

        <input type="hidden" name="action" value="search">
        <input type="submit" value="Search Product"><br><br>

        <a href="index.jsp">Go To Main Page</a>
    </form>
</body>
</html>
