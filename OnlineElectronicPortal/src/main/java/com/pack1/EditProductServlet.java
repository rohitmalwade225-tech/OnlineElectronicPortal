package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
//import java.util.ArrayList;
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;

@WebServlet("/edit")
public class EditProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("AdminLogin.html");
        } else {

            String pcode = req.getParameter("pcode");

            ArrayList<ProductBean> al =
                    (ArrayList<ProductBean>)
                            session.getAttribute("productList");

            ProductBean pb = null;

            for (ProductBean p : al) {
                if (p.getPcode().equals(pcode)) {
                    pb = p;
                    break;
                }
            }

            req.setAttribute("p_bean", pb);
            req.getRequestDispatcher("EditProduct.jsp")
                    .forward(req, resp);
        }
    }
}