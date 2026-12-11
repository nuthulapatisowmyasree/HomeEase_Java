<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // ==========================================
    // CHECK LOGIN
    // ==========================================

    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ==========================================
    // GET PAYMENT INFORMATION
    // ==========================================

    Boolean paymentSuccess =
            (Boolean) session.getAttribute("paymentSuccess");

    String paymentMethod =
            (String) session.getAttribute("paymentMethod");

    String transactionId =
            (String) session.getAttribute("transactionId");

    // ==========================================
    // CHECK PAYMENT SESSION
    // ==========================================

    if (paymentSuccess == null || !paymentSuccess) {
        response.sendRedirect("services");
        return;
    }

    if (paymentMethod == null) {
        paymentMethod = "COD";
    }

    if (transactionId == null) {
        transactionId = "Not applicable";
    }

%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Booking Confirmed | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

    <style>

        /* ==========================================
           PAGE
           ========================================== */

        .success-page {

            min-height: calc(100vh - 70px);

            display: flex;

            align-items: center;

            justify-content: center;

            padding: 50px 20px;

            background:
                linear-gradient(
                    135deg,
                    #f5f7ff,
                    #eef2ff
                );

        }


        /* ==========================================
           SUCCESS CARD
           ========================================== */

        .success-card {

            width: 100%;

            max-width: 720px;

            background: white;

            border-radius: 28px;

            padding: 45px;

            text-align: center;

            box-shadow:
                0 25px 70px
                rgba(30, 35, 90, 0.14);

            border:
                1px solid #eceef7;

        }


        /* ==========================================
           SUCCESS ICON
           ========================================== */

        .success-icon {

            width: 90px;

            height: 90px;

            margin: 0 auto 22px;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            background: #eaf9f0;

            color: #20a45b;

            font-size: 46px;

            font-weight: 800;

            box-shadow:
                0 12px 30px
                rgba(32,164,91,0.15);

        }


        /* ==========================================
           TEXT
           ========================================== */

        .success-badge {

            display: inline-block;

            padding: 7px 14px;

            border-radius: 30px;

            background: #eef0ff;

            color: #4f46e5;

            font-size: 11px;

            font-weight: 800;

            letter-spacing: 1px;

        }


        .success-card h1 {

            margin: 18px 0 10px;

            color: #171b38;

            font-size: 36px;

        }


        .success-card > p {

            color: #74798d;

            font-size: 15px;

            line-height: 1.7;

            margin-bottom: 30px;

        }


        /* ==========================================
           PAYMENT STATUS
           ========================================== */

        .payment-status-box {

            padding: 20px;

            border-radius: 18px;

            background: #f7f8fc;

            border:
                1px solid #e7e9f2;

            margin-bottom: 25px;

        }


        .payment-status-title {

            color: #777c91;

            font-size: 12px;

            font-weight: 700;

            letter-spacing: 0.7px;

            margin-bottom: 8px;

        }


        .payment-status {

            font-size: 20px;

            font-weight: 800;

            color: #1f9d58;

        }


        /* ==========================================
           DETAILS
           ========================================== */

        .success-details {

            text-align: left;

            border:
                1px solid #e5e7ef;

            border-radius: 18px;

            overflow: hidden;

            margin-bottom: 28px;

        }


        .success-row {

            display: flex;

            justify-content: space-between;

            align-items: center;

            gap: 20px;

            padding: 15px 18px;

            border-bottom:
                1px solid #eef0f5;

        }


        .success-row:last-child {

            border-bottom: none;

        }


        .success-row span {

            color: #777c91;

            font-size: 13px;

        }


        .success-row strong {

            color: #22263f;

            font-size: 14px;

            text-align: right;

        }


        .upi-transaction {

            color: #4f46e5 !important;

            word-break: break-all;

        }


        /* ==========================================
           BUTTONS
           ========================================== */

        .success-actions {

            display: flex;

            gap: 12px;

        }


        .success-btn {

            flex: 1;

            padding: 15px;

            border-radius: 13px;

            text-decoration: none;

            font-size: 14px;

            font-weight: 800;

            display: flex;

            align-items: center;

            justify-content: center;

            transition: 0.2s;

        }


        .success-btn-primary {

            color: white;

            background:
                linear-gradient(
                    135deg,
                    #4f46e5,
                    #6366f1
                );

            box-shadow:
                0 10px 25px
                rgba(79,70,229,0.22);

        }


        .success-btn-primary:hover {

            transform: translateY(-2px);

            box-shadow:
                0 15px 30px
                rgba(79,70,229,0.28);

        }


        .success-btn-secondary {

            color: #3f4359;

            background: white;

            border:
                1px solid #dfe1eb;

        }


        .success-btn-secondary:hover {

            background: #f7f8fb;

        }


        /* ==========================================
           FOOTER NOTE
           ========================================== */

        .success-note {

            margin-top: 25px;

            color: #8a8ea0;

            font-size: 12px;

            line-height: 1.6;

        }


        /* ==========================================
           RESPONSIVE
           ========================================== */

        @media (max-width: 600px) {

            .success-card {

                padding: 30px 20px;

            }

            .success-card h1 {

                font-size: 29px;

            }

            .success-actions {

                flex-direction: column;

            }

            .success-row {

                align-items: flex-start;

                flex-direction: column;

                gap: 5px;

            }

            .success-row strong {

                text-align: left;

            }

        }

    </style>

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
     SUCCESS PAGE
     ========================================== -->

