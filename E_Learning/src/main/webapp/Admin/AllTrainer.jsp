<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING's Admin</title>
</head>
<body>

<%@include file="AdminNav.jsp" %>
<%
try{
		Connection conn=Database.Connect.getConnection();
		String sql="SELECT count(*) FROM trainer";
		ResultSet res=null;
		res=conn.prepareStatement(sql).executeQuery();
		res.next();
		if(res.getInt(1)==0){

			%>
		<div class="container">
		<p class="text-center text-info h4 mt-5">No course Available</p>
		</div>
			
			<%
			
			
		}else{
		%>
		<div class="container">
	<p class="text-center text-info h4 mt-5">All Availabe Trainers</p>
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
	  		<th>Action</th>
			</thead>
	  		<tbody>
	  		<%
	  		sql="SELECT f_id,name,age,skill,experience FROM trainer";
			ResultSet rs=conn.prepareStatement(sql).executeQuery();
		while(rs.next()){
			%>
			<tr style="border :3px solid">
	  		<td class="text-center"><%=rs.getString(1) %></td><!-- //f_id -->
	  		<td class="text-center"><%=rs.getString(2) %></td><!-- f_name -->
	  		<td class="text-center" style="max-width:700px"><%=rs.getString(3)%></td><!-- age -->
	  		<td class="text-center"><%=rs.getString(4) %></td><!-- skill -->
	  		<td class="text-center"><%= rs.getString(5)%></td><!-- experience -->
	  		<td class="text-center">
	  		<a class="mr-1 py-2" href="EditTrainer.jsp?f_id=<%=rs.getString(1)%>">Edit</a>&nbsp&nbsp<a class="py-2 my-2" href="DeleteTrainer.jsp?mf_id=<%=rs.getString(1)%>">Delete</a>
	  		</td>
	  		
	  		</tr>
	 	
			<%
		}
	  		%>	
	  		</tbody>
			</table>
	  		</div>
		</div>
		<%
		
			
		}
	}catch(Exception e){
		
	}
%>

</body>
</html>