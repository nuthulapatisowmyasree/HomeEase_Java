<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // ==========================================
    // ADMIN LOGIN CHECK
    // ==========================================

    if (session.getAttribute("loggedInAdmin") == null) {

        response.sendRedirect("admin-login.jsp");
        return;
    }

    // ==========================================
    // GET SERVICE DATA
    // ==========================================

    Integer serviceId =
            (Integer) request.getAttribute("serviceId");

    String serviceName =
            (String) request.getAttribute("serviceName");

    String description =
            (String) request.getAttribute("description");

    Double price =
            (Double) request.getAttribute("price");

    String error =
            (String) request.getAttribute("error");

    // ==========================================
    // CHECK SERVICE
    // ==========================================

    if (serviceId == null) {

        response.sendRedirect("admin-services");
        return;
    }

%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Service | HomeEase</title>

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

        <a href="admin-services"
           class="admin-back">

            ← Services

        </a>


        <a href="admin-logout"
           class="admin-logout">

            Logout

        </a>

    </div>

</nav>



<!-- =====================================================
     LAYOUT
     ===================================================== -->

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



    <!-- =================================================
         MAIN CONTENT
         ================================================= -->

    <main class="admin-main">


        <!-- PAGE HEADER -->

        <div class="admin-page-header">

            <span class="admin-label">

                SERVICE MANAGEMENT

            </span>

            <h1>

                Edit Service

            </h1>

            <p>

                Update the details of this HomeEase service.

            </p>

        </div>



        <!-- =================================================
             ERROR
             ================================================= -->

        <% if (error != null) { %>

            <div class="admin-empty">

                <div>⚠️</div>

                <h2>

                    Something went wrong

                </h2>

                <p>

                    <%= error %>

                </p>

            </div>

        <% } %>



        <!-- =================================================
             EDIT SERVICE CARD
             ================================================= -->

        <section class="service-add-panel edit-service-panel">


            <div class="service-add-header">

                <div>

                    <span class="admin-label">

                        SERVICE #<%= serviceId %>

                    </span>

                    <h2>

                        Update Service Information

                    </h2>

                    <p>

                        Modify the service name, price and description.

                    </p>

                </div>

            </div>



            <!-- =================================================
                 EDIT FORM
                 ================================================= -->

            <form action="admin-update-service"
                  method="post"
                  class="service-form">


                <!-- SERVICE ID -->

                <input type="hidden"
                       name="serviceId"
                       value="<%= serviceId %>">


                <!-- SERVICE NAME -->

                <div class="service-form-group">

                    <label>

                        Service Name

                    </label>

                    <input
                        type="text"
                        name="serviceName"
                        value="<%= serviceName != null ? serviceName : "" %>"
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
                        value="<%= price != null ? price : "" %>"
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
                        rows="5"><%= description != null ? description : "" %></textarea>

                </div>



                <!-- BUTTONS -->

                <div class="service-form-actions">

                    <a href="admin-services"
                       class="cancel-service-btn">

                        ← Cancel

                    </a>


                    <button
                        type="submit"
                        class="add-service-btn">

                        ✓ Update Service

                    </button>

                </div>


            </form>

        </section>



    </main>

</div>


</body>

</html>