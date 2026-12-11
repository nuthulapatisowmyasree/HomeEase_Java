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

@WebServlet("/admin-bookings")
public class AdminBookingsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("========================================");
        System.out.println("ADMIN BOOKINGS SERVLET STARTED");
        System.out.println("========================================");

        // ==========================================
        // CHECK ADMIN LOGIN
        // ==========================================

        HttpSession session = request.getSession(false);

        if (session == null) {

            System.out.println("ADMIN SESSION = NULL");

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        // Accept either loggedInAdmin OR loggedInUser with ADMIN role
        Object admin = session.getAttribute("loggedInAdmin");
        Object loggedInUser = session.getAttribute("loggedInUser");

        boolean isAdmin = false;

        if (admin != null) {
            isAdmin = true;
        }

        if (loggedInUser != null) {

            try {

                com.homeease.model.User user =
                        (com.homeease.model.User) loggedInUser;

                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    isAdmin = true;
                }

            } catch (Exception e) {

                e.printStackTrace();
            }
        }

        if (!isAdmin) {

            System.out.println("ACCESS DENIED - NOT ADMIN");

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        System.out.println("ADMIN ACCESS VERIFIED");

        // ==========================================
        // GET ALL BOOKINGS
        // ==========================================

        List<AdminBooking> bookings =
                new ArrayList<>();

        String sql =
                "SELECT "
                + "b.booking_id, "
                + "b.user_id, "
                + "b.service_id, "
                + "b.booking_date, "
                + "b.booking_time, "
                + "b.address, "
                + "b.city, "
                + "b.pincode, "
                + "b.problem_description, "
                + "b.payment_method, "
                + "b.payment_status, "
                + "b.status, "
                + "s.service_name, "
                + "s.price, "
                + "u.full_name, "
                + "u.email, "
                + "u.phone "
                + "FROM bookings b "
                + "LEFT JOIN users u "
                + "ON b.user_id = u.user_id "
                + "LEFT JOIN services s "
                + "ON b.service_id = s.service_id "
                + "ORDER BY b.booking_id DESC";

        // ==========================================
        // DATABASE
        // ==========================================

        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery()
        ) {

            while (rs.next()) {

                AdminBooking booking =
                        new AdminBooking();

                // BOOKING
                booking.setBookingId(
                        rs.getInt("booking_id")
                );

                booking.setUserId(
                        rs.getInt("user_id")
                );

                booking.setServiceId(
                        rs.getInt("service_id")
                );

                booking.setBookingDate(
                        rs.getDate("booking_date")
                );

                booking.setBookingTime(
                        rs.getTime("booking_time")
                );

                // CUSTOMER
                booking.setUserName(
                        rs.getString("full_name")
                );

                booking.setEmail(
                        rs.getString("email")
                );

                booking.setPhone(
                        rs.getString("phone")
                );

                // SERVICE
                booking.setServiceName(
                        rs.getString("service_name")
                );

                booking.setPrice(
                        rs.getDouble("price")
                );

                // ADDRESS
                booking.setAddress(
                        rs.getString("address")
                );

                booking.setCity(
                        rs.getString("city")
                );

                booking.setPincode(
                        rs.getString("pincode")
                );

                // PROBLEM
                booking.setProblemDescription(
                        rs.getString("problem_description")
                );

                // PAYMENT
                booking.setPaymentMethod(
                        rs.getString("payment_method")
                );

                booking.setPaymentStatus(
                        rs.getString("payment_status")
                );

                // STATUS
                booking.setStatus(
                        rs.getString("status")
                );

                bookings.add(booking);

                // DEBUG
                System.out.println("----------------------------------------");
                System.out.println("BOOKING ID     = "
                        + booking.getBookingId());
                System.out.println("CUSTOMER       = "
                        + booking.getUserName());
                System.out.println("EMAIL          = "
                        + booking.getEmail());
                System.out.println("PHONE          = "
                        + booking.getPhone());
                System.out.println("SERVICE        = "
                        + booking.getServiceName());
                System.out.println("PRICE          = "
                        + booking.getPrice());
                System.out.println("DATE           = "
                        + booking.getBookingDate());
                System.out.println("TIME           = "
                        + booking.getBookingTime());
                System.out.println("CITY           = "
                        + booking.getCity());
                System.out.println("PAYMENT        = "
                        + booking.getPaymentMethod());
                System.out.println("PAYMENT STATUS = "
                        + booking.getPaymentStatus());
                System.out.println("STATUS         = "
                        + booking.getStatus());
            }

            System.out.println("----------------------------------------");
            System.out.println(
                    "TOTAL BOOKINGS = " + bookings.size()
            );
            System.out.println("========================================");

        } catch (Exception e) {

            System.out.println(
                    "ERROR WHILE FETCHING ADMIN BOOKINGS"
            );

            e.printStackTrace();
        }

        // ==========================================
        // SEND BOOKINGS TO JSP
        // ==========================================

        request.setAttribute(
                "bookings",
                bookings
        );

        request.getRequestDispatcher(
                "/admin-bookings.jsp"
        ).forward(request, response);
    }


    // =====================================================
    // ADMIN BOOKING MODEL
    // =====================================================

    public static class AdminBooking {

        private int bookingId;
        private int userId;
        private int serviceId;

        private String userName;
        private String email;
        private String phone;

        private String serviceName;

        private java.sql.Date bookingDate;
        private java.sql.Time bookingTime;

        private String address;
        private String city;
        private String pincode;

        private String problemDescription;

        private String paymentMethod;
        private String paymentStatus;

        private double price;

        private String status;


        // ==========================================
        // BOOKING ID
        // ==========================================

        public int getBookingId() {
            return bookingId;
        }

        public void setBookingId(int bookingId) {
            this.bookingId = bookingId;
        }


        // ==========================================
        // USER ID
        // ==========================================

        public int getUserId() {
            return userId;
        }

        public void setUserId(int userId) {
            this.userId = userId;
        }


        // ==========================================
        // SERVICE ID
        // ==========================================

        public int getServiceId() {
            return serviceId;
        }

        public void setServiceId(int serviceId) {
            this.serviceId = serviceId;
        }


        // ==========================================
        // CUSTOMER NAME
        // ==========================================

        public String getUserName() {
            return userName;
        }

        public void setUserName(String userName) {
            this.userName = userName;
        }


        // ==========================================
        // EMAIL
        // ==========================================

        public String getEmail() {
            return email;
        }

        public void setEmail(String email) {
            this.email = email;
        }


        // ==========================================
        // PHONE
        // ==========================================

        public String getPhone() {
            return phone;
        }

        public void setPhone(String phone) {
            this.phone = phone;
        }


        // ==========================================
        // SERVICE
        // ==========================================

        public String getServiceName() {
            return serviceName;
        }

        public void setServiceName(String serviceName) {
            this.serviceName = serviceName;
        }


        // ==========================================
        // DATE
        // ==========================================

        public java.sql.Date getBookingDate() {
            return bookingDate;
        }

        public void setBookingDate(
                java.sql.Date bookingDate) {

            this.bookingDate = bookingDate;
        }


        // ==========================================
        // TIME
        // ==========================================

        public java.sql.Time getBookingTime() {
            return bookingTime;
        }

        public void setBookingTime(
                java.sql.Time bookingTime) {

            this.bookingTime = bookingTime;
        }


        // ==========================================
        // ADDRESS
        // ==========================================

        public String getAddress() {
            return address;
        }

        public void setAddress(String address) {
            this.address = address;
        }


        // ==========================================
        // CITY
        // ==========================================

        public String getCity() {
            return city;
        }

        public void setCity(String city) {
            this.city = city;
        }


        // ==========================================
        // PINCODE
        // ==========================================

        public String getPincode() {
            return pincode;
        }

        public void setPincode(String pincode) {
            this.pincode = pincode;
        }


        // ==========================================
        // PROBLEM DESCRIPTION
        // ==========================================

        public String getProblemDescription() {
            return problemDescription;
        }

        public void setProblemDescription(
                String problemDescription) {

            this.problemDescription =
                    problemDescription;
        }


        // ==========================================
        // PAYMENT METHOD
        // ==========================================

        public String getPaymentMethod() {
            return paymentMethod;
        }

        public void setPaymentMethod(
                String paymentMethod) {

            this.paymentMethod = paymentMethod;
        }


        // ==========================================
        // PAYMENT STATUS
        // ==========================================

        public String getPaymentStatus() {
            return paymentStatus;
        }

        public void setPaymentStatus(
                String paymentStatus) {

            this.paymentStatus =
                    paymentStatus;
        }


        // ==========================================
        // PRICE
        // ==========================================

        public double getPrice() {
            return price;
        }

        public void setPrice(double price) {
            this.price = price;
        }


        // ==========================================
        // STATUS
        // ==========================================

        public String getStatus() {
            return status;
        }

        public void setStatus(String status) {
            this.status = status;
        }
    }
}