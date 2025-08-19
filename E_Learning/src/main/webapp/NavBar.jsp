<%@page import="Database.Connect"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING</title>
 <meta charset="utf-8">
    <title></title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Libraries Stylesheet -->
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="css/style.css" rel="stylesheet">
</head>
<body>
 <div class="sticky-top p-0">
 
 <nav class="navbar navbar-expand-lg bg-white navbar-light shadow sticky-top p-0">
        <a href="index.html" class="navbar-brand d-flex align-items-center px-4 px-lg-5">
            <h2 class="m-0 text-primary"><i class="fa fa-book me-3"></i>eLEARNING</h2>
        </a>
        <button type="button" class="navbar-toggler me-4" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarCollapse">
            <div class="navbar-nav ms-auto p-4 p-lg-0">
                <a href="Home.jsp" class="nav-item nav-link active">Home</a>
                <a href="#about" class="nav-item nav-link">About</a>
                <div class="nav-item dropdown">
                    <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">All Courses</a>
                    <div class="dropdown-menu fade-down m-0">
                    <%
                    
                    try{
                    	Connection con=Connect.getConnection();
                    	ResultSet rs=con.prepareStatement("SELECT c_id,c_name from course").executeQuery();
                    	while(rs.next()){
                    		%>
                    		 <a href="getCourse.jsp?msg=<%=rs.getString(1) %>" class="dropdown-item"><%=rs.getString(2) %></a>
                    		 <%
                    	}
                    }catch(Exception e){
                    	e.printStackTrace();
                    }
                    %>
                    </div>
                </div>
                <a href="#footer" class="nav-item nav-link">Contact</a>
            </div>
             <a href="signUp.jsp" class="btn btn-primary pt-4 m-2 px-lg-3 d-none d-lg-block">Join Now<i class="fa fa-arrow-right ms-3"></i></a>
            <a href="Login.jsp" class="btn btn-primary pt-4 m-2 px-lg-3 d-none d-lg-block">Login<i class="fa fa-arrow-right ms-3"></i></a>
        </div>
    </nav>
 </div>

 <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>

    <script src="js/main.js"></script>
    
    
</body>
</html>