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

@WebServlet("/admin-users")
public class AdminUsersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =====================================================
        // CHECK ADMIN LOGIN
        // =====================================================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInAdmin") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-login.jsp"
            );

            return;
        }

        // =====================================================
        // SEARCH VALUE
        // =====================================================

        String search =
                request.getParameter("search");

        if (search == null) {
            search = "";
        }

        search = search.trim();

        // =====================================================
        // USER LIST
        // =====================================================

        List<AdminUser> users =
                new ArrayList<>();

        String sql =
                "SELECT user_id, full_name, email, phone, role " +
                "FROM users " +
                "WHERE full_name LIKE ? " +
                "OR email LIKE ? " +
                "OR phone LIKE ? " +
                "ORDER BY user_id DESC";

        // =====================================================
        // DATABASE
        // =====================================================

        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    connection.prepareStatement(sql)
        ) {

            String searchPattern =
                    "%" + search + "%";

            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            ps.setString(3, searchPattern);

            try (ResultSet rs =
                    ps.executeQuery()) {

                while (rs.next()) {

                    AdminUser user =
                            new AdminUser();

                    // -----------------------------------------
                    // USER ID
                    // -----------------------------------------

                    user.setUserId(
                            rs.getInt("user_id")
                    );

                    // -----------------------------------------
                    // NAME
                    // -----------------------------------------

                    user.setName(
                            rs.getString("full_name")
                    );

                    // -----------------------------------------
                    // EMAIL
                    // -----------------------------------------

                    user.setEmail(
                            rs.getString("email")
                    );

                    // -----------------------------------------
                    // PHONE
                    // -----------------------------------------

                    user.setPhone(
                            rs.getString("phone")
                    );

                    // -----------------------------------------
                    // ROLE
                    // -----------------------------------------

                    user.setRole(
                            rs.getString("role")
                    );

                    users.add(user);
                }
            }

        } catch (Exception e) {

            System.out.println(
                    "ERROR WHILE FETCHING USERS"
            );

            e.printStackTrace();
        }

        // =====================================================
        // SEND DATA TO JSP
        // =====================================================

        request.setAttribute(
                "users",
                users
        );

        request.setAttribute(
                "search",
                search
        );

        request.setAttribute(
                "totalUsers",
                users.size()
        );

        // =====================================================
        // OPEN ADMIN USERS PAGE
        // =====================================================

        request.getRequestDispatcher(
                "/admin-users.jsp"
        ).forward(request, response);
    }


    // =========================================================
    // ADMIN USER MODEL
    // =========================================================

    public static class AdminUser {

        private int userId;

        private String name;

        private String email;

        private String phone;

        private String role;


        // =====================================================
        // USER ID
        // =====================================================

        public int getUserId() {

            return userId;
        }

        public void setUserId(int userId) {

            this.userId = userId;
        }


        // =====================================================
        // NAME
        // =====================================================

        public String getName() {

            return name;
        }

        public void setName(String name) {

            this.name = name;
        }


        // =====================================================
        // EMAIL
        // =====================================================

        public String getEmail() {

            return email;
        }

        public void setEmail(String email) {

            this.email = email;
        }


        // =====================================================
        // PHONE
        // =====================================================

        public String getPhone() {

            return phone;
        }

        public void setPhone(String phone) {

            this.phone = phone;
        }


        // =====================================================
        // ROLE
        // =====================================================

        public String getRole() {

            return role;
        }

        public void setRole(String role) {

            this.role = role;
        }
    }
}