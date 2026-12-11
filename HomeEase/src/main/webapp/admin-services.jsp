<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.homeease.controller.AdminServicesServlet.AdminService" %>

<%
    // =====================================================
    // ADMIN LOGIN CHECK
    // =====================================================

    if (session.getAttribute("loggedInAdmin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    // =====================================================
    // GET SERVICES
    // =====================================================

    List<AdminService> services =
        (List<AdminService>) request.getAttribute("services");

    String serviceError =
        (String) request.getAttribute("serviceError");
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Services | HomeEase</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>


<body class="admin-body">


<!-- =====================================================
     NAVBAR
     ===================================================== -->

<nav class="admin-navbar">

    <div class="admin-brand">

        Home<span>Ease</span>

        <small>ADMIN</small>

    </div>


    <div class="admin-nav-right">

        <a href="admin-dashboard"
           class="admin-back">

            ← Dashboard

        </a>
        <a href="admin-logout"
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


        <!-- DASHBOARD -->

        <a href="admin-dashboard"
           class="sidebar-link">

            <span>▦</span>

            Dashboard

        </a>


        <!-- USERS -->

        <a href="admin-users"
           class="sidebar-link">

            <span>👥</span>

            Users

        </a>


        <!-- SERVICES -->

        <a href="admin-services"
           class="sidebar-link active">

            <span>🛠️</span>

            Services

        </a>


        <!-- BOOKINGS -->

        <a href="admin-bookings"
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

            <div>

                <span class="admin-label">

                    HOMEEASE MANAGEMENT

                </span>


                <h1>

                    Manage Services

                </h1>


                <p>

                    Add, view, edit and manage all
                    home services available on HomeEase.

                </p>

            </div>

        </div>



        <!-- =================================================
             ADD SERVICE PANEL
             ================================================= -->

        <section class="service-add-panel">


            <div class="service-add-header">

                <div>

                    <span class="admin-label">

                        SERVICE MANAGEMENT

                    </span>


                    <h2>

                        Add New Service

                    </h2>


                    <p>

                        Create a new service for customers.

                    </p>

                </div>

            </div>



            <!-- ADD SERVICE FORM -->

            <form action="admin-add-service"
                  method="post"
                  class="service-form">


                <!-- SERVICE NAME -->

                <div class="service-form-group">

                    <label>

                        Service Name

                    </label>

                    <input
                        type="text"
                        name="serviceName"
                        placeholder="Example: AC Repair"
                        required>

                </div>



                <!-- PRICE -->

                <div class="service-form-group">

                    <label>

                        Price

                    </label>

                    <input
                        type="number"
                        name="price"
                        placeholder="Example: 499"
                        min="0"
                        step="0.01"
                        required>

                </div>



                <!-- DESCRIPTION -->

                <div class="service-form-group full-width">

                    <label>

                        Description

                    </label>

                    <textarea
                        name="description"
                        placeholder="Enter service description..."
                        rows="4"></textarea>

                </div>



                <!-- SUBMIT -->

                <div class="service-form-actions">

                    <button
                        type="submit"
                        class="add-service-btn">

                        + Add Service

                    </button>

                </div>

            </form>

        </section>



        <!-- =================================================
             SERVICE LIST
             ================================================= -->

        <section class="admin-section">


            <!-- HEADER -->

            <div class="admin-section-header">

                <div>

                    <span class="admin-label">

                        SERVICES

                    </span>


                    <h2>

                        Available Services

                    </h2>

                </div>


                <span class="record-count">

                    <%= services == null ? 0 : services.size() %>

                    Services

                </span>

            </div>



            <!-- =================================================
                 DATABASE ERROR
                 ================================================= -->

            <%

                if (serviceError != null) {

            %>

                <div class="admin-empty">

                    <div>⚠️</div>

                    <h2>

                        Unable to load services

                    </h2>

                    <p>

                        <%= serviceError %>

                    </p>

                </div>

            <%

                }

            %>



            <!-- =================================================
                 SERVICE TABLE
                 ================================================= -->

            <div class="admin-table-wrapper">

                <table class="admin-table">


                    <thead>

                        <tr>

                            <th>ID</th>

                            <th>SERVICE</th>

                            <th>DESCRIPTION</th>

                            <th>PRICE</th>

                            <th>ACTION</th>

                        </tr>

                    </thead>



                    <tbody>


                    <%

                        if (services == null ||
                            services.isEmpty()) {

                    %>


                        <tr>

                            <td colspan="5"
                                class="no-data">

                                🛠️ No services found.

                            </td>

                        </tr>


                    <%

                        } else {

                            for (AdminService service :
                                 services) {

                    %>


                        <tr>


                            <!-- SERVICE ID -->

                            <td>

                                <strong>

                                    #<%= service.getServiceId() %>

                                </strong>

                            </td>



                            <!-- SERVICE NAME -->

                            <td>

                                <strong>

                                    <%= service.getServiceName() %>

                                </strong>

                            </td>



                            <!-- DESCRIPTION -->

                            <td>

                                <%

                                    String description =
                                        service.getDescription();

                                    if (description == null ||
                                        description.trim().isEmpty()) {

                                %>

                                    <span class="no-description">

                                        No description available

                                    </span>

                                <%

                                    } else {

                                %>

                                    <%= description %>

                                <%

                                    }

                                %>

                            </td>



                            <!-- PRICE -->

                            <td>

                                <strong class="service-price">

                                    ₹<%= String.format(
                                        "%.0f",
                                        service.getPrice()
                                    ) %>

                                </strong>

                            </td>



                            <!-- ACTIONS -->

                         <td>
    <div class="service-actions">

        <!-- EDIT SERVICE -->
       <a href="<%= request.getContextPath() %>/admin-edit-service?id=<%= service.getServiceId() %>"
   class="edit-service-btn">
    ✏ Edit
</a>

        <!-- DELETE SERVICE -->
        <form action="admin-delete-service"
              method="post"
              style="display:inline;"
              onsubmit="return confirm('Are you sure you want to delete this service?');">

            <input type="hidden"
                   name="serviceId"
                   value="<%= service.getServiceId() %>">

            <button type="submit"
                    class="delete-service-btn">
                🗑 Delete
            </button>

        </form>

    </div>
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



        <!-- =================================================
             SERVICE OVERVIEW
             ================================================= -->

        <section class="quick-actions">


            <div>

                <span class="admin-label">

                    SERVICE OVERVIEW

                </span>


                <h2>

                    HomeEase Services

                </h2>

            </div>



            <div class="quick-action-grid">


                <!-- TOTAL SERVICES -->

                <div class="quick-action">

                    <span>🛠️</span>

                    <div>

                        <strong>

                            Total Services

                        </strong>

                        <small>

                            <%= services == null
                                ? 0
                                : services.size() %>

                            services available

                        </small>

                    </div>

                </div>



                <!-- BOOKINGS -->

                <a href="admin-bookings"
                   class="quick-action">

                    <span>📋</span>

                    <div>

                        <strong>

                            Manage Bookings

                        </strong>

                        <small>

                            View customer bookings

                        </small>

                    </div>

                </a>



                <!-- USERS -->

                <a href="admin-users"
                   class="quick-action">

                    <span>👥</span>

                    <div>

                        <strong>

                            Manage Users

                        </strong>

                        <small>

                            View registered customers

                        </small>

                    </div>

                </a>

            </div>

        </section>


    </main>

</div>


</body>

</html>