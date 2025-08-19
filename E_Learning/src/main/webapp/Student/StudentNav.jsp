<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING</title>
<link href="../css/test.css" rel="stylesheet">
  <link href="../css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<%
String username=(String)session.getAttribute("user");
if(username==null){
	response.sendRedirect("../Login.jsp?msg=LoggedOut");
	System.out.println("In student user="+username);
}%>

<nav class="navbar text-light navbar-expand-lg navbar-light bg-primary sticky-top p-3">
  <div class="container-fluid shiv text-light px-5">
    <p class="navbar-brand shiv text-light h2">Welcome</p>
    <p class="navbar-brand shiv  text-light h1"><%=username %></p>
  <!--   <button class="navbar-toggler text-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon text-light"></span>
    </button> -->
    <div class="collapse navbar-collapse shiv" id="navbarSupportedContent">
      <ul class="shiv navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item ">
          <a class="nav-link px-5 active text-light" aria-current="page" href="../Home.jsp">Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link px-5 text-light" href="#">Your Batch</a>
        </li>
           <li class="nav-item">
          <a class="nav-link px-5 text-light" href="#../footer">Contact</a>
        </li>
           <li class="nav-item">
          <a class="nav-link px-5 text-light" href="#aboutSt">About</a>
        </li>
      </ul>
     
        <a class="text-light  btn btn-outline-success border border-3 border-danger bg-secondary" href="../LoggedOut.jsp">Log out</a>

    </div>
  </div>
</nav>
<div class="container-xxl row g-5">
<div class="col-12 text-center">
             <h6 class="text-center text-info h1 mt-5 col-12 text-primary pe-0">Welcome <%=username %> <span class="h4 text-primary mt-3 pt-3">, Here all thing that helps to grow your future <p>#You're at right place</p></span></h6>
            </div>
            </div>
</body>
</html>