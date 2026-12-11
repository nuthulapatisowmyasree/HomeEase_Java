<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.homeease.controller.AdminBookingsServlet.AdminBooking" %>
<%@ page import="com.homeease.model.User" %>

<%
    // =====================================================
    // ADMIN LOGIN CHECK
    // =====================================================

    User loggedUser =
            (User) session.getAttribute("loggedInUser");

    Object loggedAdmin =
            session.getAttribute("loggedInAdmin");

    boolean isAdmin = false;

    if (loggedAdmin != null) {
        isAdmin = true;
    }

    if (loggedUser != null &&
        "ADMIN".equalsIgnoreCase(loggedUser.getRole())) {

        isAdmin = true;
    }

    if (!isAdmin) {

        response.sendRedirect(
                request.getContextPath() + "/login.jsp"
        );

        return;
    }


    // =====================================================
    // GET BOOKINGS
    // =====================================================

    List<AdminBooking> bookings =
            (List<AdminBooking>)
            request.getAttribute("bookings");


    int totalBookings = 0;
    int pendingBookings = 0;
    int confirmedBookings = 0;
    int completedBookings = 0;
    int cancelledBookings = 0;

    if (bookings != null) {

        totalBookings = bookings.size();

        for (AdminBooking booking : bookings) {

            String status = booking.getStatus();

            if (status == null) {
                status = "PENDING";
            }

            if ("PENDING".equalsIgnoreCase(status)) {

                pendingBookings++;

            } else if ("CONFIRMED".equalsIgnoreCase(status)) {

                confirmedBookings++;

            } else if ("COMPLETED".equalsIgnoreCase(status)) {

                completedBookings++;

            } else if ("CANCELLED".equalsIgnoreCase(status)) {

                cancelledBookings++;
            }
        }
    }
