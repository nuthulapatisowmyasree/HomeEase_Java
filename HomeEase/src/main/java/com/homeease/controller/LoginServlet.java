package com.homeease.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.UserDAO;
import com.homeease.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");


        // Remove unnecessary spaces
        if (email != null) {
            email = email.trim();
        }


        // Check empty fields
        if (email == null || email.isEmpty()
                || password == null || password.isEmpty()) {

            response.sendRedirect(
                    "login.jsp?error=empty"
            );

            return;
        }


        // Login through DAO
        UserDAO userDAO = new UserDAO();

        User user =
                userDAO.loginUser(email, password);


        // Login successful
        if (user != null) {

            HttpSession session =
                    request.getSession();

            session.setAttribute(
                    "loggedInUser",
                    user
            );

            session.setAttribute(
                    "userId",
                    user.getUserId()
            );

            session.setAttribute(
                    "userName",
                    user.getFullName()
            );

            session.setAttribute(
                    "userRole",
                    user.getRole()
            );


            // ADMIN
            if ("ADMIN".equalsIgnoreCase(
                    user.getRole())) {

                response.sendRedirect(
                        "admin/dashboard.jsp"
                );

            }

            // NORMAL USER
            else {

            	response.sendRedirect("dashboard");
            }

        }

        // Login failed
        
        
        
        else {

            response.sendRedirect(
                    "login.jsp?error=invalid"
            );
        }
    }
}