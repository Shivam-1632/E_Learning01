<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
       <%@page import="java.sql.Connection" %>
    <%@page import="java.sql.ResultSet" %>
<%@page import="java.sql.PreparedStatement" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>e Leaner's</title>
</head>
<body>
<%@include file="AdminNav.jsp" %>
<%
	String cid=request.getParameter("msg");
	System.out.println("AT edit : "+cid);
	String course=null,desc=null,project=null,dur=null;
	int fee=0;
	try{
		Connection conn=Database.Connect.getConnection();
		String sql="SELECT * FROM course WHERE c_id=?";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setString(1,cid);
		ResultSet rs=ps.executeQuery();
		
		while(rs.next()){
			
			course=rs.getString(2);
			System.out.println("course "+course);
			fee=rs.getInt(3);
			System.out.println("fee "+fee);
			desc=rs.getString(4);
			project=rs.getString(5);
			dur=rs.getString(6);
			
		}
		
		
	}catch(Exception e){
		
	}
	
	%>
	
	<div class="container shadow shadow-lg pt-2 col-lg-8">

<div class="card  shadow shadow-lg p-1 col-lg-12">
  <div class="card-header text-center fw-bold h3 text-info">
    Edit Course
  </div>
  <div class="card-body">
    
    <form  action="EditCourseAction.jsp?msg=<%=cid %>" class="form-control novalidate" id="signUpForm" method="post">
    
     <div class="row py-1 mb-0">
	 <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="c_id">
    Course Id*
    </label>
    <input type="text" name="c_id" id="c_id" class="form-control" placeholder="Enter course id " required>
    </div>
    </div>
    
     <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="course">
    Course Name*
    </label>
    <input type="text" name="course" id="course" class="form-control" placeholder="Enter Course Name" required>
    </div>
    </div>
    
    </div>
    
     
    <div class="row">
    <div class="col-lg-3">
    <div class="form-group">
    <label class="form-label" for="duration">
    Duration*
   
    </label>
    <br>
    <input type="text" name="duration" id="duration" placeholder="Duration" class="mt-1 mb-0 form-check-option" required>
    </div>
    </div>
    
    
     <div class="col-lg-3">
    <div class="form-group">
    <label class="form-label" for="fee">
    Fee*
   
    </label>
    <br>
    <input type="number" name="fee" id="fee" placeholder="Enter Fee" class="mt-1 mb-0 form-check-option" required>
    </div>
    </div>
    
    
    <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for=project>
    Project*
   
    </label>
    <br>
    <input type="radio" name="project" id="MinorProject" value="Minor Project" class="mt-1 mr-1 mb-0 form-check-option" required>
    
     <label class="form-label mr-3" for="MinorProject">
     Minor Project
    </label>
    <input type="radio" name="project" id="MajorProject" value="Major Project" class="mr-1 pr-2 form-check-option" >
     <label class="form-label mr-3" for="MajorProject">
     Major Project
    </label>
    <input type="radio" name="project" id="NoProject" value="No Project" class="form-check-option">
     <label class="form-label" for="NoProject">
     No Project
    </label>
    
    </div>
    </div>
  </div>
  <div class="row" >
    <div class="col-lg-12 ">
    <div class="form-group">
    <label class="form-label" for="desc">
    Description*
    </label>
    <textarea class="form-control" rows="4" placeholder="Description" name="description" id="description" required></textarea>
    </div>
    </div>
    </div>
  <%
  String msg=request.getParameter("msg");
  if(msg!=null){
	  %>
	  <div class="row text-center justify-content-center">
	    <div class="col-lg-12">
	    <%
	    if(msg.equals("error")){
  		
  %>
   
     <p class="card-text text-danger">Unable to edit course please try later!!!</p>
     <%
  	}else if(msg.equals("DatabaseError")){
    	 %>
    	 <p class="card-text text-danger">Database is not responding please try later!!!</p>
    	  </div>
     </div>
    	 <%
     }   
     }
     
     %>  
  
    <hr>

  <div class="card-footer text-muted">
     <input type="submit" class="btn btn-primary rounded col-12" value="Edit">
  </div>
    
    
    </form>
    </div>
</div>
</div>
<script>

	document.getElementById("c_id").value="<%=cid%>";

	document.getElementById("course").value="<%=course%>";

	document.getElementById("duration").value="<%=dur%>";

	document.getElementById("fee").value="<%=fee%>";

	document.getElementById("description").value="<%=desc%>";

</script>
<%System.out.println("CID: : "+cid); %>
</body>
</html>