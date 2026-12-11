package com.homeease.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.BookingDAO;
import com.homeease.model.Booking;

@WebServlet("/confirm-upi-payment")
public class ConfirmUPIPaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ==========================================
        // CHECK LOGIN
        // ==========================================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        // ==========================================
        // GET PENDING BOOKING
        // ==========================================

        Booking booking =
                (Booking) session.getAttribute(
                        "pendingBooking"
                );

        if (booking == null) {

            response.sendRedirect(
                    "services"
            );

            return;
        }

        // ==========================================
        // GET TRANSACTION ID
        // ==========================================

        String transactionId =
                request.getParameter(
                        "transactionId"
                );

        // ==========================================
        // CHECK TRANSACTION ID
        // ==========================================

        if (transactionId == null ||
            transactionId.trim().isEmpty()) {

            response.sendRedirect(
                    "upi-payment.jsp?error=transaction"
            );

            return;
        }

        transactionId =
                transactionId.trim();

        // ==========================================
        // BASIC TRANSACTION ID VALIDATION
        // ==========================================

        if (transactionId.length() < 6 ||
            transactionId.length() > 50) {

            response.sendRedirect(
                    "upi-payment.jsp?error=invalid_transaction"
            );

            return;
        }

        // ==========================================
        // SAVE TRANSACTION ID INTO BOOKING
        // ==========================================

        booking.setTransactionId(
                transactionId
        );

        try {

            // ==========================================
            // PAYMENT COMPLETED
            // ==========================================

            booking.setPaymentStatus(
                    "PAID"
            );

            // ==========================================
            // BOOKING CONFIRMED
            // ==========================================

            booking.setStatus(
                    "CONFIRMED"
            );

            // ==========================================
            // SAVE BOOKING TO DATABASE
            // ==========================================

            BookingDAO bookingDAO =
                    new BookingDAO();

            boolean success =
                    bookingDAO.createBooking(
                            booking
                    );

            // ==========================================
            // SUCCESS
            // ==========================================

            if (success) {

                System.out.println(
                        "================================="
                );

                System.out.println(
                        "UPI PAYMENT SUCCESS"
                );

                System.out.println(
                        "USER ID = "
                        + booking.getUserId()
                );

                System.out.println(
                        "SERVICE ID = "
                        + booking.getServiceId()
                );

                System.out.println(
                        "TRANSACTION ID = "
                        + transactionId
                );

                System.out.println(
                        "PAYMENT METHOD = "
                        + booking.getPaymentMethod()
                );

                System.out.println(
                        "PAYMENT STATUS = "
                        + booking.getPaymentStatus()
                );

                System.out.println(
                        "BOOKING STATUS = "
                        + booking.getStatus()
                );

                System.out.println(
                        "================================="
                );

                // ======================================
                // REMOVE TEMPORARY BOOKING
                // ======================================

                session.removeAttribute(
                        "pendingBooking"
                );

                // ======================================
                // STORE SUCCESS INFORMATION
                // ======================================

                session.setAttribute(
                        "paymentSuccess",
                        true
                );

                session.setAttribute(
                        "paymentMethod",
                        "UPI"
                );

                session.setAttribute(
                        "transactionId",
                        transactionId
                );

                // ======================================
                // GO TO SUCCESS PAGE
                // ======================================

                response.sendRedirect(
                        "payment-success.jsp"
                );

            } else {

                // ======================================
                // DATABASE INSERT FAILED
                // ======================================

                System.out.println(
                        "UPI PAYMENT SAVE FAILED"
                );

                response.sendRedirect(
                        "upi-payment.jsp?error=failed"
                );
            }

        } catch (Exception e) {

            // ==========================================
            // DATABASE / SERVER ERROR
            // ==========================================

            e.printStackTrace();

            response.sendRedirect(
                    "upi-payment.jsp?error=database"
            );
        }
    }
}