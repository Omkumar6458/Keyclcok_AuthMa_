package com.magicalid.abis.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Handles Delete tab.
 * GET  /app/delete  → renders main.jsp with delete tab
 * POST /app/delete  → processes delete request → PRG redirect
 */
public class DeleteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        request.setAttribute("activeTab", "delete");
        request.setAttribute("group", session.getAttribute("group"));

        // Pass flash messages
        String successMsg = (String) session.getAttribute("deleteSuccess");
        String errorMsg = (String) session.getAttribute("deleteError");
        if (successMsg != null) {
            request.setAttribute("successMessage", successMsg);
            session.removeAttribute("deleteSuccess");
        }
        if (errorMsg != null) {
            request.setAttribute("errorMessage", errorMsg);
            session.removeAttribute("deleteError");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/main.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String referenceIdsRaw = request.getParameter("referenceIds");

        if (referenceIdsRaw == null || referenceIdsRaw.trim().isEmpty()) {
            session.setAttribute("deleteError", "At least one Reference ID is required for deletion");
            response.sendRedirect(request.getContextPath() + "/app/delete");
            return;
        }

        // Parse comma-separated reference IDs
        List<String> referenceIds = Arrays.stream(referenceIdsRaw.split("[,;\\s]+"))
            .map(String::trim)
            .filter(s -> !s.isEmpty())
            .distinct()
            .collect(Collectors.toList());

        if (referenceIds.isEmpty()) {
            session.setAttribute("deleteError", "At least one valid Reference ID is required");
            response.sendRedirect(request.getContextPath() + "/app/delete");
            return;
        }

        // In a real system, process deletion against database
        session.setAttribute("deleteSuccess",
            "Delete request submitted for " + referenceIds.size() + " reference ID(s)");

        // PRG redirect
        response.sendRedirect(request.getContextPath() + "/app/delete");
    }
}
