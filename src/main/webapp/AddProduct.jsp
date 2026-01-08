<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Product</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #f6d365, #fda085);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .form-container {
        background: #fff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        width: 380px;
        text-align: center;
    }

    h2 {
        color: #333;
        margin-bottom: 25px;
    }

    label {
        display: block;
        text-align: left;
        margin-bottom: 5px;
        color: #555;
        font-weight: bold;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 15px;
        transition: all 0.3s ease;
    }

    input[type="text"]:focus {
        border-color: #f57c00;
        outline: none;
        box-shadow: 0 0 5px rgba(245, 124, 0, 0.3);
    }

    input[type="submit"] {
        background-color: #4CAF50;
        color: white;
        border: none;
        padding: 10px 25px;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #45a049;
        transform: scale(1.05);
    }

    a {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        color: #2196F3;
        font-weight: bold;
        transition: color 0.3s ease;
    }

    a:hover {
        color: #0b7dda;
        text-decoration: underline;
    }
</style>
</head>

<body>
    <div class="form-container">
        <h2> Add Product</h2>

        <form action="ProductServlet" method="post">
            <label>Product ID:</label>
            <input type="text" name="pid" required>

            <label>Product Name:</label>
            <input type="text" name="pname" required>

            <label>Product Price:</label>
            <input type="text" name="pprice" required>

            <input type="hidden" name="action" value="add">
            <input type="submit" value="Add Product">
        </form>

        <a href="index.jsp">Back to Main Page</a>
    </div>
</body>
</html>
