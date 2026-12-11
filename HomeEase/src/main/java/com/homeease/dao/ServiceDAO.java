package com.homeease.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.homeease.model.Service;
import com.homeease.util.DBConnection;

public class ServiceDAO {

    public List<Service> getAllActiveServices() {

        List<Service> services = new ArrayList<>();

        String sql = "SELECT * FROM services "
                   + "WHERE status = 'ACTIVE' "
                   + "ORDER BY service_id";

        try {

            Connection connection =
                    DBConnection.getConnection();

            if (connection == null) {
                return services;
            }

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Service service = new Service();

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

                service.setImage(
                        rs.getString("image")
                );

                service.setStatus(
                        rs.getString("status")
                );

                services.add(service);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return services;
    }
}