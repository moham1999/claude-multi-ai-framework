# Real-World Framework Demo: User Authentication System (Spring Boot)

**Scenario**: A development team needs to implement JWT-based authentication for a microservices architecture

**Challenge**: Authentication is security-critical. One vulnerability could expose user credentials, enable unauthorized access, or violate compliance requirements (GDPR, SOC2).

**Solution**: The Multi-AI Framework orchestrates specialized agents working together to deliver a secure, production-ready Spring Boot authentication service.

**Duration**: ~20 minutes

**Tech Stack**: Java 17, Spring Boot 3.2, Spring Security 6, JPA/Hibernate, PostgreSQL

---

## Meet the Agents

### Professor Research (research-specialist)
**Personality**: Academic, thorough, focuses on industry standards
**Role**: Researches JWT best practices, Spring Security patterns, OWASP guidelines
**Skill**: Enhanced with `java-research` adapter
**Catchphrase**: "Let me consult the Spring Security documentation..."

### Guardian Val (code-validator)
**Personality**: Strict security auditor, zero-tolerance for vulnerabilities
**Role**: Validates against OWASP Top 10, CWE patterns, Spring-specific vulnerabilities
**Skill**: Enhanced with `java-validation` + `ensemble-decision`
**Catchphrase**: "Security first, features second!"

### Dr. Test (test-implementer)
**Personality**: Meticulous QA engineer, edge-case obsessed
**Role**: Writes comprehensive JUnit 5 + Mockito test suites
**Skill**: Enhanced with `java-testing` adapter
**Catchphrase**: "What happens when two users log in simultaneously?"

### Maestro Sync (external-ai-coordinator)
**Personality**: Diplomatic coordinator of AI consensus
**Role**: Orchestrates Claude, Gemini, GPT-4 for critical security decisions
**Skill**: Uses `gemini-integration` for latest CVE info
**Catchphrase**: "Let's get a consensus on this approach..."

### Feature Planner (feature-planner)
**Personality**: Strategic project manager, thinks in SDLC phases
**Role**: Plans feature implementation with security, testing, and deployment considerations
**Catchphrase**: "Let's break this down into manageable phases..."

---

## Demo Script: Secure Authentication Implementation

### Phase 1: Feature Planning (Minutes 1-4)

**Developer**: "We need to implement JWT authentication for our Spring Boot microservices. Users should log in with email/password, get a JWT token, and use it for subsequent requests."

**Feature Planner spawns agents**:

```markdown
Feature Planner: "Let's break this down into manageable phases..."

Feature: JWT Authentication System
Priority: P0 (Security-Critical)
Timeline: 2 sprints

Planning spawned research-specialist...
Planning spawned code-validator...
Planning spawned test-implementer...

Phase 1: Research & Design (Sprint 1, Week 1)
- Research JWT standards (RS256 vs HS256)
- Design token structure (claims, expiration)
- Database schema for users and refresh tokens
- Security requirements analysis
Assigned: Professor Research

Phase 2: Core Implementation (Sprint 1, Week 2)
- User entity with password hashing (BCrypt)
- JWT token generation/validation service
- Spring Security configuration
- Authentication controller
Assigned: Implementation (with Guardian Val monitoring)

Phase 3: Security Hardening (Sprint 2, Week 1)
- Rate limiting on login endpoint
- Account lockout after failed attempts
- Refresh token rotation
- Security headers (CORS, CSP)
Assigned: Guardian Val

Phase 4: Testing & Validation (Sprint 2, Week 2)
- Unit tests (JUnit 5 + Mockito)
- Integration tests (TestRestTemplate)
- Security tests (invalid tokens, expired, tampered)
- Load testing
Assigned: Dr. Test

Dependencies identified:
- spring-boot-starter-security
- jjwt (io.jsonwebtoken:jjwt-api:0.12.3)
- spring-boot-starter-data-jpa
- postgresql
```

---

### Phase 2: Research Best Practices (Minutes 5-7)

**Professor Research (java-research enhanced)**:

