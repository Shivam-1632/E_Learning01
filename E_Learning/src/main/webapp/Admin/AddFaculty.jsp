<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING's Admin</title>

</head>
<body>
<%@include file="AdminNav.jsp" %>
<div class="container shadow shadow-lg pt-5 col-lg-8">
<div class="card  shadow shadow-lg p-1 col-lg-12">
  <div class="card-header text-center fw-bold h3 text-info">
    Adding New Faculty
  </div>
  <div class="card-body">
    
    <form  action="../AddFaculty" class="form-control novalidate" enctype="multipart/form-data" id="signUpForm" method="post">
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
    <textarea class="form-control" rows="4" placeholder="Enter Skills" name="skill" required></textarea>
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
    String msg=request.getParameter("msg");
    		if(msg!=null){
    			if(msg.equals("true")){
    				%>
    				<p class="card-text text-success fs-4 pt-2 text-center">New trainer added successfully</p>
    				<%
    			}else{
    				%>
    				<p class="card-text text-danger fs-4 pt-2 text-center">Unable to add new faculty! please try again!!!!!!!</p>
    				<%
    			}
    		}
    %>
     <input type="submit" class="btn btn-primary col-12 mt-3" value="Add" required>
    </div>
    </div>
    </div>
    </form>
    </div>
    </div>
    </div>
</body>
</html>