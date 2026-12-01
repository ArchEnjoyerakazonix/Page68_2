package My_Package;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionDB {
    public  static Connection connect() throws ClassNotFoundException {
        Connection connection = null;
        Class.forName("com.mysql.jdbc.Driver");//only for web
        try{
            connection = DriverManager.getConnection("jdbc:mysql://localhost:3305/company", "root", "admin");

        }
        catch (SQLException e){
            System.out.println(e.getMessage());
        }
        return connection;
    }
}
