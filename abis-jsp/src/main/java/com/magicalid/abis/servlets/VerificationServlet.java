package com.magicalid.abis.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Handles Verification tab.
 * GET  /app/verification  → renders main.jsp with verification tab
 * POST /app/verification  → processes verification request → PRG redirect
 */
public class VerificationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        request.setAttribute("activeTab", "verification");
        request.setAttribute("group", session.getAttribute("group"));

        // Pass flash messages
        String successMsg = (String) session.getAttribute("verificationSuccess");
        String errorMsg = (String) session.getAttribute("verificationError");
        if (successMsg != null) {
            request.setAttribute("successMessage", successMsg);
            session.removeAttribute("verificationSuccess");
        }
        if (errorMsg != null) {
            request.setAttribute("errorMessage", errorMsg);
            session.removeAttribute("verificationError");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/main.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String referenceId = request.getParameter("referenceId");

        // Validate reference ID is required for verification
        if (referenceId == null || referenceId.trim().isEmpty()) {
            session.setAttribute("verificationError", "Reference ID is required for verification");
            response.sendRedirect(request.getContextPath() + "/app/verification");
            return;
        }

        // In a real system, process verification against biometric database
        session.setAttribute("verificationSuccess",
            "Verification request submitted for Reference ID: " + referenceId);

        // PRG redirect
        response.sendRedirect(request.getContextPath() + "/app/verification");
    }
}
