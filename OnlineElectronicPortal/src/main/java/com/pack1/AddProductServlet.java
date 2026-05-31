package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/aps")
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("AdminLogin.html");
            return;
        }

        ProductBean pb = new ProductBean();

        pb.setPcode(req.getParameter("pcode"));
        pb.setPname(req.getParameter("pname"));
        pb.setPcompany(req.getParameter("pcompany"));
        pb.setPprice(req.getParameter("pprice"));
        pb.setPqty(req.getParameter("pqty"));

        int rowCount = new AddProductDAO().insertProduct(pb);

        if (rowCount > 0) {

            req.setAttribute("msg",
                    "Product Added Successfully!");

        } 
        else {

            req.setAttribute("msg",
                    "Failed To Add Product!");
        }

        req.getRequestDispatcher("AddProduct.jsp")
                .forward(req, resp);
    }
}