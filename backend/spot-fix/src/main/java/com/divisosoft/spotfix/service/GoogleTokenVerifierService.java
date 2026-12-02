package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.config.ApplicationProperties;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdTokenVerifier;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.gson.GsonFactory;
import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.stereotype.Service;

/**
 * Verifies Google ID tokens sent by the mobile app.
 */
@Service
public class GoogleTokenVerifierService {

    private static final Logger LOG = LoggerFactory.getLogger(GoogleTokenVerifierService.class);

    private final List<String> clientIds;
    private final GoogleIdTokenVerifier verifier;

    public GoogleTokenVerifierService(ApplicationProperties applicationProperties) {
        this.clientIds = applicationProperties
            .getGoogle()
            .getClientIds()
            .stream()
            .filter(id -> id != null && !id.isBlank())
            .map(String::trim)
            .toList();

        if (clientIds.isEmpty()) {
            LOG.warn("No Google client ID configured (GOOGLE_WEB_CLIENT_ID). Google sign-in will be rejected.");
        } else {
            LOG.info("Google sign-in enabled for {} client ID(s)", clientIds.size());
        }

        // One shared instance: it caches Google's public keys.
        this.verifier = new GoogleIdTokenVerifier.Builder(new NetHttpTransport(), GsonFactory.getDefaultInstance())
            .setAudience(clientIds)
            .build();
    }

    /**
     * Verifies the ID token and returns its payload.
     *
     * @throws BadCredentialsException (mapped to HTTP 401) if the token is invalid.
     */
    public GoogleIdToken.Payload verify(String idTokenString) {
        if (clientIds.isEmpty()) {
            throw new BadCredentialsException("Google sign-in is not configured");
        }

        GoogleIdToken idToken;
        try {
            idToken = verifier.verify(idTokenString);
        } catch (GeneralSecurityException | IOException | IllegalArgumentException e) {
            LOG.warn("Google ID token verification failed: {}", e.getMessage());
            throw new BadCredentialsException("Invalid Google ID token");
        }

        if (idToken == null) {
            throw new BadCredentialsException("Invalid Google ID token");
        }

        GoogleIdToken.Payload payload = idToken.getPayload();
        if (payload.getEmail() == null || !Boolean.TRUE.equals(payload.getEmailVerified())) {
            throw new BadCredentialsException("Google email is missing or not verified");
        }
        return payload;
    }
}
