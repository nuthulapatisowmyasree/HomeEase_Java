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

@WebServlet("/edit-service")
public class EditServiceServlet extends HttpServlet {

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
        // GET FORM DATA
        // ==========================================

        String idText =
                request.getParameter("serviceId");

        String serviceName =
                request.getParameter("serviceName");

        String description =
                request.getParameter("description");

        String priceText =
                request.getParameter("price");


        // ==========================================
        // VALIDATION
        // ==========================================

        if (idText == null ||
            serviceName == null ||
            serviceName.trim().isEmpty() ||
            priceText == null ||
            priceText.trim().isEmpty()) {

            response.sendRedirect(
                    "admin-services?error=invalid"
            );

            return;
        }


        int serviceId;
        double price;

        try {

            serviceId =
                    Integer.parseInt(idText);

            price =
                    Double.parseDouble(priceText);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    "admin-services?error=invalid"
            );

            return;
        }


        // ==========================================
        // UPDATE DATABASE
        // ==========================================

        String sql =
                "UPDATE services " +
                "SET service_name = ?, " +
                "description = ?, " +
                "price = ? " +
                "WHERE service_id = ?";


        try {

            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setString(
                    1,
                    serviceName.trim()
            );

            ps.setString(
                    2,
                    description == null
                            ? ""
                            : description.trim()
            );

            ps.setDouble(
                    3,
                    price
            );

            ps.setInt(
                    4,
                    serviceId
            );

            int updated =
                    ps.executeUpdate();

            ps.close();
            connection.close();


            if (updated > 0) {

                response.sendRedirect(
                        "admin-services?success=updated"
                );

            } else {

                response.sendRedirect(
                        "admin-services?error=notfound"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "admin-services?error=database"
            );
        }
    }
}