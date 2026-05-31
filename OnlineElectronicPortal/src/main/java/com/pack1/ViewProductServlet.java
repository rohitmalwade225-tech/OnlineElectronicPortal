package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/view1")
public class ViewProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if(session == null){

            resp.sendRedirect("index.html");
            return;
        }

        // CHECK ADMIN OR CUSTOMER LOGIN

        Object admin =
                session.getAttribute("abean");

        Object customer =
                session.getAttribute("cbean");

        if(admin == null && customer == null){

            resp.sendRedirect("index.html");
            return;
        }

        ArrayList<ProductBean> list =
                new ViewProductDAO()
                .retrieveProducts();

        session.setAttribute("productList", list);

        req.getRequestDispatcher("ViewProduct.jsp")
                .forward(req, resp);
    }
}