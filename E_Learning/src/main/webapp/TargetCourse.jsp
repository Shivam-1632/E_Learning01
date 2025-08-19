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
<%@include file="NavBar.jsp" %>
<%
String target=request.getParameter("msg");
Connection conn=Database.Connect.getConnection();
if(conn!=null){
	String sql="SELECT * FROM course where description like ?";
	PreparedStatement ps=conn.prepareStatement(sql);
	ps.setString(1,"%"+target+"%");
	ResultSet rs=ps.executeQuery();
	System.out.println(rs.toString());
	
		if(rs.next()){
		%>
		<div class="container">
		<p class="text-center text-info h4 mt-4">All Availabe Courses Related to <%=target %></p>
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
		  		<th>Action</th>
				</thead>
		  		<tbody>
		  		<%
				String c_id,c_name,desc,project,duration;
				int fee;
			
			do{
				c_id=rs.getString(1);
				c_name=rs.getString(2);
				fee=rs.getInt(3);
				desc=rs.getString(4);
				project=rs.getString(5);
				duration=rs.getString(6);
				
				%>
				<tr style="border :3px solid" class="mb-2">
		  		<td class="text-center"><%=c_id %></td>
		  		<td class="text-center"><%=c_name %></td>
		  		<td class="text-center" style="max-width:700px"><%=desc %></td>
		  		<td class="text-center"><%=project %></td>
		  		<td class="text-center"><%=duration %></td>
		  		<td class="text-center"><%=fee %></td>
		  		<td class="text-center">
		  		<a class="mr-1 btn btn-success text-center mt-4" href="#">Buy</a>
		  		</td>
		  		
		  		</tr>
		 	
				<%
			}while(rs.next());
			}else{
				%>
				<div class="container">
		<p class="text-center text-info h4 pt-5 mt-4">Currently no course Available for <%=target %></p>
		</div>
		<%
			}
}
		  		%>	
		  		</tbody>
				</table>
		  		</div>
			</div>
<%@include file="About.jsp" %>
<%@include file="Footer.jsp" %>
</body>
</html>