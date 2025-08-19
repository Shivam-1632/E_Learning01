<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING</title>
</head>
<body>

<%@include file="NavBar.jsp" %>

<div class="container shadow shadow-lg pt-2 col-lg-8">

<div class="card  shadow shadow-lg p-1 col-lg-12">
  <div class="card-header text-center fw-bold h3 text-info">
    Signing Up
  </div>
  <div class="card-body">
    
    <form  action="SignUpAction.jsp" class="form-control novalidate" id="signUpForm" method="post">
    
     <div class="row py-1 mb-0">
    <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="fname">
    Full Name
    </label>
    <input type="text" name="fname" id="fname" class="form-control" placeholder="Enter First Name" required>
    </div>
    </div>
    
       <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="emial">
    Email
    </label>
    <input type="text" name="email" id="email" class="form-control" placeholder="Enter Your Email" required>
    </div>
    </div>
    
    </div>
    
     <div class="row">
    <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="phone">
    Phone
    </label>
    <input type="number" name="phone" id="phone" class="form-control" placeholder="Enter phone number" required>
    </div>
    </div>
    
    <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="gender">
    Gender
   
    </label>
    <br>
    <input type="radio" name="gender" id="male" value="Male" class="mt-3 mb-0 form-check-option" required>
    
     <label class="form-label" for="male">
     Male
    </label>
    <input type="radio" name="gender" id="female" value="Female" class="form-check-option">
     <label class="form-label" for="female">
     Female
    </label>
    <input type="radio" name="gender" id="other" value="Other" class="form-check-option">
     <label class="form-label" for="other">
     Other
    </label>
    
    </div>
    </div>
    
    
     <div class="row">
    <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="city">
    City
    </label>
    <input type="text" name="city" id="city" class="form-control" placeholder="Enter your city" required >
    </div>
    </div>
    
       <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="state">
    State
    </label>
    <input type="text" name="state" id="state" class="form-control" placeholder="Enter your state" required>
    </div>
    </div>
    
     <div class="col-lg-4">
    <div class="form-group">
    <label class="form-label" for="country">
    Country
    </label>
    <input type="text" name="country" id="country" class="form-control" placeholder="Enter your country" required >
    </div>
    </div>
    </div>
    </div>
    <div class="row">
    <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for="password">
    Create password
    </label>
    <input type="password" name="password" id="password" class="form-control" placeholder="Create new password" required>
    </div>
    </div>
    
       <div class="col-lg-6">
    <div class="form-group">
    <label class="form-label" for=cPassword>
    Confirm Password
    </label>
    <input type="password" name="cPassword" id="cPassword" class="form-control" placeholder="Confirm password" required>
    <div class="invalid-feedback">
    password doesn't match
    </div>
    
    </div>
    </div>
    
    <hr>
    <div class="row text-center justify-content-center">
     <div class="col-lg-4">
   	<p class="card-text">Already have account? <a href="Login.jsp">Login</a></p>
   	<%   	
   		String msg=request.getParameter("msg");
    		System.out.println(msg);
    		if(msg!=null){
    		if(msg.equals("invalid")){
    			%>
    			<p class="card-text text-danger">Email is already exists Please Login</p>
    			<%
    			 }
    		}
   	%>
  </div>
  </div>
  </div>
  <div class="card-footer text-muted">
     <input type="submit" class="btn btn-primary rounded col-12" value="Sign Up">
  </div>
    
    
    </form>
    </div>
</div>
</div>
<script>


document.getElementById('signUpForm').addEventListener('submit', function(event) {
	  const password = document.getElementById('password');
	  const confirmPassword = document.getElementById('cPassword');

	  if (password.value !== confirmPassword.value) {
	    confirmPassword.classList.add('is-invalid');
	    event.preventDefault();
	    event.stopPropagation();
	  } else {
		//  event.preventDefault();
		  //  event.stopPropagation();
		 
	    confirmPassword.classList.remove('is-invalid');
	    confirmPassword.classList.add('is-valid');
	  }
	});
</script>
</body>
</html>