package com.homeease.model;

import java.sql.Date;
import java.sql.Time;

public class Booking {

    private int bookingId;
    private int userId;
    private int serviceId;

    private String serviceName;
    private double price;

    private Date bookingDate;
    private Time bookingTime;

    private String address;
    private String city;
    private String pincode;
    private String problemDescription;

    private String paymentMethod;
    private String paymentStatus;
    private String transactionId;

    private String status;


    // ==========================================
    // CONSTRUCTOR
    // ==========================================

    public Booking() {
    }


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
    // SERVICE NAME
    // ==========================================

    public String getServiceName() {
        return serviceName;
    }

    public void setServiceName(String serviceName) {
        this.serviceName = serviceName;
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
    // BOOKING DATE
    // ==========================================

    public Date getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(Date bookingDate) {
        this.bookingDate = bookingDate;
    }


    // ==========================================
    // BOOKING TIME
    // ==========================================

    public Time getBookingTime() {
        return bookingTime;
    }

    public void setBookingTime(Time bookingTime) {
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

    public void setProblemDescription(String problemDescription) {
        this.problemDescription = problemDescription;
    }


    // ==========================================
    // PAYMENT METHOD
    // ==========================================

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }


    // ==========================================
    // PAYMENT STATUS
    // ==========================================

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }


    // ==========================================
    // TRANSACTION ID
    // ==========================================

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }


    // ==========================================
    // BOOKING STATUS
    // ==========================================

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}