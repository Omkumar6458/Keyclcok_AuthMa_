package com.magicalid.abis.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Handles the Dashboard tab view.
 * GET /app/dashboard → renders main.jsp with dashboard tab active
 */

@WebServlet("/applicant/enrol") // 1. get change
public class DashboardServlet extends HttpServlet {
	
	

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("activeTab", "dashboard");
        request.getRequestDispatcher("/WEB-INF/jsp/main.jsp").forward(request, response);
    }
    
    
}
