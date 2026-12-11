package com.homeease.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.homeease.dao.ServiceDAO;
import com.homeease.model.Service;

@WebServlet("/services")
public class ServiceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        ServiceDAO serviceDAO =
                new ServiceDAO();

        List<Service> services =
                serviceDAO.getAllActiveServices();

        request.setAttribute(
                "services",
                services
        );

        request.getRequestDispatcher(
                "services.jsp"
        ).forward(request, response);
    }
}