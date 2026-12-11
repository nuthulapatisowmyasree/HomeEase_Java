package com.homeease.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.homeease.util.DBConnection;

@WebServlet("/admin-services")
public class AdminServicesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // =====================================================
    // GET - DISPLAY ALL SERVICES
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // -------------------------------------------------
        // CHECK ADMIN LOGIN
        // -------------------------------------------------

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInAdmin") == null) {

            response.sendRedirect("admin-login.jsp");
            return;
        }

        // -------------------------------------------------
        // CREATE SERVICE LIST
        // -------------------------------------------------

        List<AdminService> services = new ArrayList<>();

        String sql =
                "SELECT service_id, service_name, " +
                "description, price " +
                "FROM services " +
                "ORDER BY service_id ASC";

        // -------------------------------------------------
        // DATABASE
        // -------------------------------------------------

        try (
            Connection connection = DBConnection.getConnection();
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                AdminService service = new AdminService();

                service.setServiceId(
                        rs.getInt("service_id")
                );

                service.setServiceName(
                        rs.getString("service_name")
                );

                service.setDescription(
                        rs.getString("description")
                );

                service.setPrice(
                        rs.getDouble("price")
                );

                services.add(service);
            }

        } catch (Exception e) {

            e.printStackTrace();

            // Send error information to JSP
            request.setAttribute(
                    "serviceError",
                    "Unable to load services from database."
            );
        }

        // -------------------------------------------------
        // SEND SERVICES TO JSP
        // -------------------------------------------------

        request.setAttribute(
                "services",
                services
        );

        // -------------------------------------------------
        // OPEN ADMIN SERVICES PAGE
        // -------------------------------------------------

        request.getRequestDispatcher(
                "/admin-services.jsp"
        ).forward(request, response);
    }


    // =====================================================
    // ADMIN SERVICE MODEL
    // =====================================================

    public static class AdminService {

        private int serviceId;

        private String serviceName;

        private String description;

        private double price;


        // -------------------------------------------------
        // SERVICE ID
        // -------------------------------------------------

        public int getServiceId() {

            return serviceId;
        }

        public void setServiceId(int serviceId) {

            this.serviceId = serviceId;
        }


        // -------------------------------------------------
        // SERVICE NAME
        // -------------------------------------------------

        public String getServiceName() {

            return serviceName;
        }

        public void setServiceName(
                String serviceName) {

            this.serviceName = serviceName;
        }


        // -------------------------------------------------
        // DESCRIPTION
        // -------------------------------------------------

        public String getDescription() {

            return description;
        }

        public void setDescription(
                String description) {

            this.description = description;
        }


        // -------------------------------------------------
        // PRICE
        // -------------------------------------------------

        public double getPrice() {

            return price;
        }

        public void setPrice(double price) {

            this.price = price;
        }
    }
}