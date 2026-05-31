package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/clog")
public class CustomerLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        CustomerBean cbean =
                new CustomerLoginDAO()
                .checkCustomerLogin(
                        req.getParameter("c_name"),
                        req.getParameter("c_pwd"));

        if(cbean == null) {

            req.setAttribute("msg",
                    "Invalid Customer Login");

            req.getRequestDispatcher("CustomerLogin.html")
                    .forward(req, resp);
        }
        else {

            HttpSession session = req.getSession();

            session.setAttribute("cbean", cbean);

            resp.sendRedirect("CustomerHome.jsp");
        }
    }
}