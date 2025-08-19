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
<form class="form-control" method="post" action="LoginAction.jsp">
<div class="container  offset-lg-3 py-4 ">
<div class="card shadow shadow-lg p-3 col-lg-6  ">
  <div class="card-header text-center fw-bold h3 text-info">
    Enter Login Details
  </div>
  <div class="card-body">
    <div class="row">
    <div class="col-lg-12">
    <div class="form-group">
    <label class="form-label" for="email">
    Enter Email
    </label>
    <input type="email" name="email" id="email" class="form-control" placeholder="Enter Email" required>
    </div>
    </div>
    </div>
     <div class="row">
    <div class="col-lg-12">
    <div class="form-group">
    <label class="form-label" for="password">
    Enter Password
    </label>
    <input type="password" name="password" id="password" class="form-control" placeholder="Enter password" required>
    
    </div>
    </div>
    </div>
     <div class="row text-center justify-content-center">
     <div class="col-lg-12">
     <p class="card-text">Didn't have account? <a href="signUp.jsp">Create</a></p>
     <%
     String msg=request.getParameter("msg");
    		System.out.println(msg);
    		if(msg!=null){
    			if(msg.equals("invalidEmail")){
    				%>
    				<p class="card-text text-danger">No account found for this Email Please SignUp first</p>
    				<%
    				
    			}else if(msg.equals("connectionFailed")){
    				%>
    				<p class="card-text text-danger">Unable to connect with database please try later!!!</p>
    				<%
    			}else if(msg.equals("invalidPassword")){
    				%>
    				<p class="card-text text-danger">Incorrect password!!!</p>
    				<%
    			}else if(msg.equals("LoggedOut")){
    				%>
    				<p class="card-text text-danger">You're Logged Out Please Login agin</p>
    				<%
    			}
    		}
     %>
    
     </div>
    
     </div>
    </div>
      <div class="row">
  </div>
  <div class="card-footer text-muted">
   <button type="submit" class="btn btn-primary rounded col-12">Login</button>
  </div>
</div>
</div>

</form>
</body>
</html>