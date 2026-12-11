<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.homeease.model.Service" %>

<%
    List<Service> services =
        (List<Service>) request.getAttribute("services");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Services | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

<!-- ==========================================
     NAVBAR
     ========================================== -->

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
            <a href="my-bookings">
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


<!-- ==========================================
     SERVICES PAGE
     ========================================== -->

<section class="services-page">


    <!-- ======================================
         PAGE HEADING
         ====================================== -->

    <div class="services-page-heading">

        <span>
            HOME SERVICES
        </span>

        <h1>
            What can we help you with?
        </h1>

        <p>
            Choose from our range of professional
            home services.
        </p>

    </div>


    <!-- ==========================================
         SERVICE GRID
         ========================================== -->

    <div class="service-grid">

        <%

            if (services != null && !services.isEmpty()) {

                for (Service service : services) {

                    int serviceId = service.getServiceId();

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
                            // Any other service
                            serviceIcon = "🏠";
                            break;
                    }

        %>


        <!-- ==========================================
             SERVICE CARD
             ========================================== -->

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


                <!-- DESCRIPTION -->

                <p>
                    <%= service.getDescription() %>
                </p>


                <!-- ==================================
                     PRICE + BOOK BUTTON
                     ================================== -->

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


        <!-- ==========================================
             NO SERVICES
             ========================================== -->

        <div class="no-services">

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


</body>

</html>