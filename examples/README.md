# Multi-AI Framework Demo Examples

This directory contains comprehensive demonstration examples showcasing the framework across multiple programming languages and tech stacks. Each demo illustrates real-world security-critical scenarios where multi-agent orchestration prevents vulnerabilities and ensures production-ready code.

---

## Available Demos

### 1. PHP/Laravel - Payment Processing Integration
**File**: `DEMO_PHP_LARAVEL.md`

**Scenario**: Integrating Stripe payment processing into an e-commerce Laravel application

**What It Demonstrates**:
- Payment security (PCI-DSS compliance)
- Multi-agent workflow (research → implementation → validation → testing)
- Pre-commit hooks blocking insecure code
- Ensemble decision-making for critical security choices
- Adapter generation for language-specific validation

**Agents Featured**:
- Project Init (codebase-analyzer)
- Professor Research (research-specialist)
- Guardian Val (code-validator with php-validation adapter)
- Dr. Test (test-implementer with php-testing adapter)
- Maestro Sync (external-ai-coordinator)

**Key Security Vulnerabilities Caught**:
- Missing input validation (amount, customer_id)
- Missing exception handling (exposes sensitive errors)
- Missing rate limiting (brute force vulnerability)
- Using HS256 instead of RS256 initially
- No webhook signature verification

**Tech Stack**: PHP 8.2, Laravel 10, PHPUnit, Stripe SDK, Cashier

**Duration**: ~15 minutes

**Recommended For**: PHP developers, Laravel users, payment integration scenarios

---

### 2. Java/Spring Boot - JWT Authentication System
**File**: `DEMO_JAVA_SPRINGBOOT.md`

**Scenario**: Implementing JWT-based authentication for a microservices architecture

**What It Demonstrates**:
- Feature planning with SDLC phases
- Multi-AI consensus on architectural decisions (RS256 vs HS256)
- Security enforcement (blocking commits with critical vulnerabilities)
- Spring Security 6 patterns (SecurityFilterChain, no deprecated APIs)
- Comprehensive JUnit + Mockito test generation

**Agents Featured**:
- Feature Planner (feature-planner)
- Professor Research (java-research adapter)
- Guardian Val (java-validation adapter)
- Dr. Test (java-testing adapter with JUnit patterns)
- Maestro Sync (external-ai-coordinator)

**Key Security Vulnerabilities Caught**:
- Using HS256 (symmetric) instead of RS256 (asymmetric)
- Hardcoded JWT secret in application.properties
- Missing JWT ID (jti) claim for token revocation
- No rate limiting on login endpoint
- SQL injection potential in custom queries
- Missing password complexity validation
- No security event logging

**Tech Stack**: Java 17, Spring Boot 3.2, Spring Security 6, JPA/Hibernate, PostgreSQL, JUnit 5, Mockito

**Duration**: ~20 minutes

**Recommended For**: Java developers, Spring Boot users, microservices authentication, enterprise applications

---

### 3. Python/FastAPI - Async Data Processing API
**File**: `DEMO_PYTHON_FASTAPI.md`

**Scenario**: Building an async API for processing large CSV uploads with OAuth2 authentication

**What It Demonstrates**:
- Async/await security challenges (blocking I/O, race conditions)
- Background task orchestration (Celery + Redis)
- CSV injection prevention
- OAuth2 + JWT with proper password hashing
- Async testing with pytest-asyncio

**Agents Featured**:
- Professor Research (python-research adapter)
- Guardian Val (python-validation adapter)
- Dr. Test (python-testing adapter with pytest patterns)
- Maestro Sync (external-ai-coordinator)

**Key Security Vulnerabilities Caught**:
- CSV injection (formulas in cells: =cmd|'/c calc')
- No file size limit (DoS via memory exhaustion)
- Password comparison timing attack
- Plaintext password storage
- Weak token generation (email as token, no signature)
- SQL injection potential
- No rate limiting
- Synchronous CSV processing in async function (blocks event loop)
- No content-type validation

**Tech Stack**: Python 3.11+, FastAPI, SQLAlchemy (async), PostgreSQL, Pydantic, OAuth2, Celery, Redis, pytest, httpx

