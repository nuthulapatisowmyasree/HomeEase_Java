package com.homeease.util;

import java.sql.Connection;

public class DBTest {

    public static void main(String[] args) {

        System.out.println("Starting HomeEase Database Test...");

        Connection connection = DBConnection.getConnection();

        if (connection != null) {

            System.out.println("=================================");
            System.out.println("CONNECTION SUCCESSFUL!");
            System.out.println("HomeEase database is connected.");
            System.out.println("=================================");

        } else {

            System.out.println("=================================");
            System.out.println("CONNECTION FAILED!");
            System.out.println("=================================");
        }
    }
}