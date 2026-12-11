<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Create Account | HomeEase</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

    <!-- NAVBAR -->

    <nav class="navbar">

        <a href="index.jsp" class="logo">
            Home<span>Ease</span>
        </a>

        <ul class="nav-links">

            <li>
                <a href="index.jsp">Home</a>
            </li>

            <li>
                <a href="services.jsp">Services</a>
            </li>

            <li>
                <a href="login.jsp">Login</a>
            </li>

        </ul>

    </nav>


    <!-- REGISTER SECTION -->

    <section class="auth-page">

        <div class="auth-container">

            <!-- LEFT SIDE -->

            <div class="auth-info">

                <h1>
                    Your Home.<br>
                    Our Care.
                </h1>

                <p>
                    Welcome to HomeEase — your trusted platform
                    for reliable and professional home services.
                </p>

                <ul class="auth-features">

                    <li>✓ Trusted service professionals</li>

                    <li>✓ Easy and secure booking</li>

                    <li>✓ Transparent pricing</li>

                    <li>✓ Quality home services</li>

                </ul>

            </div>


            <!-- RIGHT SIDE -->

            <div class="auth-form">

                <h2>Create Account</h2>

                <p class="auth-subtitle">
                    Join HomeEase and book services easily.
                </p>


                <% if ("failed".equals(request.getParameter("error"))) { %>

                    <div class="alert alert-error">
                        Registration failed. Please try again.
                    </div>

                <% } %>


                <form action="register"
                      method="post">


                    <div class="form-group">

                        <label for="fullName">
                            Full Name
                        </label>

                        <input
                            type="text"
                            id="fullName"
                            name="fullName"
                            placeholder="Enter your full name"
                            required>

                    </div>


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

                        <label for="phone">
                            Phone Number
                        </label>

                        <input
                            type="tel"
                            id="phone"
                            name="phone"
                            placeholder="Enter your phone number"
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
                            placeholder="Create a password"
                            required>

                    </div>


                    <button
                        type="submit"
                        class="btn btn-primary">

                        Create Account

                    </button>

                </form>


                <div class="auth-bottom">

                    Already have an account?

                    <a href="login.jsp">
                        Login
                    </a>

                </div>

            </div>

        </div>

    </section>

</body>
</html>