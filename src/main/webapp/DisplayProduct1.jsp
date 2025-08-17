<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.* , java.util.* "%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	
	<%@include file="ProductFormcopy.html"%>

<!-- Product Detail Table Title -->
<h1 style="text-align: center; font-family: 'Inter', sans-serif; margin-top: 30px;">Product Detail Table :</h1>

<!-- Google Font (only once if not already loaded) -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">

<style>
    .table-container {
        display: flex;
        justify-content: center;
        margin-top: 20px;
        font-family: 'Inter', sans-serif;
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

    a {
        color: #5b6dfb;
        font-weight: 600;
        text-decoration: none;
    }

    a:hover {
        text-decoration: underline;
    }
</style>

<div class="table-container">
    <table>
        <tr>
            <th>Name</th>
            <th>ID</th>
            <th>Price</th>
            <th>Company</th>
            <th>Add to Cart</th>
        </tr>
        <%
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/java", "root", "");
            PreparedStatement st = con.prepareStatement("select * from product");
            ResultSet re = st.executeQuery();

            while (re.next()) {
        %>
        <tr>
            <td><%= re.getString(1) %></td>
            <td><%= re.getInt(2) %></td>
            <td><%= re.getFloat(3) %></td>
            <td><%= re.getString(4) %></td>
            <td><a href='addtocart.jsp?pname=<%=re.getString(1)%>&id=<%=re.getInt(2)%>&price=<%=re.getFloat(3)%>&company=<%=re.getString(4)%>'>Add to cart</a></td>
        </tr>
        <%
            }
        } catch (Exception e) {
            out.println(e.getMessage());
        }
        %>
    </table>
</div>
<br><br><br><br><br>
</body>
</html>