package com.magicalid.abis.servlets;



import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.magicalid.abis.config.KeycloakConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.*;
import java.net.*;
import java.net.http.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

public class CallbackServlet extends HttpServlet {

    private final ObjectMapper mapper = new ObjectMapper();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String code  = request.getParameter("code");
        String error = request.getParameter("error");

        // ❌ Keycloak returned an error (user cancelled, etc.)
        if (error != null || code == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // ✅ STEP 2: Exchange auth code for access token
        String redirectUri = request.getScheme() + "://"
            + request.getServerName() + ":" + request.getServerPort()
            + request.getContextPath() + "/callback";

        // Build POST body for token exchange
        String formBody = "grant_type=authorization_code"
            + "&client_id="     + URLEncoder.encode(KeycloakConfig.CLIENT_ID,     StandardCharsets.UTF_8)
            + "&client_secret=" + URLEncoder.encode(KeycloakConfig.CLIENT_SECRET,  StandardCharsets.UTF_8)
            + "&redirect_uri="  + URLEncoder.encode(redirectUri,                   StandardCharsets.UTF_8)
            + "&code="          + URLEncoder.encode(code,                          StandardCharsets.UTF_8);

        // Call Keycloak token endpoint
        HttpClient httpClient = HttpClient.newHttpClient();
        HttpRequest tokenRequest = HttpRequest.newBuilder()
            .uri(URI.create(KeycloakConfig.TOKEN_URL))
            .header("Content-Type", "application/x-www-form-urlencoded")
            .POST(HttpRequest.BodyPublishers.ofString(formBody))
            .build();

        try {
            HttpResponse<String> tokenResponse =
                httpClient.send(tokenRequest, HttpResponse.BodyHandlers.ofString());

            JsonNode tokenJson = mapper.readTree(tokenResponse.body());

            if (tokenJson.has("access_token")) {

                // ✅ STEP 3: Decode token to get username
                String accessToken = tokenJson.get("access_token").asText();
                String username    = extractUsername(accessToken);

                // ✅ STEP 4: Store in session — same key your JSPs already use!
                HttpSession session = request.getSession(true);
                session.setAttribute("operator", username);
                session.setAttribute("group", "default");
                session.setAttribute("access_token", accessToken);
                session.setMaxInactiveInterval(30 * 60);

                response.sendRedirect(request.getContextPath() + "/app/dashboard");

            } else {
                // Token exchange failed
                request.setAttribute("error", "Keycloak authentication failed.");
                request.getRequestDispatcher("/login").forward(request, response);
            }

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new ServletException("Token exchange interrupted", e);
        }
    }

    /**
     * Decodes the JWT payload (middle part) to extract preferred_username.
     * No extra library needed — JWT is just Base64 encoded JSON.
     */
    private String extractUsername(String jwtToken) {
        try {
            String[] parts   = jwtToken.split("\\.");
            String   payload = new String(
                Base64.getUrlDecoder().decode(parts[1]),
                StandardCharsets.UTF_8
            );
            JsonNode node = new ObjectMapper().readTree(payload);

            // Keycloak puts username in "preferred_username"
            if (node.has("preferred_username")) {
                return node.get("preferred_username").asText();
            }
            return node.has("sub") ? node.get("sub").asText() : "unknown";

        } catch (Exception e) {
            return "unknown";
        }
    }
}