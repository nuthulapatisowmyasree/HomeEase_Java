package com.homeease.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.homeease.dao.UserDAO;
import com.homeease.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        User user = new User(
                fullName,
                email,
                phone,
                password,
                "USER"
        );

        UserDAO userDAO = new UserDAO();

        boolean registered = userDAO.registerUser(user);

        if (registered) {

            response.sendRedirect("login.jsp?success=registered");

        } else {

            response.sendRedirect("register.jsp?error=failed");
        }
    }
}