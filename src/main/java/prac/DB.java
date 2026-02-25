package prac;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB {
	public static Connection getConnection() throws Exception {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/prac5", "root", "");
		return con;
	}
}
