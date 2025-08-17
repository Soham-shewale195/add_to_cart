<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*, java.util.*" %>
<%@ page import="java.util.Vector, com.classes.Product1" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
	// sciplet tag ,same as service method , where we can write servlet code 
		
		String user = request.getParameter("txtuser");
		String pass = request.getParameter("txtpass");
		try 
		{
			
			Class.forName("com.mysql.jdbc.Driver");
			Connection con= DriverManager.getConnection("jdbc:mysql://localhost:3306/java", "root", "");
			
			PreparedStatement st=con.prepareStatement("select* from user where user=? and pass=?");
			st.setString(1, user);
			st.setString(2, pass);
			
			ResultSet rs=  st.executeQuery();				
		if(rs.next())
		{
			out.println("<h1> Login Succesfully</h1>");
			session.setAttribute("user",user);           //new line
			Vector<Product1> cart=new Vector<Product1>();   //new line
			session.setAttribute("cart",cart);             //new line
		   response.sendRedirect("DisplayProduct1.jsp");
		   
		   
			//RequestDispatcher rd=req.getRequestDispatcher("servlet2");
			//rd.forward(req, res);
			//rd.include(req, res);
			
		}
		else
		{
			out.println("<h1> Login fail</h1>");
			response.sendRedirect("Login.html");

		}
			
		}
		catch(Exception e1 )
		{
			out.println(e1.getMessage());
		}
	%>
</body>
</html>