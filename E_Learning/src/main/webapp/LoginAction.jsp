<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING</title>
</head>
<body>
<%
String email=request.getParameter("email");
String password=request.getParameter("password");
System.out.println("LoginAction "+email);
if(email.equals("admin@gmail.com") && password.equals("admin123")){
	//session.getSession();
	System.out.println(email);
	session.setAttribute("admin",email);
	response.sendRedirect("Admin/AdminDashboard.jsp");
	
}else{
	Connection dbs=Database.Connect.getConnection();
	if(dbs!=null){
		
		String sql="SELECT count(*) FROM student WHERE email=?";
		PreparedStatement ps=dbs.prepareStatement(sql);
		ps.setString(1,email);
		ResultSet rs=ps.executeQuery();
		rs.next();
		int i=0;
		i=rs.getInt(1);
		System.out.println("Testing>>>>>>>>>");
		if(i!=0){
			System.out.println("Email found"+i);
			i=0;
			sql="SELECT count(*) FROM student WHERE email=? AND password=?";
			PreparedStatement pst=dbs.prepareStatement(sql);
			pst.setString(1,email);
			pst.setString(2,password);
			rs=pst.executeQuery();
			rs.next();
			i=rs.getInt(1);
			System.out.println("I : "+i);
			System.out.println("pass : "+password);
			if(i!=0){
			String ssql="SELECT * FROM student WHERE email=? AND password=?";
			PreparedStatement pstm=dbs.prepareStatement(ssql);
			pstm.setString(1,email);
			pstm.setString(2,password);
			rs=pstm.executeQuery();
			rs.next();
			//while(rs.next()){
				//System.out.print("Hello"+rs.getString(1)+"     ");
				//System.out.print(rs.getString(2)+"     ");
				//System.out.print(rs.getString(3)+"     ");
				//System.out.print(rs.getString(4)+"     ");
			   // System.out.print(rs.getString(5)+"     ");
				//System.out.println(rs.getString(6)+"     ");
				
			//}
			String user=rs.getString("fname");
			session.setAttribute("user",user);
			System.out.println("Login userrrr ;"+user);
			response.sendRedirect("Student/StudentDashboard.jsp");
			
			}else{
				response.sendRedirect("Login.jsp?msg=invalidPassword");
			}
		}else{
			response.sendRedirect("Login.jsp?msg=invalidEmail");
		}
		
		
		
		
	}else{
		System.out.println("Unable to connect with database!!!!");
		response.sendRedirect("Login.jsp?msg=connectionFailed");
	}


	

	
}
%>
</body>
</html>