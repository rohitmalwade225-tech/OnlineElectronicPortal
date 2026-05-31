package com.pack1;

import java.sql.*;

public class UpdateProductDAO {

    public int updateProduct(ProductBean pb) {

        int rowCount = 0;

        try {
            Connection con = DBConnect.connect();

            PreparedStatement pstmt =
                con.prepareStatement(
                    "update product set pprice=?, pqty=? where pcode=?");

            pstmt.setString(1, pb.getPprice());
            pstmt.setString(2, pb.getPqty());
            pstmt.setString(3, pb.getPcode());

            rowCount = pstmt.executeUpdate();

            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowCount;
    }
}