package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.config.Constants;
import com.divisosoft.spotfix.domain.Authority;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.repository.AuthorityRepository;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.security.AuthoritiesConstants;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tech.jhipster.security.RandomUtil;

/**
 * Finds, links or creates the application user for a verified Google identity.
 */
@Service
@Transactional
public class GoogleAuthService {

    private static final Logger LOG = LoggerFactory.getLogger(GoogleAuthService.class);

    private final UserRepository userRepository;
    private final AuthorityRepository authorityRepository;
    private final PasswordEncoder passwordEncoder;

    public GoogleAuthService(UserRepository userRepository, AuthorityRepository authorityRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.authorityRepository = authorityRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public User findOrCreateUser(GoogleIdToken.Payload payload) {
        String sub = payload.getSubject();
        String email = payload.getEmail().toLowerCase(Locale.ROOT);

        // 1. Returning Google user
        var bySub = userRepository.findOneWithAuthoritiesByGoogleSub(sub);
        if (bySub.isPresent()) {
            User user = bySub.orElseThrow();
            if (!user.isActivated()) {
                throw new BadCredentialsException("User account is disabled");
            }
            return user;
        }

        // 2. Existing account with the same (Google-verified) email: link it
        var byEmail = userRepository.findOneWithAuthoritiesByEmailIgnoreCase(email);
        if (byEmail.isPresent()) {
            User user = byEmail.orElseThrow();
            if (user.getGoogleSub() != null && !user.getGoogleSub().equals(sub)) {
                throw new BadCredentialsException("Email is linked to a different Google account");
            }
            user.setGoogleSub(sub);
            user.setActivated(true);
            user.setActivationKey(null);
            LOG.debug("Linked Google account to existing user {}", user.getLogin());
            return userRepository.save(user);
        }

        // 3. New user
        User user = new User();
        user.setLogin(generateUniqueLogin(email));
        user.setEmail(email);
        user.setGoogleSub(sub);
        user.setFirstName(truncate((String) payload.get("given_name"), 50));
        user.setLastName(truncate((String) payload.get("family_name"), 50));
        String picture = (String) payload.get("picture");
        user.setImageUrl(picture != null && picture.length() <= 256 ? picture : null);
        user.setLangKey(Constants.DEFAULT_LANGUAGE);
        user.setActivated(true);
        // Google users never log in with a password; store an unguessable one (column is NOT NULL)
        user.setPassword(passwordEncoder.encode(RandomUtil.generatePassword()));
        Set<Authority> authorities = new HashSet<>();
        authorityRepository.findById(AuthoritiesConstants.USER).ifPresent(authorities::add);
        user.setAuthorities(authorities);
        LOG.debug("Created new user from Google sign-in: {}", user.getLogin());
        return userRepository.save(user);
    }

    private String generateUniqueLogin(String email) {
        String base = email.substring(0, email.indexOf('@')).replaceAll("[^a-z0-9._-]", "");
        if (base.isEmpty()) {
            base = "user";
        }
        base = truncate(base, 40);
        String candidate = base;
        while (userRepository.findOneByLogin(candidate).isPresent()) {
            candidate = base + "-" + UUID.randomUUID().toString().substring(0, 6);
        }
        return candidate;
    }

    private static String truncate(String value, int max) {
        if (value == null) {
            return null;
        }
        return value.length() <= max ? value : value.substring(0, max);
    }
}
