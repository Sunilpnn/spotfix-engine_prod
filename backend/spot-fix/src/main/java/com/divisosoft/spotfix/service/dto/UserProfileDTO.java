package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.UserRole;
import jakarta.persistence.Lob;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.UserProfile} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class UserProfileDTO implements Serializable {

    private Long id;

    @Size(max = 20)
    private String phone;

    @Lob
    private String address;

    @Size(max = 500)
    private String avatarUrl;

    @Lob
    private String bio;

    @NotNull
    private UserRole userRole;

    @NotNull
    @Min(value = 0)
    private Integer totalPoints;

    @Size(max = 30)
    private String voterIdNumber;

    @NotNull
    private Boolean isVerifiedResident;

    @NotNull
    private UserDTO user;

    @NotNull
    private WardDTO ward;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getAvatarUrl() {
        return avatarUrl;
    }

    public void setAvatarUrl(String avatarUrl) {
        this.avatarUrl = avatarUrl;
    }

    public String getBio() {
        return bio;
    }

    public void setBio(String bio) {
        this.bio = bio;
    }

    public UserRole getUserRole() {
        return userRole;
    }

    public void setUserRole(UserRole userRole) {
        this.userRole = userRole;
    }

    public Integer getTotalPoints() {
        return totalPoints;
    }

    public void setTotalPoints(Integer totalPoints) {
        this.totalPoints = totalPoints;
    }

    public String getVoterIdNumber() {
        return voterIdNumber;
    }

    public void setVoterIdNumber(String voterIdNumber) {
        this.voterIdNumber = voterIdNumber;
    }

    public Boolean getIsVerifiedResident() {
        return isVerifiedResident;
    }

    public void setIsVerifiedResident(Boolean isVerifiedResident) {
        this.isVerifiedResident = isVerifiedResident;
    }

    public UserDTO getUser() {
        return user;
    }

    public void setUser(UserDTO user) {
        this.user = user;
    }

    public WardDTO getWard() {
        return ward;
    }

    public void setWard(WardDTO ward) {
        this.ward = ward;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof UserProfileDTO)) {
            return false;
        }

        UserProfileDTO userProfileDTO = (UserProfileDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, userProfileDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "UserProfileDTO{" +
            "id=" + getId() +
            ", phone='" + getPhone() + "'" +
            ", address='" + getAddress() + "'" +
            ", avatarUrl='" + getAvatarUrl() + "'" +
            ", bio='" + getBio() + "'" +
            ", userRole='" + getUserRole() + "'" +
            ", totalPoints=" + getTotalPoints() +
            ", voterIdNumber='" + getVoterIdNumber() + "'" +
            ", isVerifiedResident='" + getIsVerifiedResident() + "'" +
            ", user=" + getUser() +
            ", ward=" + getWard() +
            "}";
    }
}
