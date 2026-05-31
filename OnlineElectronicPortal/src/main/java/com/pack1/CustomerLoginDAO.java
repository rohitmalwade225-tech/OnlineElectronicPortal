package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDAO {

    public CustomerBean checkCustomerLogin(String uname, String upwd) {

        CustomerBean cbean = null;

        try {

            Connection con = DBConnect.connect();

            PreparedStatement pstmt =
                    con.prepareStatement(
                    "select * from customer where uname=? and pword=?");

            pstmt.setString(1, uname);
            pstmt.setString(2, upwd);

            ResultSet rs = pstmt.executeQuery();

            if(rs.next()) {

                cbean = new CustomerBean();

                cbean.setCname(rs.getString(1));
                cbean.setCpwd(rs.getString(2));
                cbean.setCfname(rs.getString(3));
                cbean.setClname(rs.getString(4));
                cbean.setCaddr(rs.getString(5));
                cbean.setCmail(rs.getString(6));
                cbean.setCphn(rs.getString(7));
            }

            rs.close();
            pstmt.close();
            con.close();

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return cbean;
    }
}