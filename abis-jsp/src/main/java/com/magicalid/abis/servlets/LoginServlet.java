//package com.magicalid.abis.servlets;

/*
import com.magicalid.abis.services.AuthService;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Handles authentication.
 * GET  /login  → renders login.jsp
 * POST /login  → validates credentials → redirects to /app/dashboard or shows error
 *
public class LoginServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // If already logged in, redirect to app
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("operator") != null) {
            response.sendRedirect(request.getContextPath() + "/app/dashboard");
            return;
        }

        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");

        boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(request.getHeader("X-Requested-With"));
        boolean authenticated = authService.authenticate(username, password);

        if (authenticated) {
            HttpSession session = request.getSession(true);
            session.setAttribute("operator", username);
            session.setAttribute("group", "default");
            session.setMaxInactiveInterval(30 * 60);

            String redirectUrl = request.getContextPath() + "/app/dashboard";

            if (isAjax) {
                writeJson(response,
                        "{\"success\":true,\"redirectUrl\":\"" + jsonEscape(redirectUrl) + "\"}");
            } else {
                response.sendRedirect(redirectUrl);
            }
            return;
        }

        if (isAjax) {
            writeJson(response,
                    "{\"success\":false,\"message\":\"Invalid credentials. Access denied.\"}");
        } else {
            request.setAttribute("error", "Invalid credentials. Access denied.");
            request.setAttribute("username", username);
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }

    private void writeJson(HttpServletResponse response, String body) throws IOException {
        response.setStatus(HttpServletResponse.SC_OK);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(body);
    }

    private String jsonEscape(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }  
}

*/

package com.magicalid.abis.servlets;

import com.magicalid.abis.config.KeycloakConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.net.*;
import java.net.http.*;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;


public class LoginServlet extends HttpServlet {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Already logged in?
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("operator") != null) {
            resp.sendRedirect(req.getContextPath() + "/app/dashboard");
            return;
        }
        // Show YOUR login page — no redirect to Keycloak
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");
        
        
        if (username == null || password == null || 
                username.trim().isEmpty() || password.trim().isEmpty()) {
                
                boolean isAjax = "XMLHttpRequest".equals(req.getHeader("X-Requested-With"));
                if (isAjax) {
                    resp.setContentType("application/json");
                    resp.getWriter().write("{\"success\":false,\"message\":\"Username and password are required\"}");
                } else {
                    req.setAttribute("error", "Username and password are required");
                    req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
                }
                return;
            }
        
        
        
        

        // --- Call Keycloak Direct Access Grant ---
        String tokenResponse = callKeycloakDirectGrant(username, password);

        boolean isAjax = "XMLHttpRequest".equals(req.getHeader("X-Requested-With"));

        if (tokenResponse == null) {
            // Keycloak rejected or unreachable
            if (isAjax) {
                resp.setContentType("application/json");
                resp.getWriter().write("{\"success\":false,\"message\":\"Invalid credentials\"}");
            } else {
                req.setAttribute("error", "Invalid username or password");
                req.setAttribute("username", username);
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            }
            return;
        }

        // Parse access token
        JsonNode json        = MAPPER.readTree(tokenResponse);
        String   accessToken = json.path("access_token").asText();
        String   refreshToken = json.path("refresh_token").asText();

        // Store in session — put whatever claims you want
        HttpSession session = req.getSession(true);
        session.setAttribute("operator", username);
        session.setAttribute("access_token", accessToken);
        session.setAttribute("refresh_token", refreshToken);
        session.setMaxInactiveInterval(30 * 60); // 30 min

        if (isAjax) {
            resp.setContentType("application/json");
            resp.getWriter().write("{\"success\":true,\"redirectUrl\":\""
                + req.getContextPath() + "/app/dashboard\"}");
        } else {
            resp.sendRedirect(req.getContextPath() + "/app/dashboard");
        }
    }

    /**
     * Direct Access Grant — posts username+password to Keycloak token endpoint.
     * Returns raw JSON string on success, null on failure.
     */
    private String callKeycloakDirectGrant(String username, String password) {
        try {
            String body = "grant_type=password"
                + "&client_id="     + URLEncoder.encode(KeycloakConfig.CLIENT_ID,     StandardCharsets.UTF_8)
                + "&client_secret=" + URLEncoder.encode(KeycloakConfig.CLIENT_SECRET, StandardCharsets.UTF_8)
                + "&username="      + URLEncoder.encode(username, StandardCharsets.UTF_8)
                + "&password="      + URLEncoder.encode(password, StandardCharsets.UTF_8)
                + "&scope=openid";

            HttpClient client = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(5))
                .build();

            HttpRequest httpReq = HttpRequest.newBuilder()
                .uri(URI.create(KeycloakConfig.TOKEN_URL))
                .timeout(Duration.ofSeconds(10))
                .header("Content-Type", "application/x-www-form-urlencoded")
                .POST(HttpRequest.BodyPublishers.ofString(body))
                .build();

            HttpResponse<String> httpResp = client.send(httpReq,
                HttpResponse.BodyHandlers.ofString());

            if (httpResp.statusCode() == 200) {
                return httpResp.body();
            }
            // 401 = bad credentials, log it if needed
            return null;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}