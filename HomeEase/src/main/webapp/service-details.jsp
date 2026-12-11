<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("loggedInAdmin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    Integer serviceId =
            (Integer) request.getAttribute("serviceId");

    String serviceName =
            (String) request.getAttribute("serviceName");

    String description =
            (String) request.getAttribute("description");

    Double price =
            (Double) request.getAttribute("price");

    String errorMessage =
            (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Service Details | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body class="admin-body">

<!-- ==========================================
     NAVBAR
     ========================================== -->

<nav class="admin-navbar">

    <div class="admin-brand">

        Home<span>Ease</span>

        <small>ADMIN</small>

    </div>

    <div class="admin-nav-right">

        <a href="admin-dashboard"
           class="admin-back">

            Dashboard

        </a>

        <a href="admin-logout"
           class="admin-logout">

            Logout

        </a>

    </div>

</nav>


<!-- ==========================================
     LAYOUT
     ========================================== -->

<div class="admin-layout">


    <!-- SIDEBAR -->

    <aside class="admin-sidebar">

        <div class="sidebar-title">
            ADMIN PANEL
        </div>

        <a href="admin-dashboard"
           class="sidebar-link">

            <span>▦</span>
            Dashboard

        </a>

        <a href="admin-users"
           class="sidebar-link">

            <span>👥</span>
            Users

        </a>

        <a href="admin-services"
           class="sidebar-link active">

            <span>🛠️</span>
            Services

        </a>

        <a href="admin-bookings"
           class="sidebar-link">

            <span>📋</span>
            Bookings

        </a>

    </aside>


    <!-- ==========================================
         MAIN CONTENT
         ========================================== -->

    <main class="admin-main">

        <div class="admin-page-header">

            <span class="admin-label">
                HOMEEASE MANAGEMENT
            </span>

            <h1>
                Service Details
            </h1>

            <p>
                View complete information about this service.
            </p>

        </div>


        <% if (errorMessage != null) { %>

            <div class="admin-empty">

                <h2>
                    Something went wrong
                </h2>

                <p>
                    <%= errorMessage %>
                </p>

                <a href="admin-services"
                   class="booking-action confirm">

                    Back to Services

                </a>

            </div>

        <% } else { %>


        <!-- ==========================================
             SERVICE DETAILS CARD
             ========================================== -->

        <section class="admin-section">

            <div class="admin-section-header">

                <div>

                    <span class="admin-label">
                        SERVICE
                    </span>

                    <h2>
                        <%= serviceName %>
                    </h2>

                </div>

            </div>


            <div class="service-details-card">


                <!-- SERVICE ICON -->

                <div class="service-details-icon">
                    🛠️
                </div>


                <!-- SERVICE INFORMATION -->

                <div class="service-details-content">

                    <div class="service-detail-item">

                        <small>
                            SERVICE ID
                        </small>

                        <strong>
                            #<%= serviceId %>
                        </strong>

                    </div>


                    <div class="service-detail-item">

                        <small>
                            SERVICE NAME
                        </small>

                        <strong>
                            <%= serviceName %>
                        </strong>

                    </div>


                    <div class="service-detail-item">

                        <small>
                            PRICE
                        </small>

                        <strong class="service-price">

                            ₹<%= String.format(
                                    "%.0f",
                                    price
                                ) %>

                        </strong>

                    </div>


                    <div class="service-description">

                        <small>
                            DESCRIPTION
                        </small>

                        <p>

                            <%= description != null &&
                                !description.trim().isEmpty()
                                ? description
                                : "No description available."
                            %>

                        </p>

                    </div>


                </div>

            </div>


            <!-- ACTIONS -->

            <div class="service-details-actions">

                <a href="admin-services"
                   class="booking-action cancel">

                    ← Back to Services

                </a>

            </div>

        </section>

        <% } %>

    </main>

</div>

</body>

</html>