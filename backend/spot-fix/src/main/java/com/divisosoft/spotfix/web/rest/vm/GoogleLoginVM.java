package com.divisosoft.spotfix.web.rest.vm;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

/**
 * View Model for logging in with a Google ID token.
 */
@Schema(description = "Request body for Google sign-in")
public class GoogleLoginVM {

    @NotBlank
    @Size(max = 4096)
    @Schema(description = "Google ID token (JWT) obtained from Google Sign-In on the device", requiredMode = Schema.RequiredMode.REQUIRED)
    private String idToken;

    public String getIdToken() {
        return idToken;
    }

    public void setIdToken(String idToken) {
        this.idToken = idToken;
    }

    // Never include the token in toString(), so it can't leak into logs.
    @Override
    public String toString() {
        return "GoogleLoginVM{idToken=<hidden>}";
    }
}
