

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddCourseAction")
@MultipartConfig(
		fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
	    maxFileSize = 1024 * 1024 * 10,       // 10MB
	    maxRequestSize = 1024 * 1024 * 50   )  // 50MB
public class AddCourseAction extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 public static final String UPLOAD_DIR = "img";
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session=request.getSession(false);
		String username=(String) session.getAttribute("admin");
		System.out.println("Admin "+username);
		String c_id=request.getParameter("c_id");
		String course=request.getParameter("course");
		int fee=Integer.parseInt(request.getParameter("fee"));
		String desc=request.getParameter("desc");
		String project=request.getParameter("project");
		String duration=request.getParameter("duration");
		
		 Part part = request.getPart("img");
			/* System.out.println("Part : "+part); */
	     String originalFileName = extractFileName(part);
			/* System.out.println("OriginalFileName "+originalFileName); */
	     String contentType = part.getContentType();
			/* System.out.println("Content type : "+contentType); */
 // Allow only image files
	        if (!contentType.startsWith("image/")) {
	            response.getWriter().println("Error: Only image files are allowed.");
	            return;
	        }
	        
	        
	        // Generate unique file name
	        String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
	        System.out.println("Extension : "+fileExtension);
	        String newFileName = System.currentTimeMillis() + fileExtension;
	        System.out.println("new file name "+newFileName);

	        // Build upload path
	        String applicationPath = getServletContext().getRealPath("");
	        System.out.println("Application path "+applicationPath);
	        
	        String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
	        System.out.println("Upload path "+uploadPath);

	        File uploadDir = new File(uploadPath);
	        System.out.println("Upload dir "+uploadDir);
	        if (!uploadDir.exists()) {
	            uploadDir.mkdirs();
	        }

	        String fullSavePath = uploadPath + File.separator + newFileName;
	        System.out.println("FileSavePath "+fullSavePath);
	        part.write(fullSavePath);  // Save file to disk

	        String dbFilePath = UPLOAD_DIR + File.separator + newFileName;
	        System.out.println("DB file Path "+dbFilePath);
	        
	        try{
	    		Connection conn=Database.Connect.getConnection();
	    		String sql="INSERT INTO course VALUES(?,?,?,?,?,?,?,?)";
	    		PreparedStatement pst=conn.prepareStatement(sql);
	    		pst.setString(1,c_id);
	    		pst.setString(2,course);
	    		pst.setInt(3,fee);
	    		pst.setString(4,desc);
	    		pst.setString(5,project);
	    		pst.setString(6,duration);
	    		pst.setString(7, dbFilePath);
	            pst.setString(8, fullSavePath);
	    		int i=0;
	    		i=pst.executeUpdate();
	    		if(i>0){
	    			response.sendRedirect("Admin/AddCourse.jsp?msg=Added");
	    		}else{
	    			response.sendRedirect("AddCourse.jsp?msg=NotAdded");
	    		}
	    	}catch(Exception e){
	    		response.sendRedirect("AddCourse.jsp?msg=DatabaseError");
	    		e.printStackTrace();
	    		
	    	}
	    }
	 private String extractFileName(Part part) {
	        String contentDisp = part.getHeader("content-disposition");
	        for (String token : contentDisp.split(";")) {
	            if (token.trim().startsWith("filename")) {
	                return token.substring(token.indexOf("=") + 2, token.length() - 1);
	            }
	        }
	        return "";
	    }

}
