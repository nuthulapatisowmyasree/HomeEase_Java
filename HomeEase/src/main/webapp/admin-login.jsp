<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin Login | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body class="admin-login-body">

<div class="admin-login-wrapper">

    <div class="admin-login-card">

        <div class="admin-logo">
            Home<span>Ease</span>
        </div>

        <div class="admin-badge">
            ADMIN PORTAL
        </div>

        <h1>
            Welcome Back
        </h1>

        <p class="admin-login-subtitle">
            Sign in to manage your HomeEase platform.
        </p>


        <% if ("invalid".equals(
                request.getParameter("error"))) { %>

            <div class="admin-error">
                Invalid email or password.
            </div>

        <% } %>


        <form action="admin-login"
              method="post">

            <div class="form-group">

                <label>
                    Email Address
                </label>

                <input
                    type="email"
                    name="email"
                    placeholder="Enter admin email"
                    required>

            </div>


            <div class="form-group">

                <label>
                    Password
                </label>

                <input
                    type="password"
                    name="password"
                    placeholder="Enter password"
                    required>

            </div>


            <button
                type="submit"
                class="admin-login-btn">

                Sign In to Admin Panel

            </button>

        </form>


        <a href="login.jsp"
           class="back-user-login">

            ← Back to Customer Login

        </a>

    </div>

</div>

</body>

</html>