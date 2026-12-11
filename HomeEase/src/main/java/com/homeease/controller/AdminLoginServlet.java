package com.homeease.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.AdminDAO;
import com.homeease.model.Admin;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");


        AdminDAO adminDAO =
                new AdminDAO();

        Admin admin =
                adminDAO.login(
                        email,
                        password
                );


        if (admin != null) {

            HttpSession session =
                    request.getSession();

            session.setAttribute("loggedInAdmin", admin);

            response.sendRedirect(
                    "admin-dashboard"
            );

        } else {

            response.sendRedirect(
                    "admin-login.jsp?error=invalid"
            );
        }
    }
}