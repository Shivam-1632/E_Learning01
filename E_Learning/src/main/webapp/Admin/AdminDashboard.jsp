<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.ResultSet" %>
<%@page import="java.sql.PreparedStatement" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>
   <%@include file="AdminNav.jsp" %>

<%
	String msg=request.getParameter("msg");
if(msg!=null && msg.equals("success")){
	
	%>
	<div class="container">
<p class="text-center text-success pt-5 h4">Data edited successfully!!!!!!!!!!</p>
</div>
	<%
}else if(msg!=null && msg.equals("NotDeleted")){
	
	%>
	<div class="container">
<p class="text-center text-danger pt-5 h4">Unable to delete Please try later!!! </p>
</div>
	<%
}else if(msg!=null && msg.equals("Deleted")){
	%>
	<div class="container">
<p class="text-center text-success pt-5 h4">Course deleted Successfully!!!</p>
</div>
	
	<%
}else if(msg!=null && msg.equals("trueEdit")){
	%>
	<div class="container">
<p class="text-center text-success pt-5 h4">Trainer's Detail updated Successfully!!!</p>
</div>
	
	<%
}else if(msg!=null && msg.equals("falseEdit")){
	%>
	<div class="container">
<p class="text-center text-danger pt-5 h4">Unable to Update Trainer's Detail !!!</p>
</div>
	
	<%
}else if(msg!=null && msg.equals("TrainerDeleted")){
	%>
	<div class="container">
<p class="text-center text-success pt-5 h4">Trainer Deleted successfully !!!</p>
</div>
	
	<%
}else if(msg!=null && msg.equals("TrainerNotDeleted")){
	%>
	<div class="container">
<p class="text-center text-danger pt-5 h4">Unable to delete Trainer !!!</p>
</div>
	
	<%
}

	try{
		Connection conn=Database.Connect.getConnection();
		String sql="SELECT count(*) FROM course";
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
	<p class="text-center text-info h4 mt-5">All Availabe Courses</p>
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
	  		sql="SELECT * FROM course";
			res=conn.prepareStatement(sql).executeQuery();
		while(res.next()){
			%>
			<tr style="border :3px solid">
	  		<td class="text-center"><%=res.getString(1) %></td><!-- //c_id -->
	  		<td class="text-center"><%=res.getString(2) %></td><!-- c_name -->
	  		<td class="text-center" style="max-width:700px"><%=res.getString(4)%></td><!-- desc -->
	  		<td class="text-center"><%=res.getString(5) %></td><!-- project -->
	  		<td class="text-center"><%= res.getString(6)%></td><!-- duration -->
	  		<td class="text-center"><%=res.getInt(3) %></td><!-- fee -->
	  		<td class="text-center">
	  		<a class="mr-1 py-2" href="Edit.jsp?msg=<%=res.getString(1)%>">Edit</a>&nbsp&nbsp<a class="py-2 my-2" href="DeleteCourse.jsp?msg=<%=res.getString(1)%>">Delete</a>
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
		
		sql="SELECT count(*) FROM trainer";
		res=null;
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
		<br>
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
			res=conn.prepareStatement(sql).executeQuery();
		while(res.next()){
			%>
			<tr style="border :3px solid">
	  		<td class="text-center"><%=res.getString(1) %></td><!-- //f_id -->
	  		<td class="text-center"><%=res.getString(2) %></td><!-- f_name -->
	  		<td class="text-center" style="max-width:700px"><%=res.getString(3)%></td><!-- age -->
	  		<td class="text-center"><%=res.getString(4) %></td><!-- skill -->
	  		<td class="text-center"><%= res.getString(5)%></td><!-- experience -->
	  		<td class="text-center"> 
	  		<a class="mr-1 py-2" href="EditTrainer.jsp?f_id=<%=res.getString(1)%>">Edit</a>&nbsp&nbsp<a class="py-2 my-2" href="DeleteTrainer.jsp?msg=<%=res.getString(1)%>">Delete</a> 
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
			
		}
	}catch(Exception e){
		
	}
%>


<%@include file="../Footer.jsp" %>
</body>
</html>