**Duration**: ~18 minutes

**Recommended For**: Python developers, FastAPI users, async programming, data processing APIs, high-performance applications

---

### 4. TypeScript/React/Next.js - Dashboard with SSR & Authentication
**File**: `DEMO_TYPESCRIPT_REACT.md`

**Scenario**: Building a customer dashboard with server-side rendering, API routes, and secure authentication

**What It Demonstrates**:
- Next.js 14 App Router security (RSC vs Client Components)
- XSS prevention (dangerouslySetInnerHTML risks)
- Server Actions vs API Routes
- Database sessions vs JWT sessions
- Zod runtime validation with TypeScript
- React component testing with Testing Library

**Agents Featured**:
- Professor Research (typescript-research adapter)
- Guardian Val (typescript-validation adapter)
- Dr. Test (typescript-testing adapter with Jest patterns)
- Maestro Sync (external-ai-coordinator)

**Key Security Vulnerabilities Caught**:
- XSS via dangerouslySetInnerHTML (user-controlled HTML)
- No authentication check in Server Actions
- Plaintext password comparison
- JWT sessions (can't revoke compromised tokens)
- SQL injection potential
- Missing rate limiting
- No CSRF protection verification
- No input validation on Server Actions
- Sensitive data over-fetching
- No CSP headers

**Tech Stack**: Next.js 14 (App Router), TypeScript, React Server Components, NextAuth.js, Prisma, PostgreSQL, Zod, Jest, Testing Library

**Duration**: ~20 minutes

**Recommended For**: TypeScript developers, React/Next.js users, full-stack JavaScript developers, SaaS dashboards

---

## How to Use These Demos

### For Framework Presentations
1. Choose a demo that matches your audience's tech stack
2. Walk through the scenario (introduce the problem)
3. Show how agents catch vulnerabilities (the "before" code)
4. Demonstrate multi-agent orchestration (consensus, blocking commits)
5. Reveal the secure "after" code
6. Highlight time/money saved, vulnerabilities prevented

### For Developers Learning the Framework
1. Read the demo in your preferred language
2. Notice the agent personalities and catchphrases
3. Observe the hooks in action (pre-commit, post-tool)
4. Study the security vulnerabilities caught (learn from mistakes)
5. Try implementing a similar feature in your own project

### For Security Training
1. Use the "before" code as vulnerability examples
2. Discuss the security score progression (18/100 → 94/100)
3. Explain the real-world impact of each vulnerability
4. Show how automated validation catches human errors
5. Highlight the multi-AI consensus for critical decisions

---

## Common Patterns Across All Demos

### 1. Multi-Agent Orchestration
Every demo shows:
- **Research phase**: Professor Research gathers best practices
- **Implementation phase**: Developer writes initial code
- **Validation phase**: Guardian Val catches vulnerabilities
- **Testing phase**: Dr. Test generates comprehensive tests
- **Consensus phase**: Maestro Sync coordinates external AIs

### 2. Security-First Approach
All demos demonstrate:
- Commit blocking when critical vulnerabilities detected
- Ensemble decision-making for security-critical choices
- Pre-commit hooks preventing insecure code from shipping
- Security scoring (0-100) with clear thresholds

### 3. Language-Specific Adapters
Each demo uses adapters for:
- **Validation**: Language-specific security patterns (e.g., php-validation, java-validation)
- **Testing**: Framework-specific test patterns (e.g., PHPUnit, JUnit, pytest)
- **Research**: Language best practices and latest features

### 4. Production-Ready Code
Final implementations include:
- Input validation (schema validation, type safety)
- Rate limiting (prevent brute force, DoS)
- Proper password hashing (bcrypt, argon2)
- Authentication + Authorization checks
- Comprehensive test coverage (90%+)
- Security headers (CSP, HSTS, X-Frame-Options)

---

## Mapping Demos to Use Cases

| Use Case | Recommended Demo | Why |
|----------|------------------|-----|
| E-commerce | PHP/Laravel | Payment processing, PCI-DSS compliance |
| Microservices | Java/Spring Boot | JWT auth, distributed systems |
| Data APIs | Python/FastAPI | Async processing, high performance |
| SaaS Dashboards | TypeScript/React | SSR, modern frontend security |
| Financial Services | Java/Spring Boot | Enterprise security, compliance |
| Startups | Python/FastAPI or TypeScript/React | Fast iteration, modern stack |
| Government/Healthcare | Java/Spring Boot or PHP/Laravel | Compliance requirements |
| ML/AI APIs | Python/FastAPI | Async, data processing |

---

## Security Vulnerabilities Index

### By Severity

#### Critical (CVSS 9.0-10.0)
- **XSS** (TypeScript demo) - Can steal session cookies, perform actions as user
- **CSV Injection** (Python demo) - Remote code execution on victim's machine
- **Unauthenticated API** (TypeScript, Python demos) - Unauthorized data access
- **Plaintext Passwords** (All demos) - Credential exposure in database breach
- **Token Forgery** (Java, Python demos) - Complete authentication bypass

#### High (CVSS 7.0-8.9)
- **SQL Injection** (All demos) - Database compromise
- **Missing Rate Limiting** (All demos) - Brute force, DoS attacks
- **Missing Input Validation** (All demos) - Type confusion, injection
- **No Token Revocation** (Java, TypeScript demos) - Compromised tokens remain valid

#### Medium (CVSS 4.0-6.9)
- **Missing CORS** (Python, TypeScript demos) - Unauthorized cross-origin requests
- **Weak Password Policy** (All demos) - Easy password cracking
- **No Security Logging** (PHP, Java demos) - No audit trail

### By Attack Vector

| Attack Type | Demos Featuring | Prevention Method |
|-------------|-----------------|-------------------|
| XSS | TypeScript | ReactMarkdown, no dangerouslySetInnerHTML |
| CSV Injection | Python | Sanitize cells starting with =, +, -, @ |
| SQL Injection | All | ORM (Prisma, JPA, Eloquent) parameterized queries |
| Authentication Bypass | Java, Python, TypeScript | JWT validation, session checks |
| Brute Force | All | Rate limiting (5-10 req/15min) |
| DoS (Large Files) | Python | File size limits (50MB max) |
| CSRF | TypeScript | Server Actions (automatic protection) |
| Password Cracking | All | Bcrypt/Argon2, complexity requirements |
| Token Forgery | Java, Python | RS256/HMAC-SHA256 signatures |

---

## Agent Personality Reference

### Professor Research
- **Personality**: Academic, thorough, loves best practices
- **Communication style**: "According to the documentation..."
- **Strengths**: Finding official patterns, researching standards
- **Appears in**: All demos

### Guardian Val
- **Personality**: Strict security officer, zero-tolerance for vulnerabilities
- **Communication style**: "Not on my watch!" / "Security first, features second!"
- **Strengths**: OWASP validation, blocking commits, ensemble decisions
- **Appears in**: All demos

### Dr. Test
- **Personality**: Meticulous scientist, edge-case obsessed
- **Communication style**: "But what if..." / "If it's not tested, it doesn't work!"
- **Strengths**: Comprehensive test generation, coverage analysis
- **Appears in**: All demos

### Maestro Sync
- **Personality**: Orchestra conductor, diplomatic consensus builder
- **Communication style**: "Let's hear from all perspectives..." / "Let's align on..."
- **Strengths**: Multi-AI coordination (Claude, Gemini, GPT-4)
- **Appears in**: All demos

### Feature Planner
- **Personality**: Strategic project manager, SDLC thinker
- **Communication style**: "Let's break this down into phases..."
- **Strengths**: Sprint planning, dependency identification
- **Appears in**: Java/Spring Boot demo

---

## Next Steps

1. **Choose a demo** that matches your tech stack
2. **Read through the scenario** to understand the problem
3. **Study the vulnerabilities** caught by Guardian Val
4. **Examine the secure implementation** after fixes
5. **Review the test suite** generated by Dr. Test
6. **Try implementing** a similar feature in your project using the framework

For questions or to contribute additional demos, see the main README.md in the repository root.

---

**Remember**: These demos show realistic scenarios with real vulnerabilities. The "before" code examples are intentionally insecure to demonstrate the framework's value. Never use the "before" code in production!
