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
	<div class="container-xxl py-5">
		<div class="container">
		
			<div class="text-center wow fadeInUp" data-wow-delay="0.1s">
				<h6 class="section-title bg-white text-center text-primary px-3">Courses</h6>
				<h1 class="mb-5">Popular Courses</h1>
			</div>
			<div class="row h-25 g-4 justify-content-center">

				<%
				try {
					Connection conn = Database.Connect.getConnection();
					String sql = "SELECT * FROM course";
					PreparedStatement ps = conn.prepareStatement(sql);
					ResultSet rs = ps.executeQuery();
					while (rs.next()) {
				%>
				<div class="col-lg-4 h-25 w-25 col-md-6 wow fadeInUp" data-wow-delay="0.1s">
					<div class="course-item bg-light h-20">
						<div class="position-relative  p-2 overflow-hidden">
				<a href="getCourse.jsp?msg=<%=rs.getString(1) %>">
						
							<img style="height:20%" class="img-fluid w-20 h-50" alt="imgNotFound" width="400" src="<%=request.getContextPath()+"/"+rs.getString(7)%>">

						</div>
						<div class="text-center p-4 pb-0">
							<h3 class="mb-0"><%=rs.getString(2)%></h3>
							<div class="mb-3">
								<small class="fa fa-star text-primary"></small> <small
									class="fa fa-star text-primary"></small> <small
									class="fa fa-star text-primary"></small> <small
									class="fa fa-star text-primary"></small> <small
									class="fa fa-star text-primary"></small> <small>(123)</small>
							</div>
							<h5 class="mb-4">
								Fee:
								<%=rs.getInt(3)%></h5>
						</div>
						<div class="d-flex border-top">
							<small class="flex-fill text-center text-bold border-end py-2"><i
								class="fa fa-user-tie text-primary me-2"></i>Project: <%=rs.getString(5)%></small>
							<small class="flex-fill text-center text-bold border-end py-2"><i
								class="fa fa-user-tie text-primary me-2">Duration: <%=rs.getString(6)%></i></small>
								

						</div>
						</a>
						
					</div>
				</div>
				
				<%
				}
				} catch (Exception e) {
				e.printStackTrace();
				}
				%>

			</div>
		</div>
	</div>
</body>
</html>