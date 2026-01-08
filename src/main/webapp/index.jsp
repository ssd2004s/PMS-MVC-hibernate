<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Product Management System</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #a8edea, #fed6e3);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #fff; /* ✅ Removed the extra space that caused CSS error */
        padding: 30px 40px;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        text-align: center;
        width: 350px;
    }

    h1 {
        color: #333;
        margin-bottom: 25px;
    }

    .btn {
        display: block;
        margin: 15px auto;
        width: 200px;
        padding: 10px;
        text-decoration: none;
        color: white;
        font-size: 16px;
        font-weight: bold;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    .add-btn {
        background-color: #4CAF50;
    }

    .add-btn:hover {
        background-color: #45a049;
    }

    .delete-btn {
        background-color: #f44336;
    }

    .delete-btn:hover {
        background-color: #da190b;
    }

    .search-btn {
        background-color: #2196F3;
    }

    .search-btn:hover {
        background-color: #0b7dda;
    }

    footer {
        margin-top: 20px;
        font-size: 12px;
        color: #555;
    }
</style>
</head>

<body>
    <div class="container">
        <h1>Product Management</h1>
        
        <a href="AddProduct.jsp" class="btn add-btn">Add Product</a>
        <a href="DeleteProduct.jsp" class="btn delete-btn">Delete Product</a>
        <a href="searchProduct.jsp" class="btn search-btn">Search Product</a>
        
        <footer>
            <p>Developed by Sanika </p>
        </footer>
    </div>
</body>
</html>
