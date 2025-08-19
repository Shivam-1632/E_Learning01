<%@page import="Database.Connect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>e Learner's</title>
</head>
<body>
<%
String admin=(String)session.getAttribute("admin");
if(admin==null || !admin.equals("admin@gmail.com")){
	response.sendRedirect("../Login.jsp?msg=LoggedOut");
}else{
	String cid=request.getParameter("msg");
	String c_id=request.getParameter("c_id");
	String c_name=request.getParameter("course");
	int fee=Integer.parseInt(request.getParameter("fee"));
	String dur=request.getParameter("duration");
	String project=request.getParameter("project");
	String desc=request.getParameter("description");
	try{
		Connection conn=Database.Connect.getConnection();
		String sql="UPDATE course SET c_id=?,c_name=?,fee=?,description=?,project=?,duration=? WHERE c_id=?";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setString(1,c_id);
		ps.setString(2,c_name);
		ps.setInt(3,fee);
		ps.setString(4,desc);
		ps.setString(5,project);
		ps.setString(6,dur);
		ps.setString(7,cid);
		System.out.println(cid);
		int i=0;
		System.out.println("i : "+i);
		i=ps.executeUpdate();
		if(i!=0){
			response.sendRedirect("AdminDashboard.jsp?msg=success");
		}else{
			response.sendRedirect("Edit.jsp?msg=error");
		}
		
	}catch(Exception e){
		response.sendRedirect("Edit.jsp?msg=DatabaseError");
	}
	
	
}

%>

</body>
</html>