package com.homeease.controller;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.dao.BookingDAO;
import com.homeease.model.Booking;
import com.homeease.model.User;

@WebServlet("/book")
public class BookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ==========================================
        // CHECK LOGIN
        // ==========================================

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        // ==========================================
        // GET LOGGED-IN USER
        // ==========================================

        User user =
                (User) session.getAttribute("loggedInUser");

        // ==========================================
        // GET FORM DATA
        // ==========================================

        String serviceId =
                request.getParameter("serviceId");

        String bookingDate =
                request.getParameter("bookingDate");

        String bookingTime =
                request.getParameter("bookingTime");

        String address =
                request.getParameter("address");

        String city =
                request.getParameter("city");

        String pincode =
                request.getParameter("pincode");

        String problemDescription =
                request.getParameter("problemDescription");

        String paymentMethod =
                request.getParameter("paymentMethod");

        // ==========================================
        // VALIDATION
        // ==========================================

        if (serviceId == null ||
            serviceId.trim().isEmpty() ||

            bookingDate == null ||
            bookingDate.trim().isEmpty() ||

            bookingTime == null ||
            bookingTime.trim().isEmpty() ||

            address == null ||
            address.trim().isEmpty() ||

            city == null ||
            city.trim().isEmpty() ||

            pincode == null ||
            pincode.trim().isEmpty() ||

            paymentMethod == null ||
            paymentMethod.trim().isEmpty()) {

            response.sendRedirect(
                    "booking.jsp?error=empty"
            );

            return;
        }

        try {

            // ==========================================
            // CREATE BOOKING OBJECT
            // ==========================================

            Booking booking = new Booking();

            // ==========================================
            // USER
            // ==========================================

            booking.setUserId(
                    user.getUserId()
            );

            // ==========================================
            // SERVICE
            // ==========================================

            booking.setServiceId(
                    Integer.parseInt(
                            serviceId.trim()
                    )
            );

            // ==========================================
            // DATE
            // ==========================================

            booking.setBookingDate(
                    Date.valueOf(
                            bookingDate.trim()
                    )
            );

            // ==========================================
            // TIME
            // ==========================================

            String timeValue =
                    bookingTime.trim();

            if (timeValue.length() == 5) {
                timeValue = timeValue + ":00";
            }

            booking.setBookingTime(
                    Time.valueOf(timeValue)
            );

            // ==========================================
            // ADDRESS
            // ==========================================

            booking.setAddress(
                    address.trim()
            );

            // ==========================================
            // CITY
            // ==========================================

            booking.setCity(
                    city.trim()
            );

            // ==========================================
            // PINCODE
            // ==========================================

            booking.setPincode(
                    pincode.trim()
            );

            // ==========================================
            // PROBLEM DESCRIPTION
            // ==========================================

            if (problemDescription == null) {

                booking.setProblemDescription("");

            } else {

                booking.setProblemDescription(
                        problemDescription.trim()
                );
            }

            // ==========================================
            // PAYMENT METHOD
            // ==========================================

            paymentMethod =
                    paymentMethod.trim().toUpperCase();

            booking.setPaymentMethod(
                    paymentMethod
            );

            // ==========================================
            // UPI PAYMENT FLOW
            // ==========================================

            if ("UPI".equals(paymentMethod)) {

                // Payment is not completed yet.
                booking.setPaymentStatus(
                        "PENDING"
                );

                // Booking is also waiting for payment.
                booking.setStatus(
                        "PENDING"
                );

                // No transaction ID yet.
                booking.setTransactionId(
                        null
                );

                // ======================================
                // STORE BOOKING TEMPORARILY IN SESSION
                // ======================================

                session.setAttribute(
                        "pendingBooking",
                        booking
                );

                // ======================================
                // GO TO UPI PAYMENT PAGE
                // ======================================

                response.sendRedirect(
                        "upi-payment.jsp"
                );

                return;
            }

            // ==========================================
            // COD PAYMENT FLOW
            // ==========================================

            if ("COD".equals(paymentMethod)) {

                // No online payment required.
                booking.setPaymentStatus(
                        "PENDING"
                );

                // Booking is confirmed.
                booking.setStatus(
                        "CONFIRMED"
                );

                // COD has no transaction ID.
                booking.setTransactionId(
                        null
                );

                // ======================================
                // SAVE COD BOOKING
                // ======================================

                BookingDAO bookingDAO =
                        new BookingDAO();

                boolean success =
                        bookingDAO.createBooking(
                                booking
                        );

                if (success) {

                    // ==================================
                    // SUCCESS INFORMATION
                    // ==================================

                    session.setAttribute(
                            "paymentSuccess",
                            true
                    );

                    session.setAttribute(
                            "paymentMethod",
                            "COD"
                    );

                    session.setAttribute(
                            "transactionId",
                            "Not applicable"
                    );

                    // ==================================
                    // GO TO SUCCESS PAGE
                    // ==================================

                    response.sendRedirect(
                            "payment-success.jsp"
                    );

                } else {

                    response.sendRedirect(
                            "booking.jsp?error=failed"
                    );
                }

                return;
            }

            // ==========================================
            // INVALID PAYMENT METHOD
            // ==========================================

            response.sendRedirect(
                    "booking.jsp?error=invalid_payment"
            );

        }

        // ==========================================
        // INVALID SERVICE ID
        // ==========================================

        catch (NumberFormatException e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=invalid_service"
            );
        }

        // ==========================================
        // INVALID DATE / TIME
        // ==========================================

        catch (IllegalArgumentException e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=invalid_date_time"
            );
        }

        // ==========================================
        // OTHER ERROR
        // ==========================================

        catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=database"
            );
        }
    }
}