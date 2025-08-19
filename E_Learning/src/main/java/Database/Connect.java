package Database;
import java.sql.Connection;
import java.sql.DriverManager;
public class Connect {
	
	private static final String URL="jdbc:mysql://localhost:3306/";
	private static final String DbName="e_learner";
	private static final String DriverName="com.mysql.cj.jdbc.Driver";
	private static final String user="root";
	private static final String Password="password";
	private static Connection conn=null;
	public static Connection  getConnection() {
			try {
				Class.forName(DriverName);
				conn=DriverManager.getConnection(URL+DbName,user,Password);
				if(conn!=null) {
					System.out.println("Connected to database successfully");
				}
				
			}catch(Exception e) {
				e.printStackTrace();
				return null;
			}
			
			return conn;
	}

}
