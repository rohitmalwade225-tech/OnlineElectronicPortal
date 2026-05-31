package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
//import javax.servlet.*;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;

@WebServlet("/delete")
public class DeleteProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("AdminLogin.html");
            return;
        }

        int rowCount = new DeleteProductDAO()
                .deleteProduct(req.getParameter("pcode"));

        if (rowCount > 0) {
            req.setAttribute("msg", "Product Deleted!");
        } else {
            req.setAttribute("msg", "Deletion Failed!");
        }

        req.getRequestDispatcher("DeleteProduct.jsp").forward(req, resp);
    }
}