<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.homeease.model.Admin" %>
<%@ page import="com.homeease.dao.AdminDashboardDAO.AdminBooking" %>

<%
    // =====================================================
    // ADMIN LOGIN CHECK
    // =====================================================

    if (session.getAttribute("loggedInAdmin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    Admin admin =
        (Admin) session.getAttribute("loggedInAdmin");

    Integer totalUsers =
        (Integer) request.getAttribute("totalUsers");

    Integer totalServices =
        (Integer) request.getAttribute("totalServices");

    Integer totalBookings =
        (Integer) request.getAttribute("totalBookings");

    Integer pendingBookings =
        (Integer) request.getAttribute("pendingBookings");

    List<AdminBooking> recentBookings =
        (List<AdminBooking>)
        request.getAttribute("recentBookings");

    // Prevent null values
    if (totalUsers == null) totalUsers = 0;
    if (totalServices == null) totalServices = 0;
    if (totalBookings == null) totalBookings = 0;
    if (pendingBookings == null) pendingBookings = 0;
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>


<body class="admin-body">


<!-- =====================================================
     ADMIN NAVBAR
     ===================================================== -->

<nav class="admin-navbar">

    <div class="admin-brand">

        Home<span>Ease</span>

        <small>ADMIN</small>

    </div>


    <div class="admin-nav-right">

        <span class="admin-name">

            Welcome,
            <%= admin.getName() %>

        </span>


        <a href="admin-logout"
           class="admin-logout">

            Logout

        </a>

    </div>

</nav>



<!-- =====================================================
     ADMIN LAYOUT
     ===================================================== -->

<div class="admin-layout">


    <!-- =================================================
         SIDEBAR
         ================================================= -->

    <aside class="admin-sidebar">

        <div class="sidebar-title">

            ADMIN PANEL

        </div>


        <!-- DASHBOARD -->

        <a href="admin-dashboard"
           class="sidebar-link active">

            <span>▦</span>

            Dashboard

        </a>


        <!-- USERS -->

        <a href="admin-users"
           class="sidebar-link">

            <span>👥</span>

            Users

        </a>


        <!-- SERVICES -->

        <a href="admin-services"
           class="sidebar-link">

            <span>🛠️</span>

            Services

        </a>


        <!-- BOOKINGS -->

        <a href="admin-bookings"
           class="sidebar-link">

            <span>📋</span>

            Bookings

        </a>

    </aside>



    <!-- =================================================
         MAIN CONTENT
         ================================================= -->

    <main class="admin-main">


        <!-- =================================================
             PAGE HEADER
             ================================================= -->

        <div class="admin-page-header">

            <div>

                <span class="admin-label">

                    HOMEEASE MANAGEMENT

                </span>


                <h1>

                    Dashboard

                </h1>


                <p>

                    Monitor your home service platform
                    from one place.

                </p>

            </div>

        </div>



        <!-- =================================================
             STAT CARDS
             ================================================= -->

        <div class="admin-stats">


            <!-- TOTAL USERS -->

            <div class="admin-stat-card">

                <div class="stat-icon">

                    👥

                </div>


                <div>

                    <span>

                        TOTAL USERS

                    </span>


                    <h2>

                        <%= totalUsers %>

                    </h2>

                </div>

            </div>



            <!-- TOTAL SERVICES -->

            <div class="admin-stat-card">

                <div class="stat-icon">

                    🛠️

                </div>


                <div>

                    <span>

                        TOTAL SERVICES

                    </span>


                    <h2>

                        <%= totalServices %>

                    </h2>

                </div>

            </div>



            <!-- TOTAL BOOKINGS -->

            <div class="admin-stat-card">

                <div class="stat-icon">

                    📋

                </div>


                <div>

                    <span>

                        TOTAL BOOKINGS

                    </span>


                    <h2>

                        <%= totalBookings %>

                    </h2>

                </div>

            </div>



            <!-- PENDING BOOKINGS -->

            <div class="admin-stat-card pending-stat">

                <div class="stat-icon">

                    ⏳

                </div>


                <div>

                    <span>

                        PENDING BOOKINGS

                    </span>


                    <h2>

                        <%= pendingBookings %>

                    </h2>

                </div>

            </div>

        </div>



        <!-- =================================================
             RECENT BOOKINGS
             ================================================= -->

        <section class="admin-section"
                 id="bookings">


            <div class="admin-section-header">

                <div>

                    <span class="admin-label">

                        ACTIVITY

                    </span>


                    <h2>

                        Recent Bookings

                    </h2>

                </div>


                <span class="record-count">

                    Latest 10 bookings

                </span>

            </div>



            <div class="admin-table-wrapper">

                <table class="admin-table">


                    <thead>

                        <tr>

                            <th>ID</th>

                            <th>CUSTOMER</th>

                            <th>SERVICE</th>

                            <th>DATE</th>

                            <th>TIME</th>

                            <th>STATUS</th>

                            <th>ACTION</th>

                        </tr>

                    </thead>



                    <tbody>


                    <%
                        if (recentBookings == null ||
                            recentBookings.isEmpty()) {
                    %>


                        <tr>

                            <td colspan="7"
                                class="no-data">

                                📋 No bookings available.

                            </td>

                        </tr>


                    <%
                        } else {

                            for (AdminBooking booking :
                                 recentBookings) {

                                String status =
                                    booking.getStatus();

                                if (status == null) {
                                    status = "PENDING";
                                }

                                String statusClass =
                                    "table-pending";


                                if ("CONFIRMED"
                                    .equalsIgnoreCase(status)) {

                                    statusClass =
                                        "table-confirmed";

                                } else if ("COMPLETED"
                                           .equalsIgnoreCase(status)) {

                                    statusClass =
                                        "table-completed";

                                } else if ("CANCELLED"
                                           .equalsIgnoreCase(status)) {

                                    statusClass =
                                        "table-cancelled";
                                }
                    %>


                        <!-- =================================================
                             BOOKING ROW
                             ================================================= -->

                        <tr>


                            <!-- BOOKING ID -->

                            <td>

                                <strong>

                                    #<%= booking.getBookingId() %>

                                </strong>

                            </td>



                            <!-- CUSTOMER -->

                            <td>

                                <strong>

                                    <%= booking.getUserName() %>

                                </strong>

                            </td>



                            <!-- SERVICE -->

                            <td>

                                <%= booking.getServiceName() %>

                            </td>



                            <!-- DATE -->

                            <td>

                                <%= booking.getBookingDate() %>

                            </td>



                            <!-- TIME -->

                            <td>

                                <%= booking.getBookingTime() %>

                            </td>



                            <!-- STATUS -->

                            <td>

                                <span class="table-status <%= statusClass %>">

                                    <%= status %>

                                </span>

                            </td>



                            <!-- =================================================
                                 ACTION
                                 ================================================= -->

                            <td>


                                <%
                                    // ==============================
                                    // PENDING BOOKING
                                    // ==============================

                                    if ("PENDING"
                                        .equalsIgnoreCase(status)) {
                                %>


                                    <div class="dashboard-booking-actions">


                                        <!-- CONFIRM -->

                                        <form
                                            action="update-booking-status"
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
                                                class="dashboard-action confirm-btn">

                                                ✓ Confirm

                                            </button>

                                        </form>



                                        <!-- CANCEL -->

                                        <form
                                            action="update-booking-status"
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
                                                class="dashboard-action cancel-btn">

                                                ✕ Cancel

                                            </button>

                                        </form>

                                    </div>


                                <%
                                    // ==============================
                                    // CONFIRMED BOOKING
                                    // ==============================

                                    } else if
                                    ("CONFIRMED"
                                     .equalsIgnoreCase(status)) {
                                %>


                                    <div class="dashboard-booking-actions">


                                        <!-- COMPLETE -->

                                        <form
                                            action="update-booking-status"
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
                                                class="dashboard-action complete-btn">

                                                ✓ Complete

                                            </button>

                                        </form>



                                        <!-- CANCEL -->

                                        <form
                                            action="update-booking-status"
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
                                                class="dashboard-action cancel-btn">

                                                ✕ Cancel

                                            </button>

                                        </form>

                                    </div>


                                <%
                                    // ==============================
                                    // COMPLETED / CANCELLED
                                    // ==============================

                                    } else {
                                %>


                                    <span class="booking-closed">

                                        <%= status %>

                                    </span>


                                <%
                                    }
                                %>


                            </td>

                        </tr>


                    <%
                            }
                        }
                    %>


                    </tbody>

                </table>

            </div>

        </section>



        <!-- =================================================
             QUICK ACTIONS
             ================================================= -->

        <section class="quick-actions">


            <div>

                <span class="admin-label">

                    QUICK ACTIONS

                </span>


                <h2>

                    Manage HomeEase

                </h2>

            </div>



            <div class="quick-action-grid">


                <!-- =================================================
                     MANAGE USERS
                     ================================================= -->

                <a href="admin-users"
                   class="quick-action">

                    <span>👥</span>

                    <div>

                        <strong>

                            Manage Users

                        </strong>


                        <small>

                            View registered customers

                        </small>

                    </div>

                </a>



                <!-- =================================================
                     MANAGE SERVICES
                     ================================================= -->

                <a href="admin-services"
                   class="quick-action">

                    <span>🛠️</span>

                    <div>

                        <strong>

                            Manage Services

                        </strong>


                        <small>

                            View and manage home services

                        </small>

                    </div>

                </a>



                <!-- =================================================
                     MANAGE BOOKINGS
                     ================================================= -->

                <a href="admin-bookings"
                   class="quick-action">

                    <span>📋</span>

                    <div>

                        <strong>

                            Manage Bookings

                        </strong>


                        <small>

                            Confirm, complete or cancel bookings

                        </small>

                    </div>

                </a>

            </div>

        </section>


    </main>

</div>


</body>

</html>