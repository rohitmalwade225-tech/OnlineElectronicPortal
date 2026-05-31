package com.pack1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    public static Connection connect() {
        Connection con = null;

        try {
            Class.forName("oracle.jdbc.OracleDriver");

            con = DriverManager.getConnection(
                "jdbc:oracle:thin:@//localhost:1521/xepdb1",
                "C##ROHIT",
                "ROHIT"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}