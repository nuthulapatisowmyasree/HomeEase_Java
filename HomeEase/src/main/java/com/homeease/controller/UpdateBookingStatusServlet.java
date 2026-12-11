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

@WebServlet("/update-booking-status")
public class UpdateBookingStatusServlet extends HttpServlet {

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
        // GET FORM VALUES
        // ==========================================

        String bookingIdString =
                request.getParameter("bookingId");

        String status =
                request.getParameter("status");


        // ==========================================
        // VALIDATE INPUT
        // ==========================================

        if (bookingIdString == null ||
            status == null ||
            bookingIdString.trim().isEmpty() ||
            status.trim().isEmpty()) {

            response.sendRedirect("admin-dashboard");
            return;
        }


        try {

            int bookingId =
                    Integer.parseInt(bookingIdString);


            // ==========================================
            // UPDATE BOOKING STATUS
            // ==========================================

            String sql =
                    "UPDATE bookings " +
                    "SET status = ? " +
                    "WHERE booking_id = ?";


            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);


            ps.setString(1, status);
            ps.setInt(2, bookingId);


            int rowsUpdated =
                    ps.executeUpdate();


            ps.close();
            connection.close();


            // ==========================================
            // REDIRECT
            // ==========================================

            response.sendRedirect(
                    "admin-dashboard"
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "admin-dashboard"
            );
        }
    }
}