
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

public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session != null) {
            // Optionally revoke the refresh token at Keycloak
            String refreshToken = (String) session.getAttribute("refresh_token");
            if (refreshToken != null) {
                revokeToken(refreshToken);
            }
            session.invalidate();
        }

        // Redirect to YOUR login page — not Keycloak's
        resp.sendRedirect(req.getContextPath() + "/login");
    }

    private void revokeToken(String refreshToken) {
        try {
            String body = "client_id="     + URLEncoder.encode(KeycloakConfig.CLIENT_ID,     StandardCharsets.UTF_8)
                        + "&client_secret=" + URLEncoder.encode(KeycloakConfig.CLIENT_SECRET, StandardCharsets.UTF_8)
                        + "&token="         + URLEncoder.encode(refreshToken, StandardCharsets.UTF_8);

            // Keycloak revocation endpoint
            String revokeUrl = KeycloakConfig.SERVER_URL
                + "/realms/" + KeycloakConfig.REALM
                + "/protocol/openid-connect/revoke";

            HttpClient.newHttpClient().send(
                HttpRequest.newBuilder()
                    .uri(URI.create(revokeUrl))
                    .header("Content-Type", "application/x-www-form-urlencoded")
                    .POST(HttpRequest.BodyPublishers.ofString(body))
                    .timeout(Duration.ofSeconds(5))
                    .build(),
                HttpResponse.BodyHandlers.discarding()
            );
        } catch (Exception e) {
            // Non-fatal — session is already invalidated
            e.printStackTrace();
        }
    }
}