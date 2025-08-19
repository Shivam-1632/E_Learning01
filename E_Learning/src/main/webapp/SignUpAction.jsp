<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.ResultSet" %>
<%@page import="java.sql.PreparedStatement" %>

<meta charset="UTF-8">
<title>eLEARNING</title>
</head>
<body>
<%
System.out.println("signUp action");
String fname=request.getParameter("fname");
String email=request.getParameter("email");
int phone=Integer.parseInt(request.getParameter("phone"));
String gender=request.getParameter("gender");
String city=request.getParameter("city");
String state=request.getParameter("state");
String country=request.getParameter("country");
String password=request.getParameter("password");
try{
	Connection dbs=Database.Connect.getConnection();
	if(dbs!=null){
		String q="SELECT count(*) FROM student where email=?";
		PreparedStatement ps=dbs.prepareStatement(q);
		ps.setString(1,email);
		ResultSet rs=ps.executeQuery();
		rs.next();
		int i=0;
		i=rs.getInt(1);
		System.out.println(i);
		if(i==0){
			String sql="INSERT INTO student VALUES(?,?,?,?,?,?,?,?)";
			PreparedStatement pstmt=dbs.prepareStatement(sql);
			pstmt.setString(1,fname);
			pstmt.setString(2,email);
			pstmt.setInt(3,phone);
			pstmt.setString(4,gender);
			pstmt.setString(5,city);
			pstmt.setString(6,state);
			pstmt.setString(7,country);
			pstmt.setString(8,password);
			int result=0;
			result=pstmt.executeUpdate();
			if(result!=0){
				//RequestDispatcher re=request.getRequestDispatcher("Login.jsp");
				//RequestDispatcher rd=request.getRequestDispatcher("index.html");
				response.sendRedirect("Login.jsp");
				%>
				<center><span>Signup successfully Please Login!!!</span></center>
				<%
				System.out.println("Record inserted");
			}else{
				%>
				<h2> Unable to insert data </h2>
				<%
			}
		}else{
			response.sendRedirect("SignUp.jsp?msg=invalid");
		}
	}else{
		System.out.println("Unable to connect Databse");
	}
		
}catch(Exception e){
	e.printStackTrace();
}


%>

</body>
</html>