package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
//import java.util.ArrayList;
//import java.util.Iterator;
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;

@WebServlet("/update")
public class UpdateServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("AdminLogin.html");
            return;
        }

        String pprice = req.getParameter("pprice");
        String pqty = req.getParameter("pqty");
        String pcode = req.getParameter("pcode");

        ArrayList<ProductBean> al =
                (ArrayList<ProductBean>) session.getAttribute("productList");

        ProductBean pb = null;

        Iterator<ProductBean> i = al.iterator();
        while (i.hasNext()) {
            ProductBean temp = i.next();
            if (pcode.equals(temp.getPcode())) {
                pb = temp;
                break;
            }
        }

        pb.setPprice(pprice);
        pb.setPqty(pqty);

        int rowCount = new UpdateProductDAO().updateProduct(pb);

        if (rowCount > 0) {
            req.setAttribute("msg", "Product Updated Successfully!");
        } else {
            req.setAttribute("msg", "Product Update Failed!");
        }

        req.getRequestDispatcher("UpdateProduct.jsp")
                .forward(req, resp);
    }
}