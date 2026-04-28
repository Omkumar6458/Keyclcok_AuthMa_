package com.magicalid.abis.servlets;

import com.magicalid.abis.models.SearchRequest;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Handles Identification tab.
 * GET  /app/identification  → renders main.jsp with identification tab
 * POST /app/identification  → processes search request → PRG redirect
 */
public class IdentificationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        request.setAttribute("activeTab", "identification");
        request.setAttribute("group", session.getAttribute("group"));

        // Pass flash messages
        String successMsg = (String) session.getAttribute("identificationSuccess");
        String errorMsg = (String) session.getAttribute("identificationError");
        if (successMsg != null) {
            request.setAttribute("successMessage", successMsg);
            session.removeAttribute("identificationSuccess");
        }
        if (errorMsg != null) {
            request.setAttribute("errorMessage", errorMsg);
            session.removeAttribute("identificationError");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/main.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        
        SearchRequest searchReq = new SearchRequest();
        searchReq.setGroup((String) session.getAttribute("group"));
        searchReq.setReferenceId(request.getParameter("referenceId"));
        searchReq.setSearchMode(request.getParameter("searchMode"));

        // Parse suspect IDs if in suspects mode
        String suspectIdsRaw = request.getParameter("suspectIds");
        if (suspectIdsRaw != null && !suspectIdsRaw.trim().isEmpty()) {
            List<String> suspectIds = Arrays.stream(suspectIdsRaw.split("[,;\\s]+"))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .distinct()
                .collect(Collectors.toList());
            searchReq.setSuspectIds(suspectIds);
        }

        // Validate
        boolean hasRefId = searchReq.getReferenceId() != null && !searchReq.getReferenceId().trim().isEmpty();
        boolean hasSuspects = "suspects".equals(searchReq.getSearchMode()) && searchReq.getSuspectCount() > 0;

        // In a real system, process the identification search here
        session.setAttribute("identificationSuccess", "Identification request submitted successfully");

        // PRG redirect
        response.sendRedirect(request.getContextPath() + "/app/identification");
    }
}
