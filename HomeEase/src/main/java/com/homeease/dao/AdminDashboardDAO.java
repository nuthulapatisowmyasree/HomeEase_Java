package com.homeease.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.homeease.util.DBConnection;

public class AdminDashboardDAO {

    // ==========================================
    // TOTAL USERS
    // ==========================================
    public int getTotalUsers() {

        int count = 0;

        String sql = "SELECT COUNT(*) FROM users";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }


    // ==========================================
    // TOTAL SERVICES
    // ==========================================
    public int getTotalServices() {

        int count = 0;

        String sql = "SELECT COUNT(*) FROM services";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }


    // ==========================================
    // TOTAL BOOKINGS
    // ==========================================
    public int getTotalBookings() {

        int count = 0;

        String sql = "SELECT COUNT(*) FROM bookings";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }


    // ==========================================
    // PENDING BOOKINGS
    // ==========================================
    public int getPendingBookings() {

        int count = 0;

        String sql =
                "SELECT COUNT(*) FROM bookings " +
                "WHERE status = 'PENDING'";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }


    // ==========================================
    // RECENT BOOKINGS
    // ==========================================
    public List<AdminBooking> getRecentBookings() {

        List<AdminBooking> bookings = new ArrayList<>();

        String sql =
                "SELECT " +
                "b.booking_id, " +
                "u.full_name AS user_name, " +
                "s.service_name, " +
                "b.booking_date, " +
                "b.booking_time, " +
                "b.status " +
                "FROM bookings b " +
                "JOIN users u " +
                "ON b.user_id = u.user_id " +
                "JOIN services s " +
                "ON b.service_id = s.service_id " +
                "ORDER BY b.booking_id DESC " +
                "LIMIT 10";

        try {

            Connection connection = DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                AdminBooking booking = new AdminBooking();

                booking.setBookingId(
                        rs.getInt("booking_id")
                );

                booking.setUserName(
                        rs.getString("user_name")
                );

                booking.setServiceName(
                        rs.getString("service_name")
                );

                booking.setBookingDate(
                        rs.getDate("booking_date")
                );

                booking.setBookingTime(
                        rs.getTime("booking_time")
                );

                booking.setStatus(
                        rs.getString("status")
                );

                bookings.add(booking);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {

            System.out.println(
                    "ERROR IN getRecentBookings():"
            );

            e.printStackTrace();
        }

        return bookings;
    }


    // ==========================================
    // INNER CLASS - ADMIN BOOKING
    // ==========================================
    public static class AdminBooking {

        private int bookingId;
        private String userName;
        private String serviceName;
        private java.sql.Date bookingDate;
        private java.sql.Time bookingTime;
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
        // USER NAME
        // ==========================================
        public String getUserName() {
            return userName;
        }

        public void setUserName(String userName) {
            this.userName = userName;
        }


        // ==========================================
        // SERVICE NAME
        // ==========================================
        public String getServiceName() {
            return serviceName;
        }

        public void setServiceName(String serviceName) {
            this.serviceName = serviceName;
        }


        // ==========================================
        // BOOKING DATE
        // ==========================================
        public java.sql.Date getBookingDate() {
            return bookingDate;
        }

        public void setBookingDate(
                java.sql.Date bookingDate) {

            this.bookingDate = bookingDate;
        }


        // ==========================================
        // BOOKING TIME
        // ==========================================
        public java.sql.Time getBookingTime() {
            return bookingTime;
        }

        public void setBookingTime(
                java.sql.Time bookingTime) {

            this.bookingTime = bookingTime;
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