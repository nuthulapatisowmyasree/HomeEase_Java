package com.homeease.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.homeease.model.Admin;
import com.homeease.util.DBConnection;

public class AdminDAO {

    public Admin login(String email, String password) {

        Admin admin = null;

        String sql =
                "SELECT * FROM admins " +
                "WHERE email = ? AND password = ?";

        try {

            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                admin = new Admin();

                admin.setAdminId(
                        rs.getInt("admin_id")
                );

                admin.setName(
                        rs.getString("name")
                );

                admin.setEmail(
                        rs.getString("email")
                );

                admin.setPassword(
                        rs.getString("password")
                );
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return admin;
    }
}