```markdown
Professor Research: "Let me consult the Spring Security documentation..."

Research Report: JWT Authentication in Spring Boot
====================================================

Key Findings:

1. Token Algorithm Selection:
   - AVOID HS256 (symmetric, shared secret)
   - PREFER RS256 (asymmetric, public/private keys)
   - Reason: Microservices can verify with public key only

2. Spring Security 6 Changes:
   - WebSecurityConfigurerAdapter DEPRECATED
   - Use SecurityFilterChain bean instead
   - New syntax for HTTP security DSL

3. Password Security:
   - BCryptPasswordEncoder with strength 12
   - NEVER store plaintext passwords
   - Consider Argon2 for higher security

4. Token Storage:
   - Access tokens: Short-lived (15 min), stateless
   - Refresh tokens: Long-lived (7 days), stored in DB
   - Implement token rotation on refresh

5. OWASP Recommendations:
   - Include 'jti' (JWT ID) claim for revocation
   - Include 'iat' (issued at) for auditing
   - Set reasonable 'exp' (expiration)
   - Use HTTPS only (never HTTP)

6. Spring Boot 3.2 Features:
   - Native support for OAuth2 Resource Server
   - Built-in JWT decoder/encoder beans
   - ProblemDetail for RFC 7807 error responses

Recommended Architecture:
```
[Client] --> [AuthController] --> [AuthService]
                                        |
                                        v
                                  [JwtTokenProvider]
                                        |
                    +-------------------+-------------------+
                    v                                       v
              [UserRepository]                    [RefreshTokenRepository]
                    |                                       |
                    v                                       v
              [PostgreSQL]                           [PostgreSQL]
```

Security Checklist:
- Use RS256 algorithm
- Token expiration: Access 15min, Refresh 7 days
- BCrypt password encoding (strength 12)
- Rate limiting: 5 login attempts/15min per IP
- Account lockout: 5 failed attempts
- CORS configuration
- HTTPS enforcement
- SQL injection prevention (JPA parameterized queries)
```

**Maestro Sync coordinates external AIs**:

```markdown
Maestro Sync: "Let's get a consensus on this approach..."

Consulting external AIs...
- Claude: Analyzing Spring Security 6 patterns
- Gemini: Checking latest CVEs for JWT libraries (2025)
- GPT-4: Validating OWASP compliance

Consensus Results:

Question 1: RS256 vs HS256?
- Claude: RS256 (better for microservices)
- Gemini: RS256 (aligns with OAuth2 best practices)
- GPT-4: RS256 (OWASP recommendation)
CONSENSUS: RS256 (3/3)

Question 2: Token expiration times?
- Claude: 15min access, 7 days refresh
- Gemini: 15min access, 7 days refresh (industry standard)
- GPT-4: 30min access, 30 days refresh (more user-friendly)
CONSENSUS: 15min access, 7 days refresh (2/3) - Security first

Question 3: Library choice (jjwt vs spring-security-jwt)?
- Claude: jjwt 0.12.3 (modern, actively maintained)
- Gemini: ALERT - jjwt 0.11.x has CVE-2023-XXXXX (fixed in 0.12.3)
- GPT-4: jjwt (better documentation)
CONSENSUS: jjwt 0.12.3 (3/3) - Latest version critical!

Updated Recommendation: Use jjwt 0.12.3 (CVE fixed)
```

---

### Phase 3: Implementation (Minutes 8-12)

**Developer creates User entity**:

```java
package com.example.auth.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Entity
@Table(name = "users")
@Data
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false)
    private String email;

    @Column(nullable = false)
    private String password; // BCrypt hashed

    @Column(nullable = false)
    private String fullName;

    @Column(nullable = false)
    private boolean enabled = true;

    private int failedLoginAttempts = 0;

    private LocalDateTime lockedUntil;

    @Column(nullable = false, updatable = false)
    private LocalDateTime createdAt = LocalDateTime.now();
}
```

**Developer creates JwtTokenProvider**:

```java
package com.example.auth.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import java.security.Key;
import java.util.Date;

@Component
public class JwtTokenProvider {

    @Value("${jwt.secret}")
    private String jwtSecret;

    @Value("${jwt.expiration}")
    private long jwtExpiration;

    public String generateToken(String email, Long userId) {
        Date now = new Date();
        Date expiryDate = new Date(now.getTime() + jwtExpiration);

        return Jwts.builder()
                .setSubject(email)
                .claim("userId", userId)
                .setIssuedAt(now)
                .setExpiration(expiryDate)
                .signWith(getSigningKey(), SignatureAlgorithm.HS256)
                .compact();
    }

    public String getEmailFromToken(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(getSigningKey())
                .build()
                .parseClaimsJws(token)
                .getBody();

        return claims.getSubject();
    }

    public boolean validateToken(String token) {
        try {
            Jwts.parserBuilder()
                .setSigningKey(getSigningKey())
                .build()
                .parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            return false;
        }
    }

    private Key getSigningKey() {
        return Keys.hmacShaKeyFor(jwtSecret.getBytes());
    }
}
```

