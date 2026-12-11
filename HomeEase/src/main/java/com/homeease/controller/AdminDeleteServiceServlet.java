package com.homeease.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.util.DBConnection;

@WebServlet("/admin-delete-service")
public class AdminDeleteServiceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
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

            response.sendRedirect("admin-login.jsp");
            return;
        }

        // ==========================================
        // GET SERVICE ID
        // ==========================================

        String id =
                request.getParameter("serviceId");

        if (id == null || id.trim().isEmpty()) {

            response.sendRedirect("admin-services");
            return;
        }

        int serviceId;

        try {

            serviceId =
                    Integer.parseInt(id);

        } catch (NumberFormatException e) {

            response.sendRedirect("admin-services");
            return;
        }

        // ==========================================
        // DELETE SERVICE
        // ==========================================

        String sql =
                "DELETE FROM services " +
                "WHERE service_id = ?";

        try {

            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setInt(1, serviceId);

            int rowsDeleted =
                    ps.executeUpdate();

            ps.close();
            connection.close();

            if (rowsDeleted > 0) {

                response.sendRedirect(
                        "admin-services?deleted=success"
                );

            } else {

                response.sendRedirect(
                        "admin-services?deleted=failed"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "admin-services?deleted=error"
            );
        }
    }
}