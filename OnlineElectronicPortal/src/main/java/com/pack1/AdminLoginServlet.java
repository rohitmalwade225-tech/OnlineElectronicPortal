package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/alog")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        AdminBean abean = new AdminLoginDAO()
                .checkAdminLogin(
                        req.getParameter("a_name"),
                        req.getParameter("a_pwd"));

        if (abean == null) {

            req.setAttribute("msg",
                    "Invalid Login Credentials");

            req.getRequestDispatcher("AdminLogin.html")
                    .forward(req, resp);

        } 
        else {

            HttpSession session = req.getSession();

            session.setAttribute("abean", abean);

            // IMPORTANT
            resp.sendRedirect("AdminHome.jsp");
        }
    }
}