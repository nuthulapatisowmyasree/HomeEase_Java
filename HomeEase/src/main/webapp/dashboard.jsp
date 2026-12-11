<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.homeease.model.User" %>
<%@ page import="com.homeease.model.Service" %>
<%@ page import="java.util.List" %>

<%
    // ==========================================
    // GET LOGGED-IN USER
    // ==========================================

    User user =
        (User) session.getAttribute("loggedInUser");

    if (user == null) {

        response.sendRedirect("login.jsp");

        return;
    }


    // ==========================================
    // GET SERVICES
    // ==========================================

    List<Service> services =
        (List<Service>) request.getAttribute("services");
%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Dashboard | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>


<body>


<!-- =================================================
     NAVBAR
     ================================================= -->

<nav class="navbar">

    <a href="dashboard"
       class="logo">

        Home<span>Ease</span>

    </a>


    <ul class="nav-links">

        <li>
            <a href="dashboard">
                Dashboard
            </a>
        </li>


        <li>
            <a href="services">
                Services
            </a>
        </li>


        <li>
            <a href="<%= request.getContextPath() %>/my-bookings">
                My Bookings
            </a>
        </li>


        <li>
            <a href="logout">
                Logout
            </a>
        </li>

    </ul>

</nav>


<!-- =================================================
     DASHBOARD HEADER
     ================================================= -->

<section class="dashboard-page">


    <div class="dashboard-header">

        <div>

            <span class="dashboard-tag">
                HOME EASE
            </span>


            <h1>

                Welcome,
                <%= user.getFullName() %> 👋

            </h1>


            <p>

                Everything your home needs,
                right at your fingertips.

            </p>

        </div>


        <a href="services"
           class="btn btn-primary">

            Explore All Services

        </a>

    </div>


    <!-- =================================================
         QUICK ACTION CARDS
         ================================================= -->

    <div class="dashboard-grid">


        <!-- SERVICES -->

        <div class="dashboard-card">

            <div class="dashboard-card-icon">
                🛠️
            </div>


            <h3>
                Home Services
            </h3>


            <p>

                Explore professional services
                for your home.

            </p>


            <a href="services">

                View Services →

            </a>

        </div>


        <!-- BOOKINGS -->

        <div class="dashboard-card">

            <div class="dashboard-card-icon">
                📅
            </div>


            <h3>
                My Bookings
            </h3>


            <p>

                View and manage your
                service bookings.

            </p>


            <a href="<%= request.getContextPath() %>/my-bookings">

                View Bookings →

            </a>

        </div>


        <!-- PROFILE -->

        <div class="dashboard-card">

            <div class="dashboard-card-icon">
                👤
            </div>


            <h3>
                My Profile
            </h3>


            <p>

                Manage your HomeEase
                account information.

            </p>


            <a href="profile.jsp">

                View Profile →

            </a>

        </div>


    </div>


    <!-- =================================================
         POPULAR SERVICES
         ================================================= -->

    <section class="dashboard-services">


        <div class="services-heading">

            <div>

                <span>
                    OUR SERVICES
                </span>


                <h2>
                    What do you need today?
                </h2>


                <p>

                    Choose from our professional
                    home services.

                </p>

            </div>


            <a href="services"
               class="view-all">

                View All →

            </a>

        </div>


        <!-- =================================================
             SERVICE CARDS
             ================================================= -->

        <div class="service-grid">


            <%

                if (services != null && !services.isEmpty()) {

                    for (Service service : services) {


                        // ======================================
                        // GET SERVICE ID
                        // ======================================

                        int serviceId =
                            service.getServiceId();


                        // ======================================
                        // DEFAULT ICON
                        // ======================================

                        String serviceIcon = "🏠";


                        // ======================================
                        // SERVICE ICON MAPPING
                        // ======================================

                        switch (serviceId) {


                            case 1:

                                // Plumbing
                                serviceIcon = "🔧";

                                break;


                            case 2:

                                // Electrical
                                serviceIcon = "⚡";

                                break;


                            case 3:

                                // Home Cleaning
                                serviceIcon = "🧹";

                                break;


                            case 4:

                                // AC Repair
                                serviceIcon = "❄️";

                                break;


                            case 5:

                                // Painting
                                serviceIcon = "🎨";

                                break;


                            case 6:

                                // Carpentry
                                serviceIcon = "🪚";

                                break;


                            case 8:

                                // Gardening
                                serviceIcon = "🌱";

                                break;


                            case 10:

                                // Pest Control
                                serviceIcon = "🐜";

                                break;


                            case 11:

                                // Painting Service
                                serviceIcon = "🖌️";

                                break;


                            case 12:

                                // Refrigerator Repair
                                serviceIcon = "🧊";

                                break;


                            case 13:

                                // Washing Machine Repair
                                serviceIcon = "🧺";

                                break;


                            case 14:

                                // Bathroom Cleaning
                                serviceIcon = "🚿";

                                break;


                            default:

                                serviceIcon = "🏠";

                                break;

                        }

            %>


            <!-- =================================================
                 SERVICE CARD
                 ================================================= -->

            <div class="service-card">


                <!-- SERVICE ICON -->

                <div class="service-card-image">

                    <span>

                        <%= serviceIcon %>

                    </span>

                </div>


                <!-- SERVICE CONTENT -->

                <div class="service-card-content">


                    <!-- SERVICE NAME -->

                    <h3>

                        <%= service.getServiceName() %>

                    </h3>


                    <!-- SERVICE DESCRIPTION -->

                    <p>

                        <%= service.getDescription() %>

                    </p>


                    <!-- PRICE + BOOK BUTTON -->

                    <div class="service-card-bottom">


                        <div>

                            <small>

                                Starting from

                            </small>


                            <strong>

                                ₹<%= String.format(
                                    "%.0f",
                                    service.getPrice()
                                ) %>

                            </strong>

                        </div>


                        <a
                            href="booking.jsp?serviceId=<%= service.getServiceId() %>"
                            class="service-btn">

                            Book Now

                        </a>


                    </div>

                </div>

            </div>


            <%

                    }

                }

                else {

            %>


            <!-- =================================================
                 NO SERVICES
                 ================================================= -->

            <div class="no-services">


                <div>
                    🏠
                </div>


                <h3>

                    No services available

                </h3>


                <p>

                    Please check again later.

                </p>


            </div>


            <%

                }

            %>


        </div>

    </section>


</section>


</body>

</html>