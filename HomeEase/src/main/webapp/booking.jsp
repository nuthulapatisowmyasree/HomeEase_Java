<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<%@ page import="com.homeease.util.DBConnection" %>


<%

    // ==========================================
    // CHECK LOGIN
    // ==========================================

    if (session.getAttribute("loggedInUser") == null) {

        response.sendRedirect("login.jsp");

        return;
    }


    String serviceId =
            request.getParameter("serviceId");


    String serviceName = "";
    double price = 0;


    // ==========================================
    // GET SELECTED SERVICE
    // ==========================================

    if (serviceId != null) {

        try {

            Connection connection =
                    DBConnection.getConnection();

            String sql =
                    "SELECT service_name, price "
                    + "FROM services "
                    + "WHERE service_id = ?";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setInt(
                    1,
                    Integer.parseInt(serviceId)
            );

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                serviceName =
                        rs.getString("service_name");

                price =
                        rs.getDouble("price");
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {

            e.printStackTrace();
        }
    }

%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Book Service | HomeEase</title>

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
            <a href="my-bookings.jsp">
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
     BOOKING PAGE
     ========================================== -->

<section class="booking-page">


    <div class="booking-container">


        <!-- LEFT SIDE -->

        <div class="booking-info">

            <span>
                HOME SERVICE BOOKING
            </span>

            <h1>
                Book your service
                in a few simple steps.
            </h1>

            <p>
                Tell us what you need and choose
                a convenient date and time.
                Our professional will take care
                of the rest.
            </p>


            <div class="booking-benefits">

                <div>
                    <strong>✓</strong>
                    Verified professionals
                </div>

                <div>
                    <strong>✓</strong>
                    Transparent pricing
                </div>

                <div>
                    <strong>✓</strong>
                    Convenient scheduling
                </div>

                <div>
                    <strong>✓</strong>
                    Reliable home service
                </div>

            </div>

        </div>



        <!-- RIGHT SIDE -->

        <div class="booking-form-card">


            <h2>
                Service Details
            </h2>

            <p class="booking-subtitle">
                Complete the form to place your booking.
            </p>


            <% if ("empty".equals(
                    request.getParameter("error"))) { %>

                <div class="alert alert-error">
                    Please fill in all required fields.
                </div>

            <% } %>


            <% if ("failed".equals(
                    request.getParameter("error"))) { %>

                <div class="alert alert-error">
                    Booking could not be completed.
                    Please try again.
                </div>

            <% } %>


            <% if ("invalid".equals(
                    request.getParameter("error"))) { %>

                <div class="alert alert-error">
                    Please enter valid booking details.
                </div>

            <% } %>


            <form action="book"
                  method="post">


                <!-- SERVICE -->

                <div class="form-group">

                    <label>
                        Selected Service
                    </label>

                    <input
                        type="text"
                        value="<%= serviceName %>"
                        readonly>

                    <input
                        type="hidden"
                        name="serviceId"
                        value="<%= serviceId %>">

                </div>


                <!-- PRICE -->

                <div class="selected-price">

                    Starting from

                    <strong>
                        ₹<%= String.format(
                            "%.0f",
                            price
                        ) %>
                    </strong>

                </div>


                <!-- DATE -->

                <div class="form-row">

                    <div class="form-group">

                        <label for="bookingDate">
                            Preferred Date *
                        </label>

                        <input
                            type="date"
                            id="bookingDate"
                            name="bookingDate"
                            required>

                    </div>


                    <!-- TIME -->

                    <div class="form-group">

                        <label for="bookingTime">
                            Preferred Time *
                        </label>

                        <select
                            id="bookingTime"
                            name="bookingTime"
                            required>

                            <option value="">
                                Select time
                            </option>

                            <option value="09:00">
                                09:00 AM
                            </option>

                            <option value="10:00">
                                10:00 AM
                            </option>

                            <option value="11:00">
                                11:00 AM
                            </option>

                            <option value="12:00">
                                12:00 PM
                            </option>

                            <option value="14:00">
                                02:00 PM
                            </option>

                            <option value="15:00">
                                03:00 PM
                            </option>

                            <option value="16:00">
                                04:00 PM
                            </option>

                            <option value="17:00">
                                05:00 PM
                            </option>

                            <option value="18:00">
                                06:00 PM
                            </option>

                        </select>

                    </div>

                </div>


                <!-- ADDRESS -->

                <div class="form-group">

                    <label for="address">
                        Service Address *
                    </label>

                    <textarea
                        id="address"
                        name="address"
                        rows="3"
                        placeholder="Enter your complete address"
                        required></textarea>

                </div>


                <!-- CITY + PINCODE -->

                <div class="form-row">

                    <div class="form-group">

                        <label for="city">
                            City *
                        </label>

                        <input
                            type="text"
                            id="city"
                            name="city"
                            placeholder="Enter city"
                            required>

                    </div>


                    <div class="form-group">

                        <label for="pincode">
                            Pincode *
                        </label>

                        <input
                            type="text"
                            id="pincode"
                            name="pincode"
                            maxlength="6"
                            placeholder="6-digit pincode"
                            required>

                    </div>

                </div>


                <!-- PROBLEM -->

                <div class="form-group">

                    <label for="problemDescription">
                        Describe your problem
                    </label>

                    <textarea
                        id="problemDescription"
                        name="problemDescription"
                        rows="4"
                        placeholder="Tell us briefly what service you need..."></textarea>

                </div>
<!-- ==========================================
     PAYMENT METHOD
     ========================================== -->

<div class="payment-section">

    <div class="payment-heading">
        <span class="payment-icon">💳</span>

        <div>
            <h3>Choose Payment Method</h3>
            <p>Select how you would like to pay.</p>
        </div>
    </div>


    <div class="payment-options">

        <!-- COD -->

        <label class="payment-option">

            <input
                type="radio"
                name="paymentMethod"
                value="COD"
                checked
                onchange="togglePayment('COD')">

            <div class="payment-option-content">

                <div class="payment-option-icon">
                    💵
                </div>

                <div>
                    <strong>Cash on Delivery</strong>

                    <span>
                        Pay after the service is completed.
                    </span>
                </div>

            </div>

            <span class="payment-check">✓</span>

        </label>


        <!-- UPI -->

        <label class="payment-option">

            <input
                type="radio"
                name="paymentMethod"
                value="UPI"
                onchange="togglePayment('UPI')">

            <div class="payment-option-content">

                <div class="payment-option-icon">
                    📱
                </div>

                <div>
                    <strong>UPI Payment</strong>

                    <span>
                        Pay using Google Pay, PhonePe,
                        Paytm or another UPI app.
                    </span>
                </div>

            </div>

            <span class="payment-check">✓</span>

        </label>

    </div>


    <!-- ==========================================
         COD INFORMATION
         ========================================== -->

    <div id="codBox" class="payment-info-box">

        <div class="payment-info-icon">
            💵
        </div>

        <div>

            <strong>Cash on Delivery</strong>

            <p>
                You can pay the service professional
                after the service is completed.
            </p>

        </div>

    </div>


    <!-- ==========================================
         UPI INFORMATION
         ========================================== -->

    <div
        id="upiBox"
        class="upi-box"
        style="display:none;">

        <div class="upi-header">

            <span>📱</span>

            <div>

                <strong>UPI Payment</strong>

                <p>
                    Pay the service amount using UPI.
                </p>

            </div>

        </div>


        <div class="upi-amount">

            <span>Amount to Pay</span>

            <strong>
                ₹<%= String.format("%.0f", price) %>
            </strong>

        </div>


        <div class="upi-id-box">

            <span>HomeEase UPI ID</span>

            <strong>
                homeease@upi
            </strong>

        </div>


        <p class="upi-note">

            Open your UPI application and make the
            payment to the displayed UPI ID.

        </p>

    </div>

</div>


<!-- ==========================================
     SUBMIT BUTTON
     ========================================== -->

<button
    type="submit"
    class="btn btn-primary booking-submit">

    Continue to Payment →
    
</button>

            </form>


        </div>

    </div>

</section>

<script>

// ==========================================
// PREVENT PAST DATES
// ==========================================

const dateInput =
    document.getElementById("bookingDate");

const today =
    new Date().toISOString().split("T")[0];

dateInput.min = today;


// ==========================================
// PAYMENT TOGGLE
// ==========================================

function togglePayment(method) {

    const codBox =
        document.getElementById("codBox");

    const upiBox =
        document.getElementById("upiBox");


    if (method === "UPI") {

        upiBox.style.display = "block";

        codBox.style.display = "none";

    } else {

        upiBox.style.display = "none";

        codBox.style.display = "flex";

    }

}

</script>

</body>

</html>