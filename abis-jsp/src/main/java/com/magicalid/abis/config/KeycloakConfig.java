package com.magicalid.abis.config;

public class KeycloakConfig {
    public static final String REALM         = "myrealm";
    public static final String SERVER_URL    = "http://localhost:9000";  // ← 9000 not 9090
    public static final String CLIENT_ID     = "jsp-app";
    public static final String CLIENT_SECRET = "rHol5S3Evv50E4BmzkUvWD5IF1jLy5SW";

    public static final String TOKEN_URL = SERVER_URL
        + "/realms/" + REALM
        + "/protocol/openid-connect/token";

    public static final String LOGOUT_URL = SERVER_URL
        + "/realms/" + REALM
        + "/protocol/openid-connect/logout";
}