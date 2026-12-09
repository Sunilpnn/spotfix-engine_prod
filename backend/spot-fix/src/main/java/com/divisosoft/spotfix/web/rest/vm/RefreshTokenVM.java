package com.divisosoft.spotfix.web.rest.vm;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;

/**
 * View Model for refreshing an expired access token.
 */
@Schema(description = "Request body for refreshing tokens")
public class RefreshTokenVM {

    @NotBlank
    @JsonProperty("refresh_token")
    @Schema(description = "Valid refresh token JWT", requiredMode = Schema.RequiredMode.REQUIRED)
    private String refreshToken;

    public String getRefreshToken() {
        return refreshToken;
    }

    public void setRefreshToken(String refreshToken) {
        this.refreshToken = refreshToken;
    }

    @Override
    public String toString() {
        return "RefreshTokenVM{refreshToken=<hidden>}";
    }
}