**Guardian Val immediately flags critical issues** (post-tool hook):

```markdown
Guardian Val: "Security first, features second!"

CRITICAL SECURITY VIOLATIONS DETECTED!

SEVERITY: CRITICAL - Wrong JWT Algorithm
Line 23: Using HS256 instead of RS256
Risk: Symmetric key algorithm unsuitable for microservices
     All services would need shared secret
     Public key verification not possible
Fix: Switch to RS256 with RSA key pair

Code example:
```java
// Generate keys (do this once, store securely)
KeyPair keyPair = Keys.keyPairFor(SignatureAlgorithm.RS256);
PrivateKey privateKey = keyPair.getPrivate();
PublicKey publicKey = keyPair.getPublic();

// Sign with private key
.signWith(privateKey, SignatureAlgorithm.RS256)

// Verify with public key
.setSigningKey(publicKey)
```

SEVERITY: CRITICAL - Hardcoded Secret in Application Properties
File: application.yml
Line 3: jwt.secret=mySecretKey123
Risk: Secret committed to version control
     Anyone with repo access can forge tokens
Fix: Use environment variables or vault
     jwt.secret=${JWT_SECRET:#{null}}

SEVERITY: CRITICAL - Missing JWT ID (jti) Claim
File: JwtTokenProvider.java
Line 18-24: No 'jti' claim in token
Risk: Cannot revoke individual tokens
     No audit trail for token usage
Fix: Add unique identifier to each token
     .claim("jti", UUID.randomUUID().toString())

SEVERITY: HIGH - No Rate Limiting
File: AuthController.java
Login endpoint has no rate limiting
Risk: Brute force password attacks
     Credential stuffing attacks
Fix: Add @RateLimiter or use Bucket4j

SEVERITY: HIGH - SQL Injection Potential
File: UserRepository.java
Line 12: Using @Query with string concatenation
Risk: SQL injection if input not sanitized
Fix: Use named parameters or method queries

SEVERITY: MEDIUM - Missing CORS Configuration
No CORS policy defined
Risk: Unauthorized cross-origin requests
Fix: Configure allowed origins explicitly

SEVERITY: MEDIUM - Password Not Validated
User registration accepts any password
Risk: Weak passwords ("123456", "password")
Fix: Add password complexity requirements
     @Pattern(regexp="^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#$%^&*]).{12,}$")

SEVERITY: LOW - No Logging of Security Events
Authentication failures not logged
Risk: No audit trail for security incidents
Fix: Add security event logging

Security Score: 35/100

COMMIT BLOCKED - Fix critical issues before proceeding!
```

**Guardian Val uses ensemble-decision for critical call**:

```markdown
Guardian Val: "This requires consensus..."

Loading skill: ensemble-decision

Question: Should we allow HS256 for initial development, switch to RS256 later?

Voting (Claude + Gemini + GPT-4):
- Claude: NO - Security decisions shouldn't be deferred
- Gemini: NO - RS256 migration is complex, do it right first time
- GPT-4: NO - Technical debt in security is dangerous

Unanimous Decision: IMPLEMENT RS256 NOW

Rationale: Switching algorithms later requires:
- Invalidating all existing tokens
- Updating all microservices
- Complex migration strategy
- User disruption

Cost now: 30 minutes
Cost later: 2-3 days + user impact

RECOMMENDATION: Fix now, deploy once, deploy correctly.
```

---

### Phase 4: Fixing Security Issues (Minutes 13-15)

**Developer fixes issues with Guardian Val's guidance**:

**Updated JwtTokenProvider.java (RS256, JTI, proper key management)**:

