package com.homeease.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.homeease.model.Booking;
import com.homeease.util.DBConnection;

public class BookingDAO {


    // ==========================================
    // CREATE BOOKING
    // ==========================================

    public boolean createBooking(Booking booking) {

        String sql =
                "INSERT INTO bookings " +
                "(user_id, service_id, booking_date, booking_time, " +
                "address, city, pincode, problem_description, " +
                "payment_method, payment_status, transaction_id, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    booking.getUserId()
            );

            ps.setInt(
                    2,
                    booking.getServiceId()
            );

            ps.setDate(
                    3,
                    booking.getBookingDate()
            );

            ps.setTime(
                    4,
                    booking.getBookingTime()
            );

            ps.setString(
                    5,
                    booking.getAddress()
            );

            ps.setString(
                    6,
                    booking.getCity()
            );

            ps.setString(
                    7,
                    booking.getPincode()
            );

            ps.setString(
                    8,
                    booking.getProblemDescription()
            );

            ps.setString(
                    9,
                    booking.getPaymentMethod()
            );

            ps.setString(
                    10,
                    booking.getPaymentStatus()
            );

            // ==================================
            // TRANSACTION ID
            // ==================================

            if (booking.getTransactionId() == null ||
                booking.getTransactionId().trim().isEmpty()) {

                ps.setNull(
                        11,
                        java.sql.Types.VARCHAR
                );

            } else {

                ps.setString(
                        11,
                        booking.getTransactionId().trim()
                );
            }

            ps.setString(
                    12,
                    booking.getStatus()
            );


            int rowsInserted =
                    ps.executeUpdate();


            return rowsInserted > 0;


        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }


    // ==========================================
    // GET BOOKINGS FOR USER
    // ==========================================

    public List<Booking> getBookingsByUserId(int userId) {

        List<Booking> bookings =
                new ArrayList<>();


        String sql =
                "SELECT b.*, " +
                "s.service_name, s.price " +
                "FROM bookings b " +
                "JOIN services s " +
                "ON b.service_id = s.service_id " +
                "WHERE b.user_id = ? " +
                "ORDER BY b.booking_id DESC";


        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    userId
            );


            try (ResultSet rs =
                    ps.executeQuery()) {


                while (rs.next()) {

                    Booking booking =
                            new Booking();


                    booking.setBookingId(
                            rs.getInt("booking_id")
                    );


                    booking.setUserId(
                            rs.getInt("user_id")
                    );


                    booking.setServiceId(
                            rs.getInt("service_id")
                    );


                    booking.setServiceName(
                            rs.getString("service_name")
                    );


                    booking.setPrice(
                            rs.getDouble("price")
                    );


                    booking.setBookingDate(
                            rs.getDate("booking_date")
                    );


                    booking.setBookingTime(
                            rs.getTime("booking_time")
                    );


                    booking.setAddress(
                            rs.getString("address")
                    );


                    booking.setCity(
                            rs.getString("city")
                    );


                    booking.setPincode(
                            rs.getString("pincode")
                    );


                    booking.setProblemDescription(
                            rs.getString("problem_description")
                    );


                    booking.setPaymentMethod(
                            rs.getString("payment_method")
                    );


                    booking.setPaymentStatus(
                            rs.getString("payment_status")
                    );


                    booking.setTransactionId(
                            rs.getString("transaction_id")
                    );


                    booking.setStatus(
                            rs.getString("status")
                    );


                    bookings.add(
                            booking
                    );
                }
            }


        } catch (Exception e) {

            e.printStackTrace();
        }


        return bookings;
    }
 // ==========================================
 // CANCEL BOOKING
 // ==========================================

 public boolean cancelBooking(int bookingId, int userId) {

     String sql =
             "UPDATE bookings " +
             "SET status = 'CANCELLED' " +
             "WHERE booking_id = ? " +
             "AND user_id = ? " +
             "AND status IN ('PENDING', 'CONFIRMED')";

     try (
         Connection connection = DBConnection.getConnection();
         PreparedStatement ps = connection.prepareStatement(sql)
     ) {

         ps.setInt(1, bookingId);
         ps.setInt(2, userId);

         int rowsUpdated = ps.executeUpdate();

         return rowsUpdated > 0;

     } catch (Exception e) {

         e.printStackTrace();

         return false;
     }
 }
}