<section class="success-page">


    <div class="success-card">


        <!-- SUCCESS ICON -->

        <div class="success-icon">

            ✓

        </div>


        <span class="success-badge">

            HOMEEASE BOOKING

        </span>


        <h1>

            Booking Confirmed! 🎉

        </h1>


        <p>

            Your HomeEase service booking has been
            successfully placed. Our team will take
            care of the rest.

        </p>


        <!-- ======================================
             PAYMENT STATUS
             ====================================== -->

        <div class="payment-status-box">

            <div class="payment-status-title">

                PAYMENT STATUS

            </div>


            <div class="payment-status">

                <%
                    if ("UPI".equalsIgnoreCase(paymentMethod)) {
                %>

                    ✓ Payment Submitted

                <%
                    } else {
                %>

                    ✓ Cash on Delivery Selected

                <%
                    }
                %>

            </div>

        </div>


        <!-- ======================================
             BOOKING DETAILS
             ====================================== -->

        <div class="success-details">


            <div class="success-row">

                <span>
                    Payment Method
                </span>

                <strong>
                    <%= paymentMethod %>
                </strong>

            </div>


            <%
                if ("UPI".equalsIgnoreCase(paymentMethod)) {
            %>

            <div class="success-row">

                <span>
                    Transaction ID
                </span>

                <strong class="upi-transaction">
                    <%= transactionId %>
                </strong>

            </div>

            <%
                }
            %>


            <div class="success-row">

                <span>
                    Booking Status
                </span>

                <strong>
                    CONFIRMED
                </strong>

            </div>


            <div class="success-row">

                <span>
                    Service
                </span>

                <strong>
                    HomeEase Service
                </strong>

            </div>

        </div>


        <!-- ======================================
             ACTION BUTTONS
             ====================================== -->

        <div class="success-actions">


            <a href="my-bookings"
               class="success-btn success-btn-primary">

                📋 View My Bookings

            </a>


            <a href="dashboard"
               class="success-btn success-btn-secondary">

                ← Dashboard

            </a>


        </div>


        <div class="success-note">

            <%
                if ("UPI".equalsIgnoreCase(paymentMethod)) {
            %>

                Your transaction details have been
                recorded. Please keep your transaction
                ID for future reference.

            <%
                } else {
            %>

                You can pay the service professional
                after the service is completed.

            <%
                }
            %>

        </div>


    </div>

</section>


</body>

</html>