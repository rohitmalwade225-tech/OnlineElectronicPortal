package com.pack1;

import java.sql.*;

public class DeleteProductDAO {

    public int deleteProduct(String pcode) {

        int rowCount = 0;

        try {
            Connection con = DBConnect.connect();

            PreparedStatement pstmt =
                con.prepareStatement("delete from product where pcode=?");

            pstmt.setString(1, pcode);

            rowCount = pstmt.executeUpdate();

            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowCount;
    }
}