<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*, java.util.*, com.classes.Product1" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Cart</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Inter', sans-serif;
        background: #f9f9fb;
        margin: 0;
        padding: 0 20px 60px 20px; /* padding-bottom for space */
    }

    h1 {
        text-align: center;
        margin-top: 30px;
        color: #333;
    }

    .table-container {
        display: flex;
        justify-content: center;
        margin-top: 20px;
    }

    table {
        width: 90%;
        max-width: 900px;
        border-collapse: collapse;
        background: rgba(255, 255, 255, 0.85);
        backdrop-filter: blur(10px);
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
    }

    th, td {
        padding: 12px 16px;
        text-align: center;
        border-bottom: 1px solid #ddd;
        font-size: 0.95rem;
    }

    th {
        background-color: #f2f2f2;
        color: #333;
        font-weight: 600;
    }

    tr:hover {
        background-color: #f9f9f9;
    }

    .total {
        font-weight: bold;
        text-align: center;
        margin-top: 30px;
        font-size: 20px;
        color: #222;
    }

    .button-container {
        display: flex;
        justify-content: space-between;
        width: 90%;
        max-width: 900px;
        margin: 40px auto 0;
    }

    .btn {
        padding: 12px 24px;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        background-color: #4CAF50;
        color: white;
        transition: background-color 0.3s;
        font-weight: 600;
    }

    .btn:hover {
        background-color: #45a049;
    }

    .logout {
        background-color: #f44336;
    }

    .logout:hover {
        background-color: #da190b;
    }
</style>
</head>
<body>

<%
    // Retrieve product data from request
    String name = request.getParameter("pname");
    int id = Integer.parseInt(request.getParameter("id"));
    float price = Float.parseFloat(request.getParameter("price"));
    String company = request.getParameter("company");

    // Get or create cart session
    Vector<Product1> cart = (Vector<Product1>) session.getAttribute("cart");
    if (cart == null) {
        cart = new Vector<Product1>();
        session.setAttribute("cart", cart);
    }

    // Add product to cart
    Product1 p1 = new Product1(name, id, price, company);
    cart.add(p1);

    float sum = 0;
%>

<h1>Your Cart</h1>

<div class="table-container">
    <table>
        <tr>
            <th>Product Name</th>
            <th>ID</th>
            <th>Price</th>
            <th>Company</th>
        </tr>
        <%
            for (Product1 p : cart) {
                sum += p.getPrice();
        %>
        <tr>
            <td><%= p.getName() %></td>
            <td><%= p.getId() %></td>
            <td>₹<%= p.getPrice() %></td>
            <td><%= p.getCompany() %></td>
        </tr>
        <% } %>
    </table>
</div>

<div class="total">
    Total is: ₹<%= sum %>
</div>

<div class="button-container">
    <form action="DisplayProduct1.jsp">
        <button type="submit" class="btn">Back</button>
    </form>

    <form action="Logout1.jsp">
        <button type="submit" class="btn logout">Logout</button>
    </form>
</div>

</body>
</html>
