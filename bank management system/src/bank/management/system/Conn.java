package bank.management.system;

import java.sql.*;

public class Conn {

    Connection c;
    Statement s;
    public Conn(){
        try{
            c = DriverManager.getConnection(
        "jdbc:mysql:///atmmanagementsystem",
        System.getenv().getOrDefault("DB_USER", "root"),
        System.getenv("DB_PASSWORD"));
            s = c.createStatement();
        }
        catch(Exception e){
            System.out.println(e);
        }
    }

}