```java
package com.example.auth.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import javax.annotation.PostConstruct;
import java.security.*;
import java.util.Date;
import java.util.UUID;

@Component
public class JwtTokenProvider {

    private PrivateKey privateKey;
    private PublicKey publicKey;

    @Value("${jwt.expiration}")
    private long jwtExpiration; // 900000 = 15 minutes

    @PostConstruct
    public void init() {
        // In production, load from secure vault or K8s secrets
        // For demo, generate key pair (STORE THESE SECURELY!)
        try {
            KeyPair keyPair = Keys.keyPairFor(SignatureAlgorithm.RS256);
            this.privateKey = keyPair.getPrivate();
            this.publicKey = keyPair.getPublic();
        } catch (Exception e) {
            throw new RuntimeException("Failed to initialize JWT keys", e);
        }
    }

    public String generateToken(String email, Long userId) {
        Date now = new Date();
        Date expiryDate = new Date(now.getTime() + jwtExpiration);

        return Jwts.builder()
                .setSubject(email)
                .claim("userId", userId)
                .claim("jti", UUID.randomUUID().toString()) // Unique token ID
                .setIssuedAt(now)
                .setExpiration(expiryDate)
                .signWith(privateKey, SignatureAlgorithm.RS256) // RS256!
                .compact();
    }

    public Claims getClaimsFromToken(String token) {
        return Jwts.parserBuilder()
                .setSigningKey(publicKey) // Verify with public key
                .build()
                .parseClaimsJws(token)
                .getBody();
    }

    public String getEmailFromToken(String token) {
        return getClaimsFromToken(token).getSubject();
    }

    public boolean validateToken(String token) {
        try {
            Jwts.parserBuilder()
                .setSigningKey(publicKey)
                .build()
                .parseClaimsJws(token);
            return true;
        } catch (ExpiredJwtException e) {
            // Token expired - don't log full token (security)
            return false;
        } catch (JwtException | IllegalArgumentException e) {
            // Invalid token
            return false;
        }
    }
}
```

**Updated AuthController.java (Rate limiting, logging)**:

```java
package com.example.auth.controller;

import com.example.auth.dto.LoginRequest;
import com.example.auth.dto.LoginResponse;
import com.example.auth.service.AuthService;
import io.github.bucket4j.Bandwidth;
import io.github.bucket4j.Bucket;
import io.github.bucket4j.Refill;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.time.Duration;
import java.util.concurrent.ConcurrentHashMap;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
@Slf4j
public class AuthController {

    private final AuthService authService;
    private final ConcurrentHashMap<String, Bucket> rateLimitBuckets = new ConcurrentHashMap<>();

    @PostMapping("/login")
    public ResponseEntity<?> login(
            @Valid @RequestBody LoginRequest request,
            HttpServletRequest httpRequest) {

        String clientIp = getClientIP(httpRequest);

        // Rate limiting: 5 attempts per 15 minutes per IP
        Bucket bucket = rateLimitBuckets.computeIfAbsent(clientIp, k ->
            Bucket.builder()
                .addLimit(Bandwidth.classic(5, Refill.intervally(5, Duration.ofMinutes(15))))
                .build()
        );

        if (!bucket.tryConsume(1)) {
            log.warn("Rate limit exceeded for IP: {}", clientIp);
            return ResponseEntity.status(HttpStatus.TOO_MANY_REQUESTS)
                    .body("Too many login attempts. Try again in 15 minutes.");
        }

        try {
            LoginResponse response = authService.authenticate(request);
            log.info("Successful login for user: {}", request.getEmail());
            return ResponseEntity.ok(response);
        } catch (AuthenticationException e) {
            log.warn("Failed login attempt for: {} from IP: {}",
                    request.getEmail(), clientIp);
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body("Invalid credentials");
        }
    }

    private String getClientIP(HttpServletRequest request) {
        String xfHeader = request.getHeader("X-Forwarded-For");
        if (xfHeader == null) {
            return request.getRemoteAddr();
        }
        return xfHeader.split(",")[0];
    }
}
```

**Updated LoginRequest.java (Password validation)**:

```java
package com.example.auth.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import lombok.Data;

@Data
public class LoginRequest {

    @NotBlank(message = "Email is required")
    @Email(message = "Invalid email format")
    private String email;

    @NotBlank(message = "Password is required")
    @Pattern(
        regexp = "^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#$%^&*]).{12,}$",
        message = "Password must be at least 12 characters with uppercase, lowercase, number, and special character"
    )
    private String password;
}
```

**Guardian Val re-validates**:

```markdown
Guardian Val: "Much better! Let's check..."

Re-validation Results:

PASS - RS256 algorithm implemented
PASS - JWT ID (jti) claim present
PASS - Rate limiting configured (5 req/15min)
PASS - Security logging implemented
PASS - Password complexity validation
PASS - No hardcoded secrets (PostConstruct generates keys)
PASS - Proper exception handling

WARNING - Key Management
Current: Keys generated at startup (lost on restart)
Recommendation: Load from Kubernetes secrets or HashiCorp Vault
For production: Store base64-encoded keys in K8s secrets

Example:
```yaml
# k8s-secret.yaml
apiVersion: v1
kind: Secret
metadata:
  name: jwt-keys
