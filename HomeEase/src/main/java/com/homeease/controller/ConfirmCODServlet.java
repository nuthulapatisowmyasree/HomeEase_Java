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

@WebServlet("/confirm-cod")
public class ConfirmCODServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        Booking booking =
                (Booking) session.getAttribute(
                        "pendingBooking"
                );

        if (booking == null) {

            response.sendRedirect("services");
            return;
        }

        try {

            booking.setPaymentStatus(
                    "PENDING"
            );

            booking.setStatus(
                    "PENDING"
            );

            BookingDAO bookingDAO =
                    new BookingDAO();

            boolean success =
                    bookingDAO.createBooking(
                            booking
                    );

            if (success) {

                session.removeAttribute(
                        "pendingBooking"
                );

                session.setAttribute(
                        "paymentSuccess",
                        true
                );

                session.setAttribute(
                        "paymentMethod",
                        "COD"
                );

                response.sendRedirect(
                        "payment-success.jsp"
                );

            } else {

                response.sendRedirect(
                        "booking.jsp?error=failed"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=database"
            );
        }
    }
}