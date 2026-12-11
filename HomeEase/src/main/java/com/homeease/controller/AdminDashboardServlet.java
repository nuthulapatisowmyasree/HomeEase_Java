package com.homeease.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.AdminDashboardDAO;
import com.homeease.dao.AdminDashboardDAO.AdminBooking;
import com.homeease.model.Admin;

@WebServlet("/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ==========================================
        // CHECK ADMIN LOGIN
        // ==========================================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInAdmin") == null) {

            response.sendRedirect(
                    "admin-login.jsp"
            );

            return;
        }


        // ==========================================
        // GET ADMIN
        // ==========================================

        Admin admin =
                (Admin) session.getAttribute(
                        "loggedInAdmin"
                );


        // ==========================================
        // DATABASE
        // ==========================================

        AdminDashboardDAO dao =
                new AdminDashboardDAO();


        int totalUsers =
                dao.getTotalUsers();

        int totalServices =
                dao.getTotalServices();

        int totalBookings =
                dao.getTotalBookings();

        int pendingBookings =
                dao.getPendingBookings();


        List<AdminBooking> recentBookings =
                dao.getRecentBookings();


        // ==========================================
        // SEND DATA TO JSP
        // ==========================================

        request.setAttribute(
                "admin",
                admin
        );

        request.setAttribute(
                "totalUsers",
                totalUsers
        );

        request.setAttribute(
                "totalServices",
                totalServices
        );

        request.setAttribute(
                "totalBookings",
                totalBookings
        );

        request.setAttribute(
                "pendingBookings",
                pendingBookings
        );

        request.setAttribute(
                "recentBookings",
                recentBookings
        );


        // ==========================================
        // OPEN DASHBOARD
        // ==========================================

        request.getRequestDispatcher(
                "admin-dashboard.jsp"
        ).forward(request, response);
    }
}