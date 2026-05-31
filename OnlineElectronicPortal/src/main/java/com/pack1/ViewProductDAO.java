package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewProductDAO {

    public ArrayList<ProductBean> retrieveProducts() {

        ArrayList<ProductBean> list =
                new ArrayList<ProductBean>();

        try {

            Connection con = DBConnect.connect();

            PreparedStatement pstmt =
                    con.prepareStatement(
                            "select * from product order by pcode");

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                ProductBean pb = new ProductBean();

                pb.setPcode(rs.getString(1));
                pb.setPname(rs.getString(2));
                pb.setPcompany(rs.getString(3));
                pb.setPprice(rs.getString(4));
                pb.setPqty(rs.getString(5));

                list.add(pb);
            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}