<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.Connection" %>
<%@page import="java.sql.ResultSet" %>
<%@page import="java.sql.PreparedStatement" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>e Learner's</title>
</head>
<body>
<%
String admin=(String)session.getAttribute("admin");
if(!admin.equals("admin@gmail.com")){
	response.sendRedirect("../Login.jsp?msg=LoggedOut");
}
else{
	String c_id=request.getParameter("c_id");
	String course=request.getParameter("course");
	int fee=Integer.parseInt(request.getParameter("fee"));
	String desc=request.getParameter("desc");
	String project=request.getParameter("project");
	String duration=request.getParameter("duration");
	
	Part part = request.getPart("img");
	
	String originalFileName = null;//extractFileName(part);
	
	String contentType = part.getContentType();
	if (!contentType.startsWith("image/")) {
        response.getWriter().println("Error: Only image files are allowed.");
        return;
    }
/* 	String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
	 String newFileName = System.currentTimeMillis() + fileExtension;
	 String applicationPath = getServletContext().getRealPath("");
	 String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
	 File uploadDir = new File(uploadPath);
	 if (!uploadDir.exists()) {
         uploadDir.mkdirs();
     } */
	
	Connection conn=null;
	try{
		conn=Database.Connect.getConnection();
		String sql="INSERT INTO course VALUES(?,?,?,?,?,?)";
		PreparedStatement pst=conn.prepareStatement(sql);
		pst.setString(1,c_id);
		pst.setString(2,course);
		pst.setInt(3,fee);
		pst.setString(4,desc);
		pst.setString(5,project);
		pst.setString(6,duration);
		int i=0;
		i=pst.executeUpdate();
		if(i>0){
			response.sendRedirect("AddCourse.jsp?msg=Added");
		}else{
			response.sendRedirect("AddCourse.jsp?msg=NotAdded");
		}
	}catch(Exception e){
		response.sendRedirect("AddCourse.jsp?msg=DatabaseError");
		e.printStackTrace();
		
	}
	
	
}



%>
</body>
</html>