%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Bookings | HomeEase Admin</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">


    <style>

        /* =====================================================
           ADMIN BOOKINGS PAGE
           ===================================================== */

        .admin-bookings-page {
            min-height: 100vh;
            background: #f5f7fb;
        }


        /* =====================================================
           TOP NAVBAR
           ===================================================== */

        .admin-navbar {
            height: 72px;
            background: #ffffff;
            border-bottom: 1px solid #e8ebf2;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 35px;

            position: sticky;
            top: 0;
            z-index: 1000;
        }


        .admin-brand {
            font-size: 25px;
            font-weight: 800;
            color: #172033;
        }

        .admin-brand span {
            color: #635bff;
        }

        .admin-brand small {
            margin-left: 10px;

            padding: 5px 9px;

            border-radius: 6px;

            background: #eeeefe;

            color: #635bff;

            font-size: 10px;

            font-weight: 800;

            letter-spacing: 1px;
        }


        .admin-nav-right {
            display: flex;
            align-items: center;
            gap: 12px;
        }


        .admin-nav-right a {
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
        }


        .admin-back {
            padding: 10px 16px;

            color: #4c556b;

            border: 1px solid #e1e5ee;

            border-radius: 8px;
        }


        .admin-back:hover {
            background: #f7f8fb;
        }


        .admin-logout {
            padding: 10px 17px;

            background: #172033;

            color: #ffffff;

            border-radius: 8px;
        }


        /* =====================================================
           LAYOUT
           ===================================================== */

        .admin-layout {
            display: flex;
            min-height: calc(100vh - 72px);
        }


        /* =====================================================
           SIDEBAR
           ===================================================== */

        .admin-sidebar {
            width: 245px;

            background: #111827;

            padding: 30px 18px;

            flex-shrink: 0;
        }


        .sidebar-title {
            color: #7f8ba3;

            font-size: 11px;

            font-weight: 800;

            letter-spacing: 1.5px;

            padding: 0 15px 18px;
        }


        .sidebar-link {
            display: flex;

            align-items: center;

            gap: 12px;

            padding: 13px 15px;

            margin-bottom: 7px;

            border-radius: 9px;

            text-decoration: none;

            color: #b8c0d0;

            font-size: 14px;

            font-weight: 600;

            transition: 0.2s;
        }


        .sidebar-link span {
            width: 22px;
            text-align: center;
        }


        .sidebar-link:hover {
            background: #1c2536;
            color: #ffffff;
        }


        .sidebar-link.active {
            background: #635bff;
            color: #ffffff;
        }


        /* =====================================================
           MAIN CONTENT
           ===================================================== */

        .admin-main {
            flex: 1;

            padding: 40px;

            min-width: 0;
        }


        .admin-page-header {
            margin-bottom: 30px;
        }


        .admin-label {
            display: inline-block;

            color: #635bff;

            font-size: 11px;

            font-weight: 800;

            letter-spacing: 1.4px;

            margin-bottom: 7px;
        }


        .admin-page-header h1 {
            margin: 0;

            font-size: 32px;

            color: #172033;

            font-weight: 800;
        }


        .admin-page-header p {
            margin-top: 8px;

            color: #737d91;

            font-size: 15px;
        }


        /* =====================================================
           STATISTICS
           ===================================================== */

        .booking-stats {
            display: grid;

            grid-template-columns:
                repeat(5, minmax(150px, 1fr));

            gap: 16px;

            margin-bottom: 30px;
        }


        .booking-stat {
            background: #ffffff;

            border: 1px solid #e8ebf2;

            border-radius: 13px;

            padding: 20px;

            box-shadow:
                0 5px 18px rgba(20, 30, 50, 0.04);
        }


        .booking-stat small {
            display: block;

            color: #7d8799;

            font-size: 11px;

            font-weight: 700;

            letter-spacing: .7px;

            margin-bottom: 8px;
        }


        .booking-stat strong {
            font-size: 27px;

            color: #172033;
        }


        .stat-pending strong {
            color: #d97706;
        }


        .stat-confirmed strong {
            color: #2563eb;
        }


        .stat-completed strong {
            color: #059669;
        }


        .stat-cancelled strong {
            color: #dc2626;
        }


        /* =====================================================
           SECTION
           ===================================================== */

        .booking-management {
            background: transparent;
        }


        .admin-section-header {
            display: flex;

            align-items: center;

            justify-content: space-between;

            margin-bottom: 18px;
        }


        .admin-section-header h2 {
            margin: 0;

            color: #172033;

            font-size: 22px;
        }


        .record-count {
            background: #ffffff;

            border: 1px solid #e3e7ef;

            color: #667085;

            padding: 9px 14px;

            border-radius: 8px;

            font-size: 13px;

            font-weight: 700;
        }


        /* =====================================================
           BOOKING LIST
           ===================================================== */

        .admin-booking-list {
            display: flex;

            flex-direction: column;

            gap: 18px;
        }


        .admin-booking-card {
            background: #ffffff;

            border: 1px solid #e6e9f0;

            border-radius: 15px;

            padding: 25px;

            box-shadow:
                0 7px 25px rgba(20, 30, 50, 0.05);

            transition: .2s;
        }


        .admin-booking-card:hover {
            transform: translateY(-2px);

            box-shadow:
                0 12px 30px rgba(20, 30, 50, 0.08);
        }


        /* =====================================================
           CARD TOP
           ===================================================== */

        .admin-booking-top {
            display: flex;

            align-items: flex-start;

            justify-content: space-between;

            padding-bottom: 18px;

            border-bottom: 1px solid #edf0f5;

            margin-bottom: 20px;
        }


        .admin-booking-id {
            color: #8a94a6;

            font-size: 12px;

            font-weight: 700;

            display: block;

            margin-bottom: 5px;
        }


        .admin-booking-top h3 {
            margin: 0;

            color: #172033;

            font-size: 20px;
        }


        /* =====================================================
           STATUS
           ===================================================== */

        .table-status {
            padding: 7px 12px;

            border-radius: 30px;

            font-size: 11px;

            font-weight: 800;

            letter-spacing: .5px;
        }


        .table-pending {
            background: #fff7ed;
            color: #c2410c;
        }


        .table-confirmed {
            background: #eff6ff;
            color: #2563eb;
        }


        .table-progress {
            background: #f5f3ff;
            color: #7c3aed;
        }


        .table-completed {
            background: #ecfdf5;
            color: #059669;
        }


        .table-cancelled {
            background: #fef2f2;
            color: #dc2626;
        }


        /* =====================================================
           INFORMATION GRID
           ===================================================== */

        .admin-booking-grid {
            display: grid;

            grid-template-columns:
                repeat(4, minmax(0, 1fr));

            gap: 15px;
        }


        .admin-booking-info {
            background: #f8f9fc;

            border-radius: 10px;

            padding: 15px;
        }


        .admin-booking-info small {
            display: block;

            color: #8a94a6;

            font-size: 10px;

            font-weight: 800;

            letter-spacing: 1px;

            margin-bottom: 7px;
        }


        .admin-booking-info strong {
            display: block;

            color: #202a3c;

            font-size: 14px;

            margin-bottom: 4px;
        }


        .admin-booking-info span {
            display: block;

            color: #7a8496;

            font-size: 12px;

            word-break: break-word;
        }


        /* =====================================================
           CUSTOMER PHONE
           ===================================================== */

        .customer-phone {
            margin-top: 4px;
        }


        /* =====================================================
           ADDRESS
           ===================================================== */

        .admin-booking-address {
            margin-top: 18px;

            padding: 16px;

            border: 1px solid #edf0f5;

            border-radius: 10px;
        }


        .admin-booking-address small,
        .admin-booking-problem small {
            color: #8a94a6;

            font-size: 10px;

            font-weight: 800;

            letter-spacing: 1px;
        }


        .admin-booking-address p {
            margin: 7px 0 0;

            color: #394357;

            font-size: 13px;

            line-height: 1.6;
        }


        /* =====================================================
           PROBLEM
           ===================================================== */

        .admin-booking-problem {
            margin-top: 12px;

            padding: 16px;

            background: #fffaf2;

            border: 1px solid #f8e8c8;

            border-radius: 10px;
        }


        .admin-booking-problem p {
            margin: 7px 0 0;

            color: #59482d;

            font-size: 13px;

            line-height: 1.6;
        }


        /* =====================================================
           PAYMENT
           ===================================================== */

        .admin-payment-row {
            display: flex;

            gap: 10px;

            flex-wrap: wrap;

            margin-top: 14px;
        }


        .payment-chip {
            padding: 7px 11px;

            background: #f5f7fb;

            border: 1px solid #e6e9f0;

            border-radius: 7px;

            color: #596276;

            font-size: 11px;

            font-weight: 700;
        }


        .payment-paid {
            color: #059669;

            background: #ecfdf5;

            border-color: #bbf7d0;
        }


        .payment-pending {
            color: #b45309;

            background: #fffbeb;

            border-color: #fde68a;
        }


        .payment-failed {
            color: #dc2626;

            background: #fef2f2;

            border-color: #fecaca;
        }


        /* =====================================================
           ACTIONS
           ===================================================== */

        .admin-booking-actions {
            display: flex;

            align-items: center;

            gap: 10px;

            flex-wrap: wrap;

            margin-top: 20px;

            padding-top: 18px;

            border-top: 1px solid #edf0f5;
        }


        .admin-booking-actions form {
            margin: 0;
        }


        .booking-action {
            border: none;

            border-radius: 8px;

            padding: 10px 15px;

            font-size: 12px;

            font-weight: 700;

            cursor: pointer;

            transition: .2s;
        }


        .booking-action:hover {
            transform: translateY(-1px);
        }


        .booking-action.confirm {
            background: #059669;

            color: #ffffff;
        }


        .booking-action.progress {
            background: #635bff;

            color: #ffffff;
        }


        .booking-action.complete {
            background: #2563eb;

            color: #ffffff;
        }


        .booking-action.cancel {
            background: #ffffff;

            color: #dc2626;

            border: 1px solid #fecaca;
        }


        .booking-final-status {
            padding: 10px 14px;

            background: #f5f7fb;

            border-radius: 8px;

            color: #737d91;

            font-size: 12px;

            font-weight: 700;
        }


        /* =====================================================
           EMPTY
           ===================================================== */

        .admin-empty {
            background: #ffffff;

            border: 1px solid #e7eaf0;

            border-radius: 15px;

            padding: 70px 30px;

            text-align: center;
        }


        .admin-empty div {
            font-size: 45px;

            margin-bottom: 15px;
        }


        .admin-empty h2 {
            margin: 0 0 8px;

            color: #202a3c;
        }


        .admin-empty p {
            color: #7b8495;

            margin: 0;
        }


        /* =====================================================
           RESPONSIVE
           ===================================================== */

        @media (max-width: 1100px) {

            .booking-stats {
                grid-template-columns:
                    repeat(3, 1fr);
            }

            .admin-booking-grid {
                grid-template-columns:
                    repeat(2, 1fr);
            }
        }


        @media (max-width: 800px) {

            .admin-sidebar {
                display: none;
            }

            .admin-main {
                padding: 25px 18px;
            }

            .admin-navbar {
                padding: 0 18px;
            }

            .booking-stats {
                grid-template-columns:
                    repeat(2, 1fr);
            }
        }


        @media (max-width: 550px) {

            .booking-stats {
                grid-template-columns: 1fr;
            }

            .admin-booking-grid {
                grid-template-columns: 1fr;
            }

            .admin-booking-top {
                flex-direction: column;

                gap: 12px;
            }

            .admin-page-header h1 {
                font-size: 26px;
            }
        }

    </style>

