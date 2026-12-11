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

        HttpSession session = request.getSession(false);

        // ==============================
        // CHECK LOGIN
        // ==============================

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        User user =
                (User) session.getAttribute("loggedInUser");

        // ==============================
        // GET FORM DATA
        // ==============================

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

        // ==============================
        // VALIDATION
        // ==============================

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

            // ==============================
            // CREATE BOOKING OBJECT
            // ==============================

            Booking booking = new Booking();

            booking.setUserId(
                    user.getUserId()
            );

            booking.setServiceId(
                    Integer.parseInt(
                            serviceId.trim()
                    )
            );

            booking.setBookingDate(
                    Date.valueOf(
                            bookingDate.trim()
                    )
            );

            String timeValue =
                    bookingTime.trim();

            if (timeValue.length() == 5) {
                timeValue = timeValue + ":00";
            }

            booking.setBookingTime(
                    Time.valueOf(timeValue)
            );

            booking.setAddress(
                    address.trim()
            );

            booking.setCity(
                    city.trim()
            );

            booking.setPincode(
                    pincode.trim()
            );

            if (problemDescription == null) {
                booking.setProblemDescription("");
            } else {
                booking.setProblemDescription(
                        problemDescription.trim()
                );
            }

            paymentMethod =
                    paymentMethod.trim()
                            .toUpperCase();

            booking.setPaymentMethod(
                    paymentMethod
            );

            // ==============================
            // PAYMENT METHOD
            // ==============================

            if ("COD".equals(paymentMethod)) {

                /*
                 * COD:
                 * No online payment required.
                 * Save booking directly.
                 */

                booking.setPaymentStatus("PENDING");
                booking.setStatus("PENDING");

                session.setAttribute(
                        "pendingBooking",
                        booking
                );

                response.sendRedirect(
                        "confirm-cod"
                );

                return;
            }

            // ==============================
            // UPI
            // ==============================

            if ("UPI".equals(paymentMethod)) {

                /*
                 * IMPORTANT:
                 * Do NOT save to database yet.
                 *
                 * Keep booking in session.
                 * After transaction ID is entered,
                 * ConfirmUPIPaymentServlet will save it.
                 */

                booking.setPaymentStatus("PENDING");
                booking.setStatus("PENDING");

                session.setAttribute(
                        "pendingBooking",
                        booking
                );

                response.sendRedirect(
                        "upi-payment.jsp"
                );

                return;
            }

            // ==============================
            // INVALID PAYMENT METHOD
            // ==============================

            response.sendRedirect(
                    "booking.jsp?error=invalid_payment"
            );

        } catch (NumberFormatException e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=invalid_service"
            );

        } catch (IllegalArgumentException e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=invalid_date_time"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "booking.jsp?error=database"
            );
        }
    }
}