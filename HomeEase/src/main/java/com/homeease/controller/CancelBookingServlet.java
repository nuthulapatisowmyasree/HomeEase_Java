package com.homeease.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.BookingDAO;
import com.homeease.model.User;

@WebServlet("/cancel-booking")
public class CancelBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =====================================================
        // CHECK LOGIN
        // =====================================================

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        // =====================================================
        // GET LOGGED-IN USER
        // =====================================================

        User user =
                (User) session.getAttribute("loggedInUser");

        // =====================================================
        // GET BOOKING ID
        // =====================================================

        String bookingIdParameter =
                request.getParameter("bookingId");

        if (bookingIdParameter == null ||
            bookingIdParameter.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/my-bookings"
            );

            return;
        }

        try {

            int bookingId =
                    Integer.parseInt(
                            bookingIdParameter.trim()
                    );

            // =================================================
            // CANCEL BOOKING
            // =================================================

            BookingDAO bookingDAO =
                    new BookingDAO();

            boolean cancelled =
                    bookingDAO.cancelBooking(
                            bookingId,
                            user.getUserId()
                    );

            // =================================================
            // RESULT
            // =================================================

            if (cancelled) {

                System.out.println(
                        "========================================"
                );

                System.out.println(
                        "BOOKING CANCELLED SUCCESSFULLY"
                );

                System.out.println(
                        "BOOKING ID = " + bookingId
                );

                System.out.println(
                        "USER ID = " + user.getUserId()
                );

                System.out.println(
                        "========================================"
                );

            } else {

                System.out.println(
                        "========================================"
                );

                System.out.println(
                        "BOOKING CANCELLATION FAILED"
                );

                System.out.println(
                        "BOOKING ID = " + bookingId
                );

                System.out.println(
                        "USER ID = " + user.getUserId()
                );

                System.out.println(
                        "Booking may already be cancelled, "
                        + "completed, or not belong to this user."
                );

                System.out.println(
                        "========================================"
                );
            }

            // =================================================
            // RETURN TO MY BOOKINGS
            // =================================================

            response.sendRedirect(
                    request.getContextPath() + "/my-bookings"
            );

        } catch (NumberFormatException e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath() + "/my-bookings"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath() + "/my-bookings"
            );
        }
    }
}