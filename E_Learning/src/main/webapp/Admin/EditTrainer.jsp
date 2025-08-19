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
<%String f_id=request.getParameter("f_id"); %>
<div class="container shadow shadow-lg pt-5 col-lg-8">
<div class="card  shadow shadow-lg p-1 col-lg-12">
  <div class="card-header text-center fw-bold h3 text-info">
    Edit Trainer's Details
  </div>
  <div class="card-body">
    
    <form  action="../EditFacultyAction?id=<%=f_id %>" class="form-control novalidate" enctype="multipart/form-data" id="signUpForm" method="post">
     <div class="row py-1 mb-0">
    <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="f_id">
    Faculty Id*
    </label>
    <input type="text" name="f_id" id="f_id" class="form-control" placeholder="Enter First Name" required>
    </div>
    </div>
    <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="name">
    Full Name*
    </label>
    <input type="text" name="name" id="name" class="form-control" placeholder="Enter First Name" required>
    </div>
    </div>
     <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="age">
   Age*
    </label>
    <input type="number" name="age" id="age" class="form-control" placeholder="Enter age " required>
    </div>
    </div>
    </div>
     <div class="row" >
    <div class="col-lg-12 ">
    <div class="form-group">
    <label class="form-label" for="skill">
    Skills*
    </label>
    <textarea class="form-control" rows="4" placeholder="Enter Skills" name="skill" id="skill" required></textarea>
    </div>
    </div>
    </div>
    
        
     <div class="row py-1 mb-0">
    <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="exp">
    Experience*
    </label>
    <input type="text" name="exp" id="exp" class="form-control" placeholder="Enter Experience" required>
    </div>
    </div>
     <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="img">
   Image*
    </label>
    <input type="file" name="img" id="img" class="form-control" placeholder="Upload Image of Faculty " required>
    </div>
    </div>
       <div class="row py-1 mb-0">
    <div class="col-lg-12">
    <%
    
    
    		if(f_id==null)
    			response.sendRedirect("AdminDashboard.jsp");
    else{
    		Connection con=Database.Connect.getConnection();
    		String sql="select * from trainer where f_id=?";
    		PreparedStatement ps=con.prepareStatement(sql);
    		ps.setString(1,f_id);
    		ResultSet res=ps.executeQuery();
    		res.next();
    		String fid=res.getString(1);
    		String fname=res.getString(2);
    		String age=res.getString(3);
    		String skill=res.getString(4);
    		String exp=res.getString(5);
    		String imgName=res.getString(6);
    		String img=res.getString(7);
    
    		
    		//if(msg!=null){
    			//if(msg.equals("true")){
    				%>
    				<!-- <p class="card-text text-success fs-4 pt-2 text-center">New trainer added successfully</p> -->
    				<%
    			//}else{
    				%>
    			<!-- 	<p class="card-text text-danger fs-4 pt-2 text-center">Unable to add new faculty! please try again!!!!!!!</p> -->
    				<%
    			//}
    		//}
    %>
     <input type="submit" class="btn btn-primary col-12 mt-3" value="Add" required>
    </div>
    </div>
    </div>
    </form>
    </div>
    </div>
    </div>
    <script>
    
    document.getElementById("f_id").value="<%=fid%>"
    document.getElementById("name").value="<%=fname%>"
    document.getElementById("age").value="<%=age%>"
    document.getElementById("skill").value="<%=skill%>"
    document.getElementById("exp").value="<%=exp%>"
    document.getElementById("img").value="<%=img%>"
    
    </script>
</body>
<%} %>
</html>