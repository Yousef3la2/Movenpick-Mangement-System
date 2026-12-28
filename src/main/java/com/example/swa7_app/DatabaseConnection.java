package com.example.swa7_app;

import java.sql.Connection;
import java.sql.DriverManager;


public class DatabaseConnection {
    public static Connection databaselink;
    public static Connection getConnection(){
        String url = System.getenv().getOrDefault("HMS_DB_URL", "jdbc:mysql://localhost:3306/hms_db");
        String databaseUser = System.getenv().getOrDefault("HMS_DB_USER", "root");
        String databasePassword = System.getenv().getOrDefault("HMS_DB_PASSWORD", "");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            databaselink = DriverManager.getConnection(url,databaseUser,databasePassword);
            System.out.println("CONNECT");
        } catch (Exception e){
            e.printStackTrace();
            e.getCause();
        }
        return databaselink;
    }
}
