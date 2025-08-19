<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
</head>
<body>
<%@include file="AdminNav.jsp" %>
<%
String admin=(String)session.getAttribute("admin");
if(admin==null || !admin.equals("admin@gmail.com")){
	response.sendRedirect("../Login.jsp?msg=LoggedOut");
}else{
String id=request.getParameter("msg");
if(id!=null && !id.equals("Deleted") && !id.equals("NotDeleted")){
	try{
		Connection conn=Database.Connect.getConnection();
		String sql="SELECT * FROM trainer WHERE f_id=?";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setString(1,id);
		
		%>
		
			<div class="container">
		<p class="text-center text-info h4 mt-5">Following Trainer will be deleted</p>
		</div>
		
		<div class="container card mt-5">
		  		<div class="mt-3 mb-2 h3 text-center text-success">
		  		</div>
		  		<div class="card-body">	
		     	 <table class="table table-bordered border-5" >
		  		<thead class="table-info">
		  		<th class="text-center">Trainer ID</th>
		  		<th class="text-center">Trainer Name</th>
		  		<th class="text-center pb-3">Age</th>
		  		<th class="text-center">Skill</th>
		  		<th class="text-center"> Experience</th>
		  	
				</thead>
		  		<tbody>
		<%
		ResultSet rs=ps.executeQuery();
		String f_id=null,name,skill,exp;
		int age;

	while(rs.next()){
		f_id=rs.getString(1);
		name=rs.getString(2);
		age=rs.getInt(3);
		skill=rs.getString(4);
		exp=rs.getString(5);
		
		
		%>
		<tr style="border :3px solid">
			<td class="text-center"><%=f_id %></td>
			<td class="text-center"><%=name %></td>
			<td class="text-center" style="max-width:700px"><%=age %></td>
			<td class="text-center"><%=skill %></td>
			<td class="text-center"><%=exp %></td>

			
			
			</tr>
		
		<%
	}
			%>
			
			</tbody>
			
		</table>
			 <div class="card-footer text-muted">
			 <a class="btn btn-primary rounded col-12 text-light" href="FinalDelete.jsp?msg=<%=f_id%>">Delete</a>
	   
	   </form>
	  </div>
			</div>
	</div>
	<%
	}catch(Exception e){
		
	}

}else if(id!=null && id.equals("Deleted")){
	response.sendRedirect("AdminDashboard.jsp?msg=TrainerDeleted");
}else if(id!=null && id.equals("NotDeleted")){
	response.sendRedirect("AdminDashboard.jsp?msg=TrainerNotDeleted");
}
}
%>
</body>
</html>