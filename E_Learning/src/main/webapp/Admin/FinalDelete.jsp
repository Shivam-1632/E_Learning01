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
String fid=request.getParameter("msg");
try{
	Connection conn=Database.Connect.getConnection();
	String sql="DELETE FROM trainer WHERE f_id=?";
	PreparedStatement pst=conn.prepareStatement(sql);
	System.out.println("AT FINAL DELETE : "+fid);
	pst.setString(1,fid);
	int i=0;

	i=pst.executeUpdate();
	System.out.println(i);
	if(i!=0){
		response.sendRedirect("DeleteTrainer.jsp?msg=Deleted");
	}else{
		response.sendRedirect("DeleteTrainer.jsp?msg=NotDeleted");
	}
}catch(Exception e){
	
}
}
%>
</body>
</html>