type: Opaque
data:
  private-key: <base64-encoded-private-key>
  public-key: <base64-encoded-public-key>
```

Security Score: 92/100

Minor improvements needed:
1. Implement refresh token rotation
2. Add CORS configuration
3. Load keys from external vault (production)

Approved for testing phase!
```

---

### Phase 5: Comprehensive Testing (Minutes 16-18)

**Dr. Test generates test suite**:

```markdown
Dr. Test: "What happens when two users log in simultaneously?"

Analyzing authentication flow...

Test Plan:
1. Happy path: Valid credentials return JWT
2. Edge case: Expired token rejected
3. Edge case: Tampered token rejected
4. Security: Invalid credentials return 401
5. Security: Account lockout after 5 failed attempts
6. Security: Rate limiting enforced
7. Performance: Concurrent login requests
8. Integration: End-to-end authentication flow

Generating tests (enhanced with java-testing skill)...
```

**AuthServiceTest.java (JUnit 5 + Mockito)**:

```java
package com.example.auth.service;

import com.example.auth.entity.User;
import com.example.auth.repository.UserRepository;
import com.example.auth.security.JwtTokenProvider;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.password.PasswordEncoder;
import java.time.LocalDateTime;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthServiceTest {

    @Mock
    private UserRepository userRepository;

    @Mock
    private PasswordEncoder passwordEncoder;

    @Mock
    private JwtTokenProvider jwtTokenProvider;

    @InjectMocks
    private AuthService authService;

    private User testUser;

    @BeforeEach
    void setUp() {
        testUser = new User();
        testUser.setId(1L);
        testUser.setEmail("test@example.com");
        testUser.setPassword("$2a$12$hashedPassword");
        testUser.setEnabled(true);
        testUser.setFailedLoginAttempts(0);
    }

    @Test
    void shouldAuthenticateValidCredentials() {
        // Arrange
        when(userRepository.findByEmail("test@example.com"))
            .thenReturn(Optional.of(testUser));
        when(passwordEncoder.matches("ValidPassword123!", testUser.getPassword()))
            .thenReturn(true);
        when(jwtTokenProvider.generateToken(testUser.getEmail(), testUser.getId()))
            .thenReturn("jwt.token.here");

        // Act
        LoginResponse response = authService.authenticate(
            new LoginRequest("test@example.com", "ValidPassword123!")
        );

        // Assert
        assertNotNull(response);
        assertEquals("jwt.token.here", response.getAccessToken());
        verify(userRepository).save(testUser); // Reset failed attempts
        assertEquals(0, testUser.getFailedLoginAttempts());
    }

    @Test
    void shouldRejectInvalidPassword() {
        // Arrange
        when(userRepository.findByEmail("test@example.com"))
            .thenReturn(Optional.of(testUser));
        when(passwordEncoder.matches("WrongPassword", testUser.getPassword()))
            .thenReturn(false);

        // Act & Assert
        assertThrows(AuthenticationException.class, () ->
            authService.authenticate(
                new LoginRequest("test@example.com", "WrongPassword")
            )
        );

        verify(userRepository).save(testUser);
        assertEquals(1, testUser.getFailedLoginAttempts());
    }

    @Test
    void shouldLockAccountAfterFiveFailedAttempts() {
        // Arrange
        testUser.setFailedLoginAttempts(4); // 5th attempt will lock
        when(userRepository.findByEmail("test@example.com"))
            .thenReturn(Optional.of(testUser));
        when(passwordEncoder.matches("WrongPassword", testUser.getPassword()))
            .thenReturn(false);

        // Act
        assertThrows(AccountLockedException.class, () ->
            authService.authenticate(
                new LoginRequest("test@example.com", "WrongPassword")
            )
        );

        // Assert
        verify(userRepository).save(testUser);
        assertEquals(5, testUser.getFailedLoginAttempts());
        assertNotNull(testUser.getLockedUntil());
        assertTrue(testUser.getLockedUntil().isAfter(LocalDateTime.now()));
    }

    @Test
    void shouldRejectAuthenticationWhenAccountLocked() {
        // Arrange
        testUser.setFailedLoginAttempts(5);
        testUser.setLockedUntil(LocalDateTime.now().plusMinutes(30));
        when(userRepository.findByEmail("test@example.com"))
            .thenReturn(Optional.of(testUser));

        // Act & Assert
        AccountLockedException exception = assertThrows(
            AccountLockedException.class,
            () -> authService.authenticate(
                new LoginRequest("test@example.com", "ValidPassword123!")
            )
        );

        assertTrue(exception.getMessage().contains("locked"));
        verify(passwordEncoder, never()).matches(any(), any());
    }

    @Test
    void shouldResetFailedAttemptsOnSuccessfulLogin() {
        // Arrange
        testUser.setFailedLoginAttempts(3);
        when(userRepository.findByEmail("test@example.com"))
            .thenReturn(Optional.of(testUser));
        when(passwordEncoder.matches("ValidPassword123!", testUser.getPassword()))
            .thenReturn(true);
        when(jwtTokenProvider.generateToken(any(), any()))
            .thenReturn("jwt.token.here");

        // Act
        authService.authenticate(
            new LoginRequest("test@example.com", "ValidPassword123!")
        );

        // Assert
        assertEquals(0, testUser.getFailedLoginAttempts());
        assertNull(testUser.getLockedUntil());
    }
}
```

