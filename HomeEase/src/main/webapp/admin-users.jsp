<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.homeease.controller.AdminUsersServlet.AdminUser" %>

<%
    if (session.getAttribute("loggedInAdmin") == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );

        return;
    }

    List<AdminUser> users =
        (List<AdminUser>) request.getAttribute("users");

    String search =
        (String) request.getAttribute("search");

    if (search == null) {
        search = "";
    }

    int totalUsers =
        users == null ? 0 : users.size();
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Users | HomeEase</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">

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

        <a href="<%= request.getContextPath() %>/admin-dashboard"
           class="admin-back">

            Dashboard

        </a>


        <a href="<%= request.getContextPath() %>/admin-logout"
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


        <a href="<%= request.getContextPath() %>/admin-dashboard"
           class="sidebar-link">

            <span>▦</span>

            Dashboard

        </a>


        <a href="<%= request.getContextPath() %>/admin-users"
           class="sidebar-link active">

            <span>👥</span>

            Users

        </a>


        <a href="<%= request.getContextPath() %>/admin-services"
           class="sidebar-link">

            <span>🛠️</span>

            Services

        </a>


        <a href="<%= request.getContextPath() %>/admin-bookings"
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

            <span class="admin-label">

                HOMEEASE MANAGEMENT

            </span>


            <h1>

                Manage Users

            </h1>


            <p>

                View and manage registered HomeEase customers.

            </p>

        </div>



        <!-- =================================================
             USERS SECTION
             ================================================= -->

        <section class="admin-section">


            <!-- SECTION HEADER -->

            <div class="admin-section-header">

                <div>

                    <span class="admin-label">

                        CUSTOMERS

                    </span>


                    <h2>

                        Registered Users

                    </h2>

                </div>


                <span class="record-count">

                    <%= totalUsers %> users

                </span>

            </div>



            <!-- =================================================
                 SEARCH
                 ================================================= -->

            <div class="admin-user-toolbar">

                <form
                    action="<%= request.getContextPath() %>/admin-users"
                    method="get"
                    class="admin-search-form">

                    <div class="admin-search-box">

                        <span class="search-icon">
                            🔍
                        </span>

                        <input
                            type="text"
                            name="search"
                            value="<%= search %>"
                            placeholder="Search by name, email or phone...">

                    </div>


                    <button
                        type="submit"
                        class="admin-search-btn">

                        Search

                    </button>


                    <% if (!search.isEmpty()) { %>

                        <a
                            href="<%= request.getContextPath() %>/admin-users"
                            class="admin-clear-btn">

                            Clear

                        </a>

                    <% } %>

                </form>

            </div>



            <!-- =================================================
                 USER TABLE
                 ================================================= -->

            <div class="admin-table-wrapper">

                <table class="admin-table">


                    <thead>

                        <tr>

                            <th>ID</th>

                            <th>CUSTOMER</th>

                            <th>EMAIL</th>

                            <th>PHONE</th>

                            <th>ROLE</th>

                            <th>ACCOUNT</th>

                        </tr>

                    </thead>


                    <tbody>


                    <%

                        if (users == null ||
                            users.isEmpty()) {

                    %>


                        <tr>

                            <td
                                colspan="6"
                                class="no-data">

                                <div class="admin-no-users">

                                    <div class="no-users-icon">
                                        👥
                                    </div>

                                    <h3>
                                        No users found
                                    </h3>

                                    <p>
                                        No registered users match your search.
                                    </p>

                                </div>

                            </td>

                        </tr>


                    <%

                        } else {

                            for (AdminUser user : users) {

                                String role =
                                    user.getRole();

                                if (role == null ||
                                    role.trim().isEmpty()) {

                                    role = "USER";
                                }

                                String roleClass =
                                    "ADMIN".equalsIgnoreCase(role)
                                    ? "user-role-admin"
                                    : "user-role-user";

                    %>


                        <tr>


                            <!-- USER ID -->

                            <td>

                                <span class="user-id">

                                    #<%= user.getUserId() %>

                                </span>

                            </td>



                            <!-- CUSTOMER -->

                            <td>

                                <div class="admin-user-name">

                                    <div class="user-avatar">

                                        <%= user.getName() != null &&
                                            !user.getName().isEmpty()
                                            ? user.getName()
                                                .substring(0, 1)
                                                .toUpperCase()
                                            : "U" %>

                                    </div>


                                    <div>

                                        <strong>

                                            <%= user.getName() == null
                                                ? "Unknown User"
                                                : user.getName() %>

                                        </strong>

                                    </div>

                                </div>

                            </td>



                            <!-- EMAIL -->

                            <td>

                                <span class="user-email">

                                    <%= user.getEmail() == null
                                        ? "-"
                                        : user.getEmail() %>

                                </span>

                            </td>



                            <!-- PHONE -->

                            <td>

                                <span class="user-phone">

                                    <%= user.getPhone() == null ||
                                        user.getPhone().trim().isEmpty()
                                        ? "Not provided"
                                        : user.getPhone() %>

                                </span>

                            </td>



                            <!-- ROLE -->

                            <td>

                                <span class="<%= roleClass %>">

                                    <%= role %>

                                </span>

                            </td>



                            <!-- ACCOUNT -->

                            <td>

                                <span class="user-active-badge">

                                    ● Active

                                </span>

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


    </main>

</div>


</body>

</html>