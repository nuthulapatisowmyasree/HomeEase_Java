package com.homeease.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.ServiceDAO;
import com.homeease.model.Service;
import com.homeease.model.User;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        // Check login
        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        // Get services from database
        ServiceDAO serviceDAO = new ServiceDAO();

        List<Service> services =
                serviceDAO.getAllActiveServices();

        // Send services to JSP
        request.setAttribute(
                "services",
                services
        );

        // Open dashboard
        request.getRequestDispatcher(
                "dashboard.jsp"
        ).forward(request, response);
    }
}