**JwtTokenProviderTest.java**:

```java
package com.example.auth.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.SignatureException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import java.lang.reflect.Field;
import java.security.KeyPair;
import java.security.PrivateKey;
import java.security.PublicKey;
import static org.junit.jupiter.api.Assertions.*;

class JwtTokenProviderTest {

    private JwtTokenProvider tokenProvider;

    @BeforeEach
    void setUp() throws Exception {
        tokenProvider = new JwtTokenProvider();

        // Use reflection to set expiration for testing
        Field expirationField = JwtTokenProvider.class.getDeclaredField("jwtExpiration");
        expirationField.setAccessible(true);
        expirationField.set(tokenProvider, 900000L); // 15 minutes

        tokenProvider.init();
    }

    @Test
    void shouldGenerateValidJwtToken() {
        // Act
        String token = tokenProvider.generateToken("user@example.com", 1L);

        // Assert
        assertNotNull(token);
        assertTrue(token.split("\\.").length == 3); // JWT has 3 parts
        assertTrue(tokenProvider.validateToken(token));
    }

    @Test
    void shouldExtractEmailFromToken() {
        // Arrange
        String token = tokenProvider.generateToken("user@example.com", 1L);

        // Act
        String email = tokenProvider.getEmailFromToken(token);

        // Assert
        assertEquals("user@example.com", email);
    }

    @Test
    void shouldIncludeJtiClaim() {
        // Arrange
        String token = tokenProvider.generateToken("user@example.com", 1L);

        // Act
        Claims claims = tokenProvider.getClaimsFromToken(token);

        // Assert
        assertNotNull(claims.get("jti"));
        assertTrue(claims.get("jti") instanceof String);
    }

    @Test
    void shouldRejectTamperedToken() {
        // Arrange
        String validToken = tokenProvider.generateToken("user@example.com", 1L);
        String tamperedToken = validToken.substring(0, validToken.length() - 10) + "TAMPERED!!";

        // Act & Assert
        assertFalse(tokenProvider.validateToken(tamperedToken));
    }

    @Test
    void shouldRejectExpiredToken() throws Exception {
        // Arrange - Create token with 1ms expiration
        Field expirationField = JwtTokenProvider.class.getDeclaredField("jwtExpiration");
        expirationField.setAccessible(true);
        expirationField.set(tokenProvider, 1L); // 1 millisecond

        String token = tokenProvider.generateToken("user@example.com", 1L);
        Thread.sleep(10); // Wait for expiration

        // Act & Assert
        assertFalse(tokenProvider.validateToken(token));
    }

    @Test
    void shouldUseDifferentJtiForEachToken() {
        // Arrange & Act
        String token1 = tokenProvider.generateToken("user@example.com", 1L);
        String token2 = tokenProvider.generateToken("user@example.com", 1L);

        // Assert
        Claims claims1 = tokenProvider.getClaimsFromToken(token1);
        Claims claims2 = tokenProvider.getClaimsFromToken(token2);

        assertNotEquals(claims1.get("jti"), claims2.get("jti"));
    }
}
```

**Dr. Test runs test suite**:

