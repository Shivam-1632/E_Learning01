<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>eLEARNING</title>
</head>
<body>
<%@include file="NavBar.jsp" %>

<%
try{
	String msg=request.getParameter("msg");
	if(msg!=null){
	Connection conn=Database.Connect.getConnection();
	String sql="SELECT * FROM course WHERE c_id=?";
	PreparedStatement ps=conn.prepareStatement(sql);
/* 	if(msg.equals("C  "))
		ps.setString(1,"C++");
	else
		ps.setString(1,msg);
	
	 */
	ps.setString(1,msg);
	ResultSet rs=ps.executeQuery();
	String c_id,c_name,desc,project,duration;
	int fee;
%>
	 <div class=" pt-5 text-center wow fadeInUp" data-wow-delay="0.1s">
               <h6 class="section-title bg-white text-center text-primary px-3">Course Details</h6>
                </div>
	<%
	while(rs.next()){
		c_id=rs.getString(1);
		c_name=rs.getString(2);
		fee=rs.getInt(3);
		desc=rs.getString(4);
		project=rs.getString(5);
		duration=rs.getString(6);
		System.out.println("getCourse fired");
		
		%>
	<div class="container card mt-5">
  		<div class="mt-3 mb-2 h3 text-center text-success">
  		</div>
  		<div class="card-body">	
     	 <table class="table table-bordered border-5">
  		<thead class="table-info">
  		<th class="text-center" >Course ID
  		</th>
  		<th class="text-center">Course Name</th>
  		<th class="text-center pb-3">Description</th>
  		<th class="text-center">Project</th>
  		<th class="text-center"> Duration</th>
  		<th class="text-center"> Fee</th>
		</thead>
  		<tbody>
  		<td class="text-center"><%=c_id %></td>
  		<td class="text-center"><%=c_name %></td>
  		<td class="text-center" style="max-width:700px"><%=desc %></td>
  		<td class="text-center"><%=project %></td>
  		<td class="text-center"><%=duration %></td>
  		<td class="text-center"><%=fee %></td>
 		</tbody>
		</table>
		<button class="btn btn-success col-lg-12">Purchase</button>
  		</div>
	</div>
		<%
	}
	}
}catch(Exception e){
	e.printStackTrace();
}

%>
<%@include file="About.jsp" %>
<%@include file="Footer.jsp" %>
</body>
</html>