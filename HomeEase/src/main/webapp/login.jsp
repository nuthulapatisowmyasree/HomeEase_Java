<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Login | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <a href="index.jsp"
       class="logo">

        Home<span>Ease</span>

    </a>


    <ul class="nav-links">

        <li>
            <a href="index.jsp">
                Home
            </a>
        </li>

        <li>
            <a href="services.jsp">
                Services
            </a>
        </li>
        
        <li>
            <a href="register.jsp">
                Register
            </a>
        </li>

    </ul>

</nav>


<!-- ================= LOGIN ================= -->

<section class="auth-page">


    <div class="auth-container">


        <!-- LEFT PANEL -->

        <div class="auth-info">

            <h1>
                Welcome<br>
                Back!
            </h1>


            <p>

                Login to your HomeEase account
                and manage your home services
                with ease.

            </p>


            <ul class=
            "auth-features">

                <li>
                    ✓ Book professional services
                </li>

                <li>
                    ✓ Manage your bookings
                </li>

                <li>
                    ✓ Track service status
                </li>

                <li>
                    ✓ Manage your profile
                </li>

            </ul>

        </div>


        <!-- RIGHT PANEL -->

        <div class="auth-form">


            <h2>
                Welcome Back
            </h2>


            <p class="auth-subtitle">

                Login to continue to HomeEase.

            </p>

<% if ("success".equals(
        request.getParameter("logout"))) { %>

    <div class="alert alert-success">

        ✓ You have been logged out successfully.

    </div>

<% } %>
            <!-- REGISTRATION SUCCESS -->

            <% if ("registered".equals(
                    request.getParameter("success"))) { %>


                <div class="alert alert-success">

                    ✓ Registration successful!
                    Please login to continue.

                </div>


            <% } %>


            <!-- INVALID LOGIN -->

            <% if ("invalid".equals(
                    request.getParameter("error"))) { %>


                <div class="alert alert-error">

                    ✕ Invalid email or password.
                    Please try again.

                </div>


            <% } %>


            <!-- EMPTY FIELDS -->

            <% if ("empty".equals(
                    request.getParameter("error"))) { %>


                <div class="alert alert-error">

                    ✕ Please enter email and password.

                </div>


            <% } %>


            <!-- LOGIN FORM -->

            <form action="login"
                  method="post">


                <div class="form-group">

                    <label for="email">
                        Email Address
                    </label>


                    <input
                        type="email"
                        id="email"
                        name="email"
                        placeholder="Enter your email"
                        required>

                </div>
                <div class="form-group">
                    <label for="password">
                        Password
                    </label>
                    <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter your password"
                        required>
                </div>
                <button
                    type="submit"
                    class="btn btn-primary">
                    Login to HomeEase
                </button>
            </form>
            <div class="auth-bottom">
                Don't have an account?
                <a href="register.jsp">
                    Create Account
                </a>
            </div>
        </div>
    </div>
</section>
</body>
</html>