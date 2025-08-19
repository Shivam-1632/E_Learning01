<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>e Learner's</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>
  <%@include file="AdminNav.jsp" %>
<%
String admin=(String)session.getAttribute("admin");
if(admin==null || !admin.equals("admin@gmail.com")){
	response.sendRedirect("../Login.jsp?msg=LoggedOut");
}else{
String cid=request.getParameter("msg");
if(cid!=null && !cid.equals("Deleted") && !cid.equals("NotDeleted")){
	
	
	try{
		Connection conn=Database.Connect.getConnection();
		String sql="SELECT * FROM course WHERE c_id=?";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setString(1,cid);
		
		%>
		
			<div class="container">
		<p class="text-center text-info h4 mt-5">Following course will deleted</p>
		</div>
		
		<div class="container card mt-5">
		  		<div class="mt-3 mb-2 h3 text-center text-success">
		  		</div>
		  		<div class="card-body">	
		     	 <table class="table table-bordered border-5" >
		  		<thead class="table-info">
		  		<th class="text-center">Course ID</th>
		  		<th class="text-center">Course Name</th>
		  		<th class="text-center pb-3">Description</th>
		  		<th class="text-center">Project</th>
		  		<th class="text-center"> Duration</th>
		  		<th class="text-center"> Fee</th>
		  	
				</thead>
		  		<tbody>
		<%
		ResultSet rs=ps.executeQuery();
		String c_id,c_name,desc,project,duration;
		int fee;

	while(rs.next()){
		c_id=rs.getString(1);
		c_name=rs.getString(2);
		fee=rs.getInt(3);
		desc=rs.getString(4);
		project=rs.getString(5);
		duration=rs.getString(6);
		
		%>
		<tr style="border :3px solid">
			<td class="text-center"><%=c_id %></td>
			<td class="text-center"><%=c_name %></td>
			<td class="text-center" style="max-width:700px"><%=desc %></td>
			<td class="text-center"><%=project %></td>
			<td class="text-center"><%=duration %></td>
			<td class="text-center"><%=fee %></td>
			
			
			</tr>
		
		<%
	}
			%>
			
			</tbody>
			
		</table>
			 <div class="card-footer text-muted">
			 <a class="btn btn-primary rounded col-12 text-light" href="FinalDelete.jsp?msg=<%=cid%>">Delete</a>
	   
	   </form>
	  </div>
			</div>
	</div>
	<%
	}catch(Exception e){
		
	}

}else if(cid!=null && cid.equals("Deleted")){
	response.sendRedirect("AdminDashboard.jsp?msg=TrainerDeleted");
}else if(cid!=null && cid.equals("NotDeleted")){
	response.sendRedirect("AdminDashboard.jsp?msg=TrainerNotDeleted");
}
}
%>
</body>
</html>