</head>


<body class="admin-bookings-page">


<!-- =====================================================
     NAVBAR
     ===================================================== -->

<nav class="admin-navbar">

    <div class="admin-brand">

        Home<span>Ease</span>

        <small>ADMIN</small>

    </div>


    <div class="admin-nav-right">

        <a href="<%= request.getContextPath() %>/admin-dashboard"
           class="admin-back">

            Dashboard

        </a>


        <a href="<%= request.getContextPath() %>/admin-logout"
           class="admin-logout">

            Logout

        </a>

    </div>

</nav>



<!-- =====================================================
     LAYOUT
     ===================================================== -->

<div class="admin-layout">


    <!-- =================================================
         SIDEBAR
         ================================================= -->

    <aside class="admin-sidebar">

        <div class="sidebar-title">
            ADMIN PANEL
        </div>


        <a href="<%= request.getContextPath() %>/admin-dashboard"
           class="sidebar-link">

            <span>▦</span>

            Dashboard

        </a>


        <a href="<%= request.getContextPath() %>/admin-users"
           class="sidebar-link">

            <span>👥</span>

            Users

        </a>


        <a href="<%= request.getContextPath() %>/admin-services"
           class="sidebar-link">

            <span>🛠</span>

            Services

        </a>


        <a href="<%= request.getContextPath() %>/admin-bookings"
           class="sidebar-link active">

            <span>📋</span>

            Bookings

        </a>

    </aside>



    <!-- =================================================
         MAIN
         ================================================= -->

    <main class="admin-main">


        <!-- HEADER -->

        <div class="admin-page-header">

            <span class="admin-label">
                HOMEEASE MANAGEMENT
            </span>

            <h1>
                Manage Bookings
            </h1>

            <p>
                Monitor customer bookings, payments,
                service requests and booking status.
            </p>

        </div>



        <!-- =================================================
             STATISTICS
             ================================================= -->

        <div class="booking-stats">


            <div class="booking-stat">

                <small>
                    TOTAL BOOKINGS
                </small>

                <strong>
                    <%= totalBookings %>
                </strong>

            </div>


            <div class="booking-stat stat-pending">

                <small>
                    PENDING
                </small>

                <strong>
                    <%= pendingBookings %>
                </strong>

            </div>


            <div class="booking-stat stat-confirmed">

                <small>
                    CONFIRMED
                </small>

                <strong>
                    <%= confirmedBookings %>
                </strong>

            </div>


            <div class="booking-stat stat-completed">

                <small>
                    COMPLETED
                </small>

                <strong>
                    <%= completedBookings %>
                </strong>

            </div>


            <div class="booking-stat stat-cancelled">

                <small>
                    CANCELLED
                </small>

                <strong>
                    <%= cancelledBookings %>
                </strong>

            </div>

        </div>



        <!-- =================================================
             BOOKING SECTION
             ================================================= -->

        <section class="booking-management">


            <div class="admin-section-header">

                <div>

                    <span class="admin-label">
                        BOOKING MANAGEMENT
                    </span>

                    <h2>
                        All Customer Bookings
                    </h2>

                </div>


                <span class="record-count">

                    <%= totalBookings %> bookings

                </span>

            </div>



            <!-- =================================================
                 BOOKING LIST
                 ================================================= -->

            <div class="admin-booking-list">


            <%

                if (bookings == null ||
                    bookings.isEmpty()) {

            %>


                <div class="admin-empty">

                    <div>
                        📋
                    </div>

                    <h2>
                        No bookings found
                    </h2>

                    <p>
                        Customer bookings will appear here
                        when users book a service.
                    </p>

                </div>


            <%

                } else {

                    for (AdminBooking booking : bookings) {

                        String status =
                                booking.getStatus();

                        if (status == null ||
                            status.trim().isEmpty()) {

                            status = "PENDING";
                        }


                        String statusClass =
                                "table-pending";


                        if ("CONFIRMED".equalsIgnoreCase(status)) {

                            statusClass =
                                    "table-confirmed";

                        } else if ("IN_PROGRESS".equalsIgnoreCase(status)) {

                            statusClass =
                                    "table-progress";

                        } else if ("COMPLETED".equalsIgnoreCase(status)) {

                            statusClass =
                                    "table-completed";

                        } else if ("CANCELLED".equalsIgnoreCase(status)) {

                            statusClass =
                                    "table-cancelled";
                        }


                        String paymentStatus =
                                booking.getPaymentStatus();

                        if (paymentStatus == null ||
                            paymentStatus.trim().isEmpty()) {

                            paymentStatus = "PENDING";
                        }


                        String paymentClass =
                                "payment-pending";


                        if ("PAID".equalsIgnoreCase(paymentStatus)) {

                            paymentClass =
                                    "payment-paid";

                        } else if ("FAILED".equalsIgnoreCase(paymentStatus)) {

                            paymentClass =
                                    "payment-failed";
                        }

            %>


                <!-- =================================================
                     BOOKING CARD
                     ================================================= -->

                <div class="admin-booking-card">


                    <!-- TOP -->

                    <div class="admin-booking-top">

                        <div>

                            <span class="admin-booking-id">

                                BOOKING #<%= booking.getBookingId() %>

                            </span>


                            <h3>

                                <%= booking.getServiceName() == null
                                    ? "Service"
                                    : booking.getServiceName() %>

                            </h3>

                        </div>


                        <span class="table-status <%= statusClass %>">

                            <%= status %>

                        </span>

                    </div>



                    <!-- =================================================
                         INFORMATION
                         ================================================= -->

                    <div class="admin-booking-grid">


                        <!-- CUSTOMER -->

                        <div class="admin-booking-info">

                            <small>
                                CUSTOMER
                            </small>

                            <strong>

                                <%= booking.getUserName() == null
                                    ? "Unknown Customer"
                                    : booking.getUserName() %>

                            </strong>

                            <span>

                                <%= booking.getEmail() == null
                                    ? "No email"
                                    : booking.getEmail() %>

                            </span>

                            <span class="customer-phone">

                                📞

                                <%= booking.getPhone() == null
                                    ? "No phone"
                                    : booking.getPhone() %>

                            </span>

                        </div>



                        <!-- DATE & TIME -->

                        <div class="admin-booking-info">

                            <small>
                                DATE & TIME
                            </small>

                            <strong>

                                📅 <%= booking.getBookingDate() %>

                            </strong>

                            <span>

                                🕐 <%= booking.getBookingTime() %>

                            </span>

                        </div>



                        <!-- LOCATION -->

                        <div class="admin-booking-info">

                            <small>
                                LOCATION
                            </small>

                            <strong>

                                📍 <%= booking.getCity() %>

                            </strong>

                            <span>

                                PIN: <%= booking.getPincode() %>

                            </span>

                        </div>



                        <!-- PRICE -->

                        <div class="admin-booking-info">

                            <small>
                                SERVICE PRICE
                            </small>

                            <strong>

                                ₹<%= String.format(
                                    "%.0f",
                                    booking.getPrice()
                                ) %>

                            </strong>

                            <span>

                                <%= booking.getPaymentMethod() == null
                                    ? "Payment not selected"
                                    : booking.getPaymentMethod() %>

                            </span>

                        </div>

                    </div>



                    <!-- =================================================
                         ADDRESS
                         ================================================= -->

                    <div class="admin-booking-address">

                        <small>
                            SERVICE ADDRESS
                        </small>

                        <p>

                            <%= booking.getAddress() == null
                                ? "Address not provided"
                                : booking.getAddress() %>,

                            <%= booking.getCity() == null
                                ? ""
                                : booking.getCity() %>

                            -

                            <%= booking.getPincode() == null
                                ? ""
                                : booking.getPincode() %>

                        </p>

                    </div>



                    <!-- =================================================
                         PROBLEM
                         ================================================= -->

                    <%

                        if (booking.getProblemDescription() != null
                            &&
                            !booking.getProblemDescription()
                                   .trim()
                                   .isEmpty()) {

                    %>


                    <div class="admin-booking-problem">

                        <small>
                            CUSTOMER PROBLEM DESCRIPTION
                        </small>

                        <p>

                            <%= booking.getProblemDescription() %>

                        </p>

                    </div>


                    <%

                        }

                    %>



                    <!-- =================================================
                         PAYMENT
                         ================================================= -->

                    <div class="admin-payment-row">

                        <span class="payment-chip">

                            💳

                            Payment:

                            <%= booking.getPaymentMethod() == null
                                ? "Not Selected"
                                : booking.getPaymentMethod() %>

                        </span>


                        <span class="payment-chip <%= paymentClass %>">

                            💰

                            Payment Status:

                            <%= paymentStatus %>

                        </span>

                    </div>



                    <!-- =================================================
                         ACTIONS
                         ================================================= -->

                    <div class="admin-booking-actions">


                    <%

                        if ("PENDING".equalsIgnoreCase(status)) {

                    %>


                        <!-- CONFIRM -->

                        <form
                            action="<%= request.getContextPath() %>/update-booking-status"
                            method="post">

                            <input
                                type="hidden"
                                name="bookingId"
                                value="<%= booking.getBookingId() %>">

                            <input
                                type="hidden"
                                name="status"
                                value="CONFIRMED">

                            <button
                                type="submit"
                                class="booking-action confirm">

                                ✓ Confirm Booking

                            </button>

                        </form>



                        <!-- CANCEL -->

                        <form
                            action="<%= request.getContextPath() %>/update-booking-status"
                            method="post"
                            onsubmit="return confirm('Are you sure you want to cancel this booking?');">

                            <input
                                type="hidden"
                                name="bookingId"
                                value="<%= booking.getBookingId() %>">

                            <input
                                type="hidden"
                                name="status"
                                value="CANCELLED">

                            <button
                                type="submit"
                                class="booking-action cancel">

                                × Cancel

                            </button>

                        </form>


                    <%

                        } else if
                            ("CONFIRMED".equalsIgnoreCase(status)) {

                    %>


                        <!-- START SERVICE -->

                        <form
                            action="<%= request.getContextPath() %>/update-booking-status"
                            method="post">

                            <input
                                type="hidden"
                                name="bookingId"
                                value="<%= booking.getBookingId() %>">

                            <input
                                type="hidden"
                                name="status"
                                value="IN_PROGRESS">

                            <button
                                type="submit"
                                class="booking-action progress">

                                ▶ Start Service

                            </button>

                        </form>



                        <!-- CANCEL -->

                        <form
                            action="<%= request.getContextPath() %>/update-booking-status"
                            method="post"
                            onsubmit="return confirm('Are you sure you want to cancel this booking?');">

                            <input
                                type="hidden"
                                name="bookingId"
                                value="<%= booking.getBookingId() %>">

                            <input
                                type="hidden"
                                name="status"
                                value="CANCELLED">

                            <button
                                type="submit"
                                class="booking-action cancel">

                                × Cancel

                            </button>

                        </form>


                    <%

                        } else if
                            ("IN_PROGRESS".equalsIgnoreCase(status)) {

                    %>


                        <!-- COMPLETE -->

                        <form
                            action="<%= request.getContextPath() %>/update-booking-status"
                            method="post">

                            <input
                                type="hidden"
                                name="bookingId"
                                value="<%= booking.getBookingId() %>">

                            <input
                                type="hidden"
                                name="status"
                                value="COMPLETED">

                            <button
                                type="submit"
                                class="booking-action complete">

                                ✓ Mark Completed

                            </button>

                        </form>


                    <%

                        } else {

                    %>


                        <span class="booking-final-status">

                            ✓ <%= status %>

                        </span>


                    <%

                        }

                    %>


                    </div>


                </div>


            <%

                    }

                }

            %>


            </div>

        </section>

    </main>

</div>


</body>

</html>