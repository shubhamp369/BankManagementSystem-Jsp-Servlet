package com.aurionpro.security;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public final class PasswordUtil {
    private static final int SALT_BYTES = 16; // 128-bit

    private PasswordUtil() {}

    public static String generateSalt() {
        byte[] salt = new byte[SALT_BYTES];
        new SecureRandom().nextBytes(salt);
        return Base64.getEncoder().encodeToString(salt);
    }

    public static String hashWithSalt(String password, String base64Salt) {
        try {
            byte[] salt = Base64.getDecoder().decode(base64Salt);
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(salt);
            byte[] digest = md.digest(password.getBytes(StandardCharsets.UTF_8));
            String hashB64 = Base64.getEncoder().encodeToString(digest);
            return base64Salt + ":" + hashB64; // store as "salt:hash"
        } catch (Exception e) {
            throw new RuntimeException("Failed to hash password", e);
        }
    }

    /** Returns true if rawPassword matches stored "salt:hash" (or legacy plaintext). */
    public static boolean verify(String rawPassword, String stored) {
        if (stored == null) return false;

        // Legacy plaintext support
        if (!stored.contains(":")) {
            return stored.equals(rawPassword);
        }

        String[] parts = stored.split(":", 2);
        String salt = parts[0];
        String expected = parts[1];

        try {
            byte[] saltBytes = Base64.getDecoder().decode(salt);
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(saltBytes);
            byte[] digest = md.digest(rawPassword.getBytes(StandardCharsets.UTF_8));
            String actual = Base64.getEncoder().encodeToString(digest);
            return constantTimeEquals(expected, actual);
        } catch (Exception e) {
            return false;
        }
    }

    // Prevent timing attacks
    private static boolean constantTimeEquals(String a, String b) {
        if (a == null || b == null) return false;
        if (a.length() != b.length()) return false;
        int r = 0;
        for (int i = 0; i < a.length(); i++) r |= a.charAt(i) ^ b.charAt(i);
        return r == 0;
    }
}
