package com.bookstore.connection;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBContext {
    // Thông tin kết nối SQL Server Local
    // BẠN VUI LÒNG ĐỔI LẠI PASSWORD Ở DÒNG DƯỚI CHO TRÙNG VỚI PASSWORD TÀI KHOẢN SA CỦA BẠN TRÊN SSMS
    private final String serverName = "localhost";
    private final String dbName = "BookstoreDB";
    private final String portNumber = "1433";
    private final String userID = "sa";
    private final String password = "123";

    public Connection getConnection() throws Exception {
        // Chuỗi kết nối hỗ trợ driver mssql-jdbc mới nhất
        String url = "jdbc:sqlserver://" + serverName + ":" + portNumber 
            + ";databaseName=" + dbName 
            + ";encrypt=true;trustServerCertificate=true;";
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, userID, password);
    }
}
