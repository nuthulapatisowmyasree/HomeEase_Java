package com.homeease.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.BookingDAO;
import com.homeease.model.Booking;
import com.homeease.model.User;

@WebServlet("/my-bookings")
public class MyBookingsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("========================================");
        System.out.println("MY BOOKINGS SERVLET STARTED");
        System.out.println("REQUEST URI = " + request.getRequestURI());

        // ==========================================
        // CHECK SESSION
        // ==========================================

        HttpSession session = request.getSession(false);

        if (session == null) {

            System.out.println("SESSION = NULL");

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        System.out.println("SESSION EXISTS");

        // ==========================================
        // GET LOGGED-IN USER
        // ==========================================

        Object loggedInUser =
                session.getAttribute("loggedInUser");

        if (loggedInUser == null) {

            System.out.println("loggedInUser = NULL");

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        System.out.println(
                "loggedInUser OBJECT = "
                + loggedInUser.getClass().getName()
        );

        // ==========================================
        // CHECK USER OBJECT
        // ==========================================

        if (!(loggedInUser instanceof User)) {

            System.out.println(
                    "ERROR: loggedInUser is NOT a User object"
            );

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        User user = (User) loggedInUser;

        // ==========================================
        // GET USER ID
        // ==========================================

        int userId = user.getUserId();

        System.out.println(
                "LOGGED USER ID = " + userId
        );

        // ==========================================
        // GET BOOKINGS
        // ==========================================

        BookingDAO bookingDAO =
                new BookingDAO();

        System.out.println(
                "Calling BookingDAO.getBookingsByUser("
                + userId
                + ")"
        );

        List<Booking> bookings =
                bookingDAO.getBookingsByUserId(userId);

        // ==========================================
        // PRINT BOOKINGS
        // ==========================================

        if (bookings == null) {

            System.out.println(
                    "BOOKINGS LIST = NULL"
            );

        } else {

            System.out.println(
                    "BOOKINGS FOUND = "
                    + bookings.size()
            );

            for (Booking booking : bookings) {

                System.out.println(
                        "----------------------------------------"
                );

                System.out.println(
                        "BOOKING ID = "
                        + booking.getBookingId()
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
                        "SERVICE NAME = "
                        + booking.getServiceName()
                );

                System.out.println(
                        "DATE = "
                        + booking.getBookingDate()
                );

                System.out.println(
                        "TIME = "
                        + booking.getBookingTime()
                );

                System.out.println(
                        "STATUS = "
                        + booking.getStatus()
                );

                System.out.println(
                        "PAYMENT METHOD = "
                        + booking.getPaymentMethod()
                );

                System.out.println(
                        "PAYMENT STATUS = "
                        + booking.getPaymentStatus()
                );
            }
        }

        // ==========================================
        // SEND BOOKINGS TO JSP
        // ==========================================

        request.setAttribute(
                "bookings",
                bookings
        );

        System.out.println(
                "Forwarding to my-bookings.jsp"
        );

        request.getRequestDispatcher(
                "/my-bookings.jsp"
        ).forward(request, response);

        System.out.println(
                "MY BOOKINGS SERVLET FINISHED"
        );

        System.out.println("========================================");
    }
}