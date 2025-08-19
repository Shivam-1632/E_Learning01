<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING</title>
</head>
<body>
<%@include file="AdminNav.jsp" %>
<div class="container shadow shadow-lg pt-2 col-lg-8">

<div class="card  shadow shadow-lg p-1 col-lg-12">
  <div class="card-header text-center fw-bold h3 text-info">
    Add New Course
  </div>
  <div class="card-body">
    
    <form  action="../AddCourseAction" class="form-control novalidate"  enctype="multipart/form-data" id="signUpForm" method="post">
    
     <div class="row py-1 mb-0">
	 <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="c_id">
    Course Id*
    </label>
    <input type="text" name="c_id" id="c_id" class="form-control" placeholder="Enter course id " required>
    </div>
    </div>
    
     <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="course">
    Course Name*
    </label>
    <input type="text" name="course" id="course" class="form-control" placeholder="Enter Course Name" required>
    </div>
    </div>
    
    <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="img">
    Course Image*
    </label>
    <input type="file" name="img" id="img" class="form-control" placeholder="Upload Course Image" required>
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
    <textarea class="form-control" id="desc" rows="4" placeholder="Description" name="desc" required></textarea>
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
  	if(msg.equals("Added")){
  		%>
  		<p class="card-text text-success">New Course added to Database Successfully!!</p>
  		<%
  		
  	}else if(msg.equals("NotAdded")){
  		
  %>
   
     <p class="card-text text-danger">Unable to Add course please try later!!!</p>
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
     <input type="submit" class="btn btn-primary rounded col-12" value="Add">
  </div>
    
    
    </form>
    </div>
</div>
</div>


</body>
</html>