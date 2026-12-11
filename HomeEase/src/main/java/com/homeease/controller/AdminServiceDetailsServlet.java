package com.homeease.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.util.DBConnection;

@WebServlet("/admin-service-details")
public class AdminServiceDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ==========================================
        // CHECK ADMIN LOGIN
        // ==========================================

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInAdmin") == null) {

            response.sendRedirect("admin-login.jsp");
            return;
        }

        // ==========================================
        // GET SERVICE ID
        // ==========================================

        String id = request.getParameter("id");

        if (id == null || id.trim().isEmpty()) {

            response.sendRedirect("admin-services");
            return;
        }

        int serviceId;

        try {

            serviceId = Integer.parseInt(id);

        } catch (NumberFormatException e) {

            response.sendRedirect("admin-services");
            return;
        }

        // ==========================================
        // SERVICE DATA
        // ==========================================

        String serviceName = null;
        String description = null;
        double price = 0;

        String sql =
                "SELECT service_id, service_name, " +
                "description, price " +
                "FROM services " +
                "WHERE service_id = ?";

        try {

            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setInt(1, serviceId);

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                serviceName =
                        rs.getString("service_name");

                description =
                        rs.getString("description");

                price =
                        rs.getDouble("price");

            } else {

                rs.close();
                ps.close();
                connection.close();

                response.sendRedirect("admin-services");
                return;
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "serviceError",
                    "Unable to load service details."
            );
        }

        // ==========================================
        // SEND DATA TO JSP
        // ==========================================

        request.setAttribute(
                "serviceId",
                serviceId
        );

        request.setAttribute(
                "serviceName",
                serviceName
        );

        request.setAttribute(
                "description",
                description
        );

        request.setAttribute(
                "price",
                price
        );

        // ==========================================
        // OPEN DETAILS PAGE
        // ==========================================

        request.getRequestDispatcher(
                "admin-service-details.jsp"
        ).forward(request, response);
    }
}