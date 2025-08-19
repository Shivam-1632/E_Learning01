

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

/**
 * Servlet implementation class EditFacultyAction
 */
@WebServlet("/EditFacultyAction")
@MultipartConfig(
		fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
	    maxFileSize = 1024 * 1024 * 10,       // 10MB
	    maxRequestSize = 1024 * 1024 * 50   ) 
public class EditFacultyAction extends HttpServlet {
	private static final long serialVersionUID = 1L;
	  public static final String UPLOAD_DIR = "img";
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		/*
		 * HttpSession session=request.getSession(false); String
		 * username=(String)session.getAttribute("admin"); if(username==null)
		 */
		/* response.sendRedirect("../Login.jsp?msg=LoggegOut"); */
		String id=request.getParameter("id");
		String f_id=request.getParameter("f_id");
		String name=request.getParameter("name");
		int age=Integer.parseInt(request.getParameter("age"));
		String skill=request.getParameter("skill");
		String experience=request.getParameter("exp");
		System.out.println(f_id+"  "+name+" "+age+" "+skill+" "+experience);
		
		 Part part = request.getPart("img");
		 System.out.println("Part : "+part);
	     String originalFileName = extractFileName(part);
	     System.out.println("OriginalFileName "+originalFileName);
	     String contentType = part.getContentType();
	     System.out.println("Content type : "+contentType);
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
	        
	        try {
	           Connection con=Database.Connect.getConnection();
	            PreparedStatement pst = con.prepareStatement(
	                "UPDATE trainer SET f_id=?,name=?,age=?,skill=?,experience=?,filename=?,path=? WHERE f_id=?"
	            ); 
	            pst.setString(1, f_id);
	            pst.setString(2, name);
	            pst.setInt(3, age);
	            pst.setString(4, skill);
	            pst.setString(5, experience);
	            pst.setString(6, dbFilePath);
	            pst.setString(7, fullSavePath);
	            pst.setString(8, id);
	            int i=pst.executeUpdate();
	            System.out.println(i);
	            if(i>0) {
	            	response.sendRedirect("Admin/AdminDashboard.jsp?msg=trueEdit");
	            }else {
	            	response.sendRedirect("Admin/AdminDashboard.jsp?msg=falseEdit");
	            }
	            con.close();
	        } catch (Exception e) {
	            response.getWriter().println("Error: " + e.getMessage());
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

