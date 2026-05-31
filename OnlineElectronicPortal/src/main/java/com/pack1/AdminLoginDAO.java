package com.pack1;

import java.sql.*;

public class AdminLoginDAO {

    public AdminBean checkAdminLogin(String uname, String upwd) {

        AdminBean abean = null;

        try {
            Connection con = DBConnect.connect();

            PreparedStatement pstmt =
                con.prepareStatement("select * from admin where uname=? and pword=?");

            pstmt.setString(1, uname);
            pstmt.setString(2, upwd);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                abean = new AdminBean();

                abean.setAname(rs.getString(1));
                abean.setApwd(rs.getString(2));
                abean.setAfname(rs.getString(3));
                abean.setAlname(rs.getString(4));
                abean.setAddr(rs.getString(5));
                abean.setAmail(rs.getString(6));
                abean.setAphn(rs.getString(7));
            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return abean;
    }
}