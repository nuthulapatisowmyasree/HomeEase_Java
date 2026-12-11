<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.homeease.model.Booking" %>

<%
    // =====================================================
    // CHECK LOGIN
    // =====================================================

    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
        );
        return;
    }

    // =====================================================
    // GET BOOKINGS FROM MyBookingsServlet
    // =====================================================

    List<Booking> bookings =
        (List<Booking>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Bookings | HomeEase</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">

</head>

<body>

<!-- =====================================================
     NAVBAR
     ===================================================== -->

<nav class="navbar">

    <a href="<%= request.getContextPath() %>/dashboard"
       class="logo">
        Home<span>Ease</span>
    </a>

    <ul class="nav-links">

        <li>
            <a href="<%= request.getContextPath() %>/dashboard">
                Dashboard
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/services">
                Services
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/my-bookings"
               class="active">
                My Bookings
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/logout">
                Logout
            </a>
        </li>

    </ul>

</nav>


<!-- =====================================================
     MAIN PAGE
     ===================================================== -->

<section class="bookings-page">

    <!-- PAGE HEADER -->

    <div class="bookings-header">

        <div>

            <span class="section-label">
                YOUR BOOKINGS
            </span>

            <h1>
                My Bookings
            </h1>

            <p>
                Track and manage all your HomeEase
                service bookings in one place.
            </p>

        </div>

        <a href="<%= request.getContextPath() %>/services"
           class="btn btn-primary">

            Book a Service

        </a>

    </div>


    <!-- =================================================
         BOOKINGS LIST
         ================================================= -->

    <%

        if (bookings == null || bookings.isEmpty()) {

    %>

        <!-- EMPTY STATE -->

        <div class="empty-bookings">

            <div class="empty-icon">
                📅
            </div>

            <h2>
                No bookings yet
            </h2>

            <p>
                You haven't booked any home service yet.
                Find a service that suits your needs.
            </p>

            <a href="<%= request.getContextPath() %>/services"
               class="btn btn-primary">

                Explore Services

            </a>

        </div>


    <%

        } else {

            for (Booking booking : bookings) {

                String status = booking.getStatus();

                if (status == null ||
                    status.trim().isEmpty()) {

                    status = "PENDING";
                }

                String statusClass = "status-pending";

                if ("CONFIRMED".equalsIgnoreCase(status)) {

                    statusClass = "status-confirmed";

                } else if ("COMPLETED".equalsIgnoreCase(status)) {

                    statusClass = "status-completed";

                } else if ("CANCELLED".equalsIgnoreCase(status)) {

                    statusClass = "status-cancelled";
                }


                String paymentMethod =
                    booking.getPaymentMethod();

                if (paymentMethod == null ||
                    paymentMethod.trim().isEmpty()) {

                    paymentMethod = "COD";
                }


                String paymentStatus =
                    booking.getPaymentStatus();

                if (paymentStatus == null ||
                    paymentStatus.trim().isEmpty()) {

                    paymentStatus = "PENDING";
                }


                String paymentStatusClass =
                    "payment-pending";

                if ("PAID".equalsIgnoreCase(paymentStatus)) {

                    paymentStatusClass = "payment-paid";

                } else if ("FAILED".equalsIgnoreCase(paymentStatus)) {

                    paymentStatusClass = "payment-failed";
                }

    %>


        <!-- =================================================
             BOOKING CARD
             ================================================= -->

        <div class="booking-card">


            <!-- TOP -->

            <div class="booking-card-top">

                <div>

                    <span class="booking-number">

                        Booking #<%= booking.getBookingId() %>

                    </span>

                    <h2>

                        <%= booking.getServiceName() %>

                    </h2>

                </div>


                <!-- BOOKING STATUS -->

                <span class="booking-status <%= statusClass %>">

                    <%= status %>

                </span>

            </div>


            <!-- =================================================
                 BOOKING DETAILS
                 ================================================= -->

            <div class="booking-details">


                <!-- DATE -->

                <div class="booking-detail">

                    <span>📅</span>

                    <div>

                        <small>
                            DATE
                        </small>

                        <strong>
                            <%= booking.getBookingDate() %>
                        </strong>

                    </div>

                </div>


                <!-- TIME -->

                <div class="booking-detail">

                    <span>🕐</span>

                    <div>

                        <small>
                            TIME
                        </small>

                        <strong>
                            <%= booking.getBookingTime() %>
                        </strong>

                    </div>

                </div>


                <!-- PRICE -->

                <div class="booking-detail">

                    <span>💰</span>

                    <div>

                        <small>
                            SERVICE PRICE
                        </small>

                        <strong>

                            ₹<%= String.format(
                                "%.0f",
                                booking.getPrice()
                            ) %>

                        </strong>

                    </div>

                </div>


                <!-- LOCATION -->

                <div class="booking-detail">

                    <span>📍</span>

                    <div>

                        <small>
                            LOCATION
                        </small>

                        <strong>
                            <%= booking.getCity() %>
                        </strong>

                    </div>

                </div>

            </div>


            <!-- =================================================
                 ADDRESS
                 ================================================= -->

            <div class="booking-address">

                <small>
                    SERVICE ADDRESS
                </small>

                <p>

                    <%= booking.getAddress() %>,
                    <%= booking.getCity() %> -
                    <%= booking.getPincode() %>

                </p>

            </div>


            <!-- =================================================
                 PAYMENT DETAILS
                 ================================================= -->

            <div class="booking-payment">


                <!-- PAYMENT METHOD -->

                <div class="payment-detail-item">

                    <span class="payment-detail-icon">
                        💳
                    </span>

                    <div>

                        <small>
                            PAYMENT METHOD
                        </small>

                        <strong>

                            <%
                                if ("UPI".equalsIgnoreCase(
                                        paymentMethod)) {
                            %>

                                📱 UPI

                            <%
                                } else if ("COD".equalsIgnoreCase(
                                        paymentMethod)) {
                            %>

                                💵 Cash on Delivery

                            <%
                                } else {
                            %>

                                💳 <%= paymentMethod %>

                            <%
                                }
                            %>

                        </strong>

                    </div>

                </div>


                <!-- PAYMENT STATUS -->

                <div class="payment-detail-item">

                    <span class="payment-detail-icon">
                        💰
                    </span>

                    <div>

                        <small>
                            PAYMENT STATUS
                        </small>

                        <strong class="<%= paymentStatusClass %>">

                            <%= paymentStatus %>

                        </strong>

                    </div>

                </div>

            </div>


            <!-- =================================================
                 PROBLEM DESCRIPTION
                 ================================================= -->

            <%

                if (booking.getProblemDescription() != null &&
                    !booking.getProblemDescription()
                           .trim()
                           .isEmpty()) {

            %>

                <div class="booking-problem">

                    <small>
                        PROBLEM DESCRIPTION
                    </small>

                    <p>
                        <%= booking.getProblemDescription() %>
                    </p>

                </div>

            <%

                }

            %>


            <!-- =================================================
                 ACTIONS
                 ================================================= -->

            <div class="booking-actions">

                <a href="<%= request.getContextPath() %>/services"
                   class="secondary-btn">

                    Book Another Service

                </a>


                <!-- CANCEL ONLY FOR PENDING -->

                <%

                    if ("PENDING".equalsIgnoreCase(status)) {

                %>

                    <form
                        action="<%= request.getContextPath() %>/cancel-booking"
                        method="post"
                        onsubmit="return confirm('Are you sure you want to cancel this booking?');">

                        <input
                            type="hidden"
                            name="bookingId"
                            value="<%= booking.getBookingId() %>">

                        <button
                            type="submit"
                            class="cancel-btn">

                            Cancel Booking

                        </button>

                    </form>

                <%

                    }

                %>

            </div>


        </div>


    <%

            }
        }

    %>

</section>

</body>

</html>