package com.magicalid.abis.utils;

import java.util.UUID;

/**
 * Server-side UUID generator for applicant IDs and reference IDs.
 */
public final class UUIDGenerator {

    private UUIDGenerator() {}

    /**
     * Generates a standard RFC 4122 version 4 UUID.
     * @return UUID string in format xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx
     */
    public static String generate() {
        return UUID.randomUUID().toString();
    }
}


// 