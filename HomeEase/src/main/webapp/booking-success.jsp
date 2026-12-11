<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Booking Confirmed | HomeEase</title>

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

        <!-- IMPORTANT:
             Go through MyBookingsServlet -->
        <li>
            <a href="<%= request.getContextPath() %>/my-bookings">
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
     SUCCESS PAGE
     ===================================================== -->

<section class="success-page">

    <div class="success-card">

        <!-- SUCCESS ICON -->

        <div class="success-icon">
            ✓
        </div>


        <!-- TITLE -->

        <h1>
            Booking Confirmed!
        </h1>


        <!-- MESSAGE -->

        <p>
            Your HomeEase service booking has
            been successfully submitted.
        </p>


        <p class="success-small">
            Our team will review your booking
            and contact you regarding the service.
        </p>


        <!-- SUCCESS ACTIONS -->

        <div class="success-actions">

            <!-- IMPORTANT:
                 DO NOT use my-bookings.jsp here -->

            <a href="<%= request.getContextPath() %>/my-bookings"
               class="btn btn-primary">

                View My Bookings

            </a>


            <a href="<%= request.getContextPath() %>/dashboard"
               class="secondary-btn">

                Back to Dashboard

            </a>

        </div>

    </div>

</section>

</body>

</html>