```bash
$ mvn test

Dr. Test: "Running comprehensive test suite..."

[INFO] Tests run: 8, Failures: 0, Errors: 0, Skipped: 0

AuthServiceTest
  shouldAuthenticateValidCredentials - PASSED
  shouldRejectInvalidPassword - PASSED
  shouldLockAccountAfterFiveFailedAttempts - PASSED
  shouldRejectAuthenticationWhenAccountLocked - PASSED
  shouldResetFailedAttemptsOnSuccessfulLogin - PASSED

JwtTokenProviderTest
  shouldGenerateValidJwtToken - PASSED
  shouldExtractEmailFromToken - PASSED
  shouldIncludeJtiClaim - PASSED
  shouldRejectTamperedToken - PASSED
  shouldRejectExpiredToken - PASSED
  shouldUseDifferentJtiForEachToken - PASSED

Coverage Report:
- AuthService.java: 98% coverage
- JwtTokenProvider.java: 95% coverage
- AuthController.java: 87% coverage

Dr. Test: "All tests passing! Edge cases covered!"
```

---

### Phase 6: Final Review & Deployment (Minutes 19-20)

**Developer commits**:

```bash
$ git add .
$ git commit -m "feat: Implement JWT authentication with Spring Security

- RS256 algorithm with RSA key pairs
- Account lockout after 5 failed attempts
- Rate limiting (5 req/15min per IP)
- Password complexity validation
- Comprehensive test suite (11 tests)
- Security logging and audit trail
- OWASP compliance"
```

**All agents perform pre-commit validation**:

```markdown
Guardian Val: "Final security check..."
PASS - RS256 algorithm
PASS - Rate limiting
PASS - Input validation
PASS - No secrets in code
Security Score: 92/100

Dr. Test: "Test coverage check..."
PASS - 11/11 tests passing
PASS - 95%+ coverage
PASS - Edge cases covered

Professor Research: "Best practices check..."
PASS - Follows Spring Security 6 patterns
PASS - OWASP compliance
PASS - Industry standard token expiration

Feature Planner: "SDLC completion check..."
Phase 1 (Research): COMPLETE
Phase 2 (Implementation): COMPLETE
Phase 3 (Security): COMPLETE
Phase 4 (Testing): COMPLETE

ALL CHECKS PASSED - Commit approved!
```

**Commit succeeds**:

```bash
[main 7a4f1c2] feat: Implement JWT authentication with Spring Security
 12 files changed, 847 insertions(+)
 create mode 100644 src/main/java/com/example/auth/security/JwtTokenProvider.java
 create mode 100644 src/main/java/com/example/auth/controller/AuthController.java
 create mode 100644 src/test/java/com/example/auth/security/JwtTokenProviderTest.java
 create mode 100644 src/test/java/com/example/auth/service/AuthServiceTest.java
```

---

## Demo Highlights

### 1. Feature Planning
- **Feature Planner** orchestrated entire SDLC in 4 phases
- Spawned specialized agents for each phase
- Identified dependencies upfront

### 2. Multi-AI Research
- **Maestro Sync** coordinated Claude, Gemini, GPT-4
- Caught CVE in older jjwt version (Gemini's web search)
- Unanimous consensus on RS256 vs HS256

### 3. Security Enforcement
- **Guardian Val** blocked commit with HS256
- **Ensemble decision** prevented technical debt
- Comprehensive OWASP validation

### 4. Test Coverage
- **Dr. Test** generated 11 comprehensive tests
- JUnit 5 + Mockito patterns
- 95%+ code coverage

### 5. Production Readiness
- RS256 with key management strategy
- Account lockout mechanism
- Rate limiting per IP
- Security audit logging
- K8s deployment guidance

---

## Takeaway: Before vs After

**Before Framework**:
- Developer might use HS256 (simpler, wrong for microservices)
- No rate limiting (vulnerable to brute force)
- Weak password policies
- Missing audit logging
- Manual security review (if at all)
- Result: Vulnerable authentication system

**With Framework**:
- RS256 enforced by Guardian Val
- Rate limiting + account lockout
- Strong password validation
- Comprehensive security logging
- Multi-AI consensus on critical decisions
- Result: Production-grade, secure authentication

**Time saved**: 4-6 hours of security research + testing
**Security incidents prevented**: Credential stuffing, brute force, token forgery
**Confidence**: Multi-AI validation ensures best practices
