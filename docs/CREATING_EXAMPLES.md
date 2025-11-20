# Creating Language-Agnostic Examples

**Version**: 1.0
**Date**: 2025-11-08
**Purpose**: Guidelines for writing effective, language-agnostic demo examples that showcase the multi-AI framework

---

## Table of Contents

1. [Introduction](#introduction)
2. [Philosophy of Language-Agnostic Examples](#philosophy-of-language-agnostic-examples)
3. [Example Structure Standards](#example-structure-standards)
4. [Writing Guidelines](#writing-guidelines)
5. [The Before/After Pattern](#the-beforeafter-pattern)
6. [Agent Personality Consistency](#agent-personality-consistency)
7. [Security-First Examples](#security-first-examples)
8. [Multi-Language Implementation](#multi-language-implementation)
9. [Testing Your Examples](#testing-your-examples)
10. [Common Pitfalls](#common-pitfalls)
11. [Example Checklist](#example-checklist)

---

## Introduction

### Purpose of Demo Examples

Demo examples serve multiple critical purposes in the multi-AI framework:

1. **Education**: Teach developers how agents work together
2. **Sales**: Demonstrate value to potential users
3. **Reference**: Provide templates for new language implementations
4. **Testing**: Validate that the framework works as intended
5. **Documentation**: Show real-world application of abstract concepts

### What Makes a Good Example

**Good examples are**:
- Realistic (real-world scenarios, not toy problems)
- Security-focused (highlight vulnerabilities prevented)
- Multi-agent (showcase orchestration, not single agents)
- Measurable (quantify time/money saved, vulnerabilities caught)
- Language-transferable (patterns work across languages)

**Good examples are NOT**:
- Trivial ("Hello World" apps)
- Language-specific (unless demonstrating language features)
- Feature tours (listing capabilities without context)
- Overly complex (requiring domain expertise to understand)

---

## Philosophy of Language-Agnostic Examples

### Core Principle: Patterns Over Syntax

The framework is **language-agnostic** by design. Examples should focus on:

**✅ Universal Patterns**:
- Input validation (all languages need this)
- Authentication/authorization (universal security concern)
- Error handling (language syntax varies, pattern doesn't)
- Rate limiting (concept applies everywhere)
- Testing strategies (frameworks differ, principles don't)

**❌ Language-Specific Features**:
- Decorators in Python (unless comparing to Java annotations)
- Traits in PHP (unless comparing to mixins/interfaces)
- Generics in Java/TypeScript (unless that's the demo focus)

### The Adapter Pattern in Examples

**Template Structure**:
```markdown
## Scenario
[Language-neutral problem description]

## Before Framework
[Show vulnerable code in target language]

## Agent Workflow
[Show agent orchestration - language-agnostic]

## After Framework
[Show secure code in target language]

## Vulnerabilities Prevented
[Security issues caught - universal patterns]
```

**Example**: Payment processing

**Universal pattern**:
1. Research → Find payment SDK best practices
2. Validate → Check for missing input validation
3. Test → Generate edge case tests
4. Block → Prevent commit if critical issues found

**Language variations**:
- PHP: Laravel Cashier + Stripe SDK
- Python: FastAPI + Stripe SDK
- Java: Spring Boot + Stripe SDK
- TypeScript: Next.js API routes + Stripe SDK

**The workflow is identical**, only implementation syntax changes.

---

## Example Structure Standards

### Required Sections

Every demo example must include these sections:

#### 1. Header Block

```markdown
# [Emoji] Real-World Framework Demo: [Feature Name]

**Scenario**: [One-sentence problem description]

**Challenge**: [Why this is difficult/critical]

**Solution**: [How framework solves it]

**Duration**: ~[X] minutes

**Tech Stack**: [Language/Framework] (but framework works with any language!)
```

**Example**:
```markdown
# 🎬 Real-World Framework Demo: Secure Payment Integration

**Scenario**: A developer needs to add Stripe payment processing to an e-commerce application

**Challenge**: Payment processing is security-critical. One mistake could expose customer data or enable fraud.

**Solution**: The Multi-AI Framework orchestrates specialized agents to ensure a secure, well-tested implementation.

**Duration**: ~15 minutes

**Tech Stack**: PHP/Laravel (but framework works with any language!)
```

#### 2. Meet the Agents

Introduce agents with consistent personalities:

```markdown
## 🎭 Meet the Agents

### 🎓 Professor Research (research-specialist)
**Personality**: Academic, thorough, loves best practices
**Role**: Researches best practices and patterns
**Skill**: Enhanced with `{language}-research` adapter
**Catchphrase**: "According to the documentation..."

### 🛡️ Guardian Val (code-validator)
**Personality**: Strict security officer, zero-tolerance for vulnerabilities
**Role**: Validates code against security patterns
**Skill**: Enhanced with `{language}-validation` adapter
**Catchphrase**: "Not on my watch!"

[... other agents ...]
```

#### 3. The Journey (Act Structure)

Break the demo into narrative acts:

```markdown
## 📋 Demo Script: The Journey

### Act 1: Discovery (Minutes 1-3)
[Agent analyzes project, identifies gaps]

### Act 2: Research & Planning (Minutes 4-6)
[Research agent finds best practices, external AI validates]

### Act 3: Implementation (Minutes 7-10)
[Developer implements, validation catches issues]

### Act 4: Fixing Issues (Minutes 11-12)
[Developer fixes with agent guidance]

### Act 5: Comprehensive Testing (Minutes 13-14)
[Test agent generates and runs tests]

### Act 6: Final Review & Commit (Minutes 15)
[All agents approve, commit succeeds]
```

#### 4. Demo Highlights

Summarize what was demonstrated:

```markdown
## 🎯 Demo Highlights

### 1. Hooks in Action
- Pre-submit hooks blocked insecure commit
- Post-tool hooks triggered security scans
- Post-commit hooks generated session summary

### 2. Multi-Agent Orchestration
- Research → Validation → Testing workflow
- Ensemble decision for critical security choice

### 3. Skills Enhancing Agents
- `{language}-validation`: [X] lines, [Y] security patterns
- `{language}-testing`: [X] lines, test framework patterns

### 4. Real Security Value
- [X] critical vulnerabilities caught before commit
- [Standard] compliance enforced (PCI-DSS, OWASP, etc.)
- [Security measure] added
```

#### 5. Audience Takeaway

Show before/after value:

```markdown
## 💡 Audience Takeaway

**Before Framework**:
- Developer writes code manually
- Might miss [security issue]
- Might forget [best practice]
- Manual review (if it happens at all)
- **Result**: [Bad outcome]

**With Framework**:
- [Agent] catches [issue] immediately
- [Agent] generates [artifact]
- Commit blocked until issues fixed
- **Result**: [Good outcome]

**Time saved**: [X] hours
**Money saved**: [$ or risk prevented]
**Confidence gained**: Priceless
```

### Optional Sections

**Alternative Scenarios**:
```markdown
## 🔄 Alternative Demo Scenarios

### Scenario 2: "The Bug That Almost Shipped"
[Quick alternative storyline]

### Scenario 3: "Upgrading a Legacy API"
[Another variation]
```

---

## Writing Guidelines

### 1. Start with the Problem, Not the Solution

**❌ Wrong**:
> "The framework has a code-validator agent that checks for security issues..."

**✅ Right**:
> "Payment processing is security-critical. One SQL injection vulnerability could expose thousands of customer credit cards. Let's see how the framework prevents this..."

### 2. Use Concrete Numbers

**❌ Vague**:
> "The framework catches many vulnerabilities"

**✅ Specific**:
> "Guardian Val caught 3 critical and 1 high-severity vulnerability in just 87 lines of payment code"

### 3. Show, Don't Tell

**❌ Abstract**:
> "The validation agent checks security patterns"

**✅ Concrete**:
```markdown
🛡️ Guardian Val: "Not on my watch!"

❌ SEVERITY: CRITICAL - Missing input validation
   Line 15: $request->amount is not validated
   Risk: User could submit negative amounts or $999,999,999
   Fix: Add validation rules
```

### 4. Maintain Agent Personalities

Each agent should have consistent voice:

**Professor Research**: Academic, thorough
```markdown
🎓 Professor Research: "According to the documentation..."

Research Report: JWT Authentication Best Practices
==================================================

Key Findings:
1. RFC 7519 specifies JWT standard
2. OWASP recommends RS256 over HS256 for asymmetric security
3. Always validate signature, issuer, audience, expiration
```

**Guardian Val**: Security officer, strict but helpful
```markdown
🛡️ Guardian Val: "Not on my watch!"

CRITICAL ISSUES FOUND:

❌ Using HS256 (symmetric) instead of RS256 (asymmetric)
   Risk: Shared secret compromise exposes all tokens
   Fix: Use RS256 with private/public key pair
```

**Dr. Test**: Meticulous scientist, edge-case obsessed
```markdown
🔬 Dr. Test: "But what if the user does..."

Test Plan:
1. Happy path (valid token)
2. Edge case: Expired token
3. Edge case: Malformed token
4. Edge case: Valid token, wrong issuer
5. Security: Token with modified claims
6. Performance: 10,000 validations per second
```

### 5. Use Placeholders for Language-Agnostic Text

Use placeholders from `docs/PLACEHOLDER_SYSTEM.md`:

**❌ Language-specific**:
```markdown
Run phpcs to check code quality
```

**✅ Language-agnostic**:
```markdown
Run {linter} to check code quality against {language-standard}
```

### 6. Provide Multi-Language Examples for Universal Patterns

When showing code, include 2-3 language variants:

```markdown
### Security Pattern: Input Validation

**PHP (Laravel)**:
```php
$validated = $request->validate([
    'amount' => 'required|numeric|min:100|max:100000'
]);
```

**Python (FastAPI)**:
```python
class PaymentRequest(BaseModel):
    amount: int = Field(ge=100, le=100000)

@app.post("/payment")
async def create_payment(request: PaymentRequest):
    # amount is validated by Pydantic
```

**Java (Spring Boot)**:
```java
public class PaymentRequest {
    @Min(100)
    @Max(100000)
    private Integer amount;
}

@PostMapping("/payment")
public ResponseEntity<?> createPayment(@Valid @RequestBody PaymentRequest request)
```

---

## The Before/After Pattern

### Structure

Every example should show:

1. **Before**: Vulnerable/incomplete code
2. **Agent Intervention**: What agents catch
3. **After**: Secure/complete code
4. **Metrics**: Quantified improvement

### Before Code Requirements

**Must be**:
- Realistic (code developers actually write)
- Vulnerable (demonstrate real security issues)
- Close to working (not obviously broken)
- Relatable (common mistakes)

**Example: Before Code**:

```php
// PaymentController.php (BEFORE)
public function createPayment(Request $request)
{
    Stripe::setApiKey(env('STRIPE_SECRET_KEY'));

    // Direct use of user input - NO VALIDATION
    $paymentIntent = PaymentIntent::create([
        'amount' => $request->amount,
        'currency' => 'usd',
        'customer' => $request->customer_id,
    ]);

    // No error handling - exceptions expose sensitive data
    return response()->json([
        'clientSecret' => $paymentIntent->client_secret
    ]);
}
```

**Why this is good "before" code**:
- Looks reasonable at first glance
- Actually creates a payment (functional)
- Has 2 critical vulnerabilities (no validation, no error handling)
- Easy to understand what's missing

### Agent Intervention Requirements

**Must show**:
- Which agent caught the issue
- Agent's personality/catchphrase
- Specific line numbers and code references
- Severity level (CRITICAL, HIGH, MEDIUM, LOW)
- Risk explanation (why this matters)
- Concrete fix suggestion (how to resolve)

**Example: Agent Intervention**:

```markdown
🛡️ Guardian Val: "Not on my watch!"

🔍 Security Analysis: PaymentController.php

CRITICAL ISSUES FOUND:

❌ SEVERITY: CRITICAL - Missing input validation
   Line 15: $request->amount is not validated
   Risk: User could submit negative amounts or $999,999,999
   Impact: Financial loss, fraudulent transactions
   Fix: Add validation rules:

   $validated = $request->validate([
       'amount' => 'required|numeric|min:100|max:100000',
       'customer_id' => 'required|exists:customers,stripe_id'
   ]);

❌ SEVERITY: CRITICAL - Exception handling missing
   Line 17: PaymentIntent::create() can throw exceptions
   Risk: Stripe API errors expose sensitive data to users
   Impact: Information disclosure, stack traces visible
   Fix: Wrap in try-catch, log securely, return generic error

Security Score: 18/100 ❌ MUST FIX BEFORE COMMIT
```

**Why this is good intervention**:
- Agent personality maintained ("Not on my watch!")
- Specific line numbers (15, 17)
- Clear severity (CRITICAL)
- Real-world risk explanation
- Actionable fix suggestions
- Quantified score (18/100)

### After Code Requirements

**Must be**:
- Secure (all critical issues fixed)
- Production-ready (includes error handling, logging, etc.)
- Well-commented (explain security decisions)
- Testable (structure allows testing)

**Example: After Code**:

```php
// PaymentController.php (AFTER)
public function createPayment(Request $request)
{
    // ✅ Input validation
    $validated = $request->validate([
        'amount' => 'required|numeric|min:100|max:100000',
        'customer_id' => 'required|exists:customers,stripe_id'
    ]);

    try {
        Stripe::setApiKey(env('STRIPE_SECRET_KEY'));

        $paymentIntent = PaymentIntent::create([
            'amount' => $validated['amount'],
            'currency' => 'usd',
            'customer' => $validated['customer_id'],
        ]);

        return response()->json([
            'clientSecret' => $paymentIntent->client_secret
        ]);

    } catch (\Stripe\Exception\ApiErrorException $e) {
        // ✅ Secure error handling
        Log::error('Stripe payment failed', [
            'customer_id' => $validated['customer_id'],
            'error' => $e->getMessage()
        ]);

        return response()->json([
            'error' => 'Payment processing failed. Please try again.'
        ], 500);
    }
}
```

**Why this is good "after" code**:
- All vulnerabilities fixed
- Comments highlight changes (✅)
- Production-ready (logging, error handling)
- Uses validated data only
- Generic error messages (no info disclosure)

### Metrics Requirements

**Must include**:
- Security score improvement
- Vulnerabilities caught (by severity)
- Time saved estimate
- Lines of code added/changed
- Test coverage percentage

**Example: Metrics**:

```markdown
## Results

**Security Improvement**:
- Before: 18/100 (2 critical, 1 high vulnerability)
- After: 98/100 (all critical issues resolved)

**Code Changes**:
- Lines added: 12
- Lines modified: 3
- Files changed: 1

**Testing**:
- Tests generated: 6
- Coverage: 95%

**Time Saved**:
- Manual security review: ~2 hours
- Test writing: ~1 hour
- Total: ~3 hours saved

**Value**:
- Prevented: SQL injection, information disclosure
- Compliance: PCI-DSS Level 1 requirement met
```

---

## Agent Personality Consistency

### Agent Registry

Use these exact personalities across all examples:

#### Professor Research
- **Emoji**: 🎓
- **Personality**: Academic, thorough, loves best practices
- **Communication**: Formal, citation-heavy, educational
- **Catchphrase**: "According to the documentation..."
- **Strengths**: Research, finding official patterns, standards
- **Example dialogue**:
  ```markdown
  🎓 Professor Research: "According to the documentation..."

  Research Report: [Topic]
  =====================

  Key Findings:
  1. [Official source] specifies [standard]
  2. [Organization] recommends [practice]
  3. [Study/benchmark] shows [data]

  Recommended Approach:
  - [Step 1]
  - [Step 2]
  ```

#### Guardian Val
- **Emoji**: 🛡️
- **Personality**: Strict security officer, zero-tolerance
- **Communication**: Direct, severity-focused, blocking
- **Catchphrase**: "Not on my watch!" / "Security first, features second!"
- **Strengths**: OWASP validation, blocking commits, ensemble decisions
- **Example dialogue**:
  ```markdown
  🛡️ Guardian Val: "Not on my watch!"

  CRITICAL ISSUES FOUND:

  ❌ SEVERITY: CRITICAL - [Issue]
     Line [X]: [Code]
     Risk: [Consequence]
     Fix: [Solution]

  Security Score: [X]/100 ❌ MUST FIX BEFORE COMMIT
  ```

#### Dr. Test
- **Emoji**: 🔬
- **Personality**: Meticulous scientist, edge-case obsessed
- **Communication**: Systematic, checklist-oriented, thorough
- **Catchphrase**: "But what if..." / "If it's not tested, it doesn't work!"
- **Strengths**: Test generation, coverage analysis, edge cases
- **Example dialogue**:
  ```markdown
  🔬 Dr. Test: "But what if the user does..."

  Test Plan:
  1. Happy path: [Scenario]
  2. Edge case: [Scenario]
  3. Error case: [Scenario]
  4. Security: [Scenario]

  Generating tests... ✅

  Coverage Report:
  - [File]: [X]% coverage
  - Missing: [Areas]
  ```

#### Maestro Sync
- **Emoji**: 🎼
- **Personality**: Orchestra conductor, diplomatic
- **Communication**: Collaborative, consensus-building
- **Catchphrase**: "Let's hear from all perspectives..." / "Let's align on..."
- **Strengths**: Multi-AI coordination, consensus building
- **Example dialogue**:
  ```markdown
  🎼 Maestro Sync: "Let's hear from all perspectives..."

  Coordinating external AIs...
  - Claude: [Opinion] ✅
  - Gemini: [Opinion] ✅
  - GPT-4: [Opinion] ✅

  Consensus Report:
  - ✅ All AIs agree: [Decision]
  - ⚠️ [AI] found: [New information]

  Updated Recommendation: [Action]
  ```

#### Feature Planner
- **Emoji**: 🎯
- **Personality**: Strategic project manager, SDLC thinker
- **Communication**: Phase-oriented, dependency-aware
- **Catchphrase**: "Let's break this down into phases..."
- **Strengths**: Sprint planning, dependency identification
- **Example dialogue**:
  ```markdown
  🎯 Feature Planner: "Let's break this down into phases..."

  Feature: [Name]

  Phase 1: Foundation (Sprint 1)
  - [Task 1]
  - [Task 2]

  Phase 2: Implementation (Sprint 2)
  - [Task 3]
  - [Task 4]

  Dependencies:
  - Phase 2 requires Phase 1 completion
  ```

### Personality Guidelines

**Do**:
- ✅ Use agent's emoji consistently
- ✅ Include agent's catchphrase in first appearance
- ✅ Maintain communication style throughout
- ✅ Show agent's strengths through actions
- ✅ Give agents distinct voices

**Don't**:
- ❌ Mix agent personalities (Guardian Val being academic)
- ❌ Use generic "Agent says..." format
- ❌ Make agents sound identical
- ❌ Skip catchphrases (they build character)
- ❌ Use wrong emoji for agent

---

## Security-First Examples

### Why Security-Focused?

Security examples are:
1. **High stakes** - Real consequences (data breaches, fraud)
2. **Measurable** - Clear before/after metrics
3. **Universal** - SQL injection exists in all languages
4. **Demonstrable** - Easy to show value
5. **Attention-grabbing** - People care about security

### Required Security Elements

Every example must include:

#### 1. At Least 3 Security Vulnerabilities

**Categories**:
- Input validation (OWASP A03)
- Authentication/authorization (OWASP A01, A07)
- Cryptographic failures (OWASP A02)
- Injection (OWASP A03)
- Security logging (OWASP A09)

**Severity mix**:
- At least 1 CRITICAL (CVSS 9.0-10.0)
- At least 1 HIGH (CVSS 7.0-8.9)
- Optional MEDIUM/LOW for completeness

#### 2. OWASP Top 10 Mapping

Map vulnerabilities to OWASP Top 10:

```markdown
## Security Vulnerabilities Prevented

| Issue | OWASP | Severity | Impact |
|-------|-------|----------|--------|
| Missing input validation | A03 - Injection | Critical | SQL injection, fraud |
| No rate limiting | A07 - Identification Failures | High | Brute force attacks |
| Plaintext passwords | A02 - Cryptographic Failures | Critical | Credential exposure |
```

#### 3. Compliance References

Reference compliance standards:

**Common standards**:
- PCI-DSS (payment processing)
- HIPAA (healthcare data)
- GDPR (EU privacy)
- SOC 2 (security controls)
- ISO 27001 (information security)

**Example**:
```markdown
## Compliance Impact

**PCI-DSS Requirements Met**:
- ✅ Requirement 6.5.1: Injection flaws prevented
- ✅ Requirement 6.5.3: Insecure crypto avoided (bcrypt)
- ✅ Requirement 6.5.10: Logging implemented

**Without framework**: PCI-DSS audit failure, fines up to $500,000/month
**With framework**: Compliant from day one
```

#### 4. Real-World Impact

Quantify the impact:

```markdown
## Real-World Impact

**Prevented Vulnerabilities**:
- SQL Injection → Could expose 50,000 customer records
- No rate limiting → Brute force attack on login (credential stuffing)
- Plaintext passwords → Database breach exposes all passwords

**Financial Impact**:
- Average data breach cost: $4.45M (IBM 2023)
- PCI-DSS fine: Up to $500K/month
- Customer trust: Priceless

**Time to Exploit**:
- SQL injection: Minutes (automated scanners)
- Brute force: Hours (credential stuffing lists)
- Password breach: Seconds (if database leaked)
```

### Security Example Template

```markdown
## Security Analysis

### Vulnerabilities in "Before" Code

#### 1. [Vulnerability Name] - SEVERITY: [CRITICAL/HIGH/MEDIUM/LOW]

**Location**: Line [X]
**Code**:
```[language]
[Vulnerable code snippet]
```

**Issue**: [What's wrong]
**Risk**: [What could happen]
**OWASP**: [OWASP category]
**CVE/CWE**: [If applicable]
**Exploit**: [How to exploit]
**Impact**: [Consequences]

**Fix**:
```[language]
[Secure code snippet]
```

**Why this works**: [Explanation]

[Repeat for each vulnerability]

### Security Score Progression

- **Initial**: 18/100 (2 critical, 1 high)
- **After fixes**: 94/100 (all critical resolved)
- **After testing**: 98/100 (edge cases covered)

### Guardian Val's Final Report

```markdown
🛡️ Guardian Val: "Excellent work!"

Final Security Audit:
✅ All critical vulnerabilities resolved
✅ OWASP Top 10 compliance
✅ PCI-DSS requirements met
✅ Comprehensive test coverage (95%)
✅ Security logging implemented

Approved for production deployment! 🎉
```
```

---

## Multi-Language Implementation

### When to Show Multiple Languages

**Show multiple languages when**:
1. Demonstrating language-agnostic patterns
2. Comparing framework syntax (validation rules, etc.)
3. Showing universal security vulnerabilities
4. Teaching adapter creation

**Use single language when**:
1. Deep-dive into language-specific features
2. Framework-specific patterns (Laravel, Spring Boot)
3. Primary demo for sales/education

### Multi-Language Pattern Structure

```markdown
## [Universal Pattern Name]

This pattern applies across all languages with minor syntax variations.

### Pattern Overview

[Language-agnostic description]

### Implementation by Language

#### PHP (Laravel)
```php
[PHP implementation]
```

**Key points**:
- [PHP-specific note]
- [Framework feature used]

#### Python (FastAPI)
```python
[Python implementation]
```

**Key points**:
- [Python-specific note]
- [Type hints, async/await, etc.]

#### Java (Spring Boot)
```java
[Java implementation]
```

**Key points**:
- [Java-specific note]
- [Annotations, dependency injection, etc.]

#### TypeScript (Next.js)
```typescript
[TypeScript implementation]
```

**Key points**:
- [TypeScript-specific note]
- [Server Actions, RSC, etc.]

### Universal Takeaway

[What's the same across all languages]
```

### Example: Input Validation Pattern

```markdown
## Input Validation Pattern

All web frameworks provide request validation to prevent injection attacks and data integrity issues.

### Pattern Overview

1. Define validation rules (type, range, format)
2. Apply rules before processing
3. Return structured errors if validation fails
4. Use validated data only in business logic

### Implementation by Language

#### PHP (Laravel)
```php
$validated = $request->validate([
    'amount' => 'required|numeric|min:100|max:100000',
    'email' => 'required|email|max:255'
]);

// Use $validated['amount'], not $request->amount
```

**Key points**:
- Laravel's validator returns array of validated data
- Rules are declarative (pipe-separated)
- Automatic HTTP 422 response on failure

#### Python (FastAPI)
```python
from pydantic import BaseModel, Field, EmailStr

class PaymentRequest(BaseModel):
    amount: int = Field(ge=100, le=100000)
    email: EmailStr

@app.post("/payment")
async def create_payment(request: PaymentRequest):
    # request.amount is already validated
```

**Key points**:
- Pydantic models provide runtime validation
- Type hints + constraints (ge=greater or equal)
- Automatic HTTP 422 response with detailed errors

#### Java (Spring Boot)
```java
public class PaymentRequest {
    @NotNull
    @Min(100)
    @Max(100000)
    private Integer amount;

    @NotNull
    @Email
    private String email;
}

@PostMapping("/payment")
public ResponseEntity<?> createPayment(@Valid @RequestBody PaymentRequest request) {
    // request.getAmount() is validated
}
```

**Key points**:
- Bean Validation (JSR 380) annotations
- @Valid triggers validation
- Automatic HTTP 400 response with MethodArgumentNotValidException

#### TypeScript (Next.js)
```typescript
import { z } from 'zod';

const paymentSchema = z.object({
  amount: z.number().min(100).max(100000),
  email: z.string().email()
});

export async function POST(request: Request) {
  const body = await request.json();
  const validated = paymentSchema.parse(body); // Throws if invalid

  // Use validated.amount
}
```

**Key points**:
- Zod provides runtime + compile-time validation
- TypeScript types inferred from schema
- Throws ZodError with structured details

### Universal Takeaway

**Pattern**: Define schema → Validate input → Use validated data
**Security**: Prevents type confusion, injection, malformed data
**Frameworks**: All languages have validation libraries (Laravel, Pydantic, Bean Validation, Zod)
**Agent role**: Guardian Val checks that validation is present and comprehensive
```

---

## Testing Your Examples

### Pre-Publication Checklist

Before adding an example to the repository:

#### 1. Narrative Check
- [ ] Scenario is realistic and relatable
- [ ] Problem is clearly stated in first 2 paragraphs
- [ ] Each act has clear purpose and outcome
- [ ] Demo flows logically from discovery → resolution
- [ ] Duration estimate is accurate

#### 2. Agent Check
- [ ] At least 3 agents participate
- [ ] Each agent has distinct voice/personality
- [ ] Catchphrases used correctly
- [ ] Agent emojis are consistent
- [ ] No agent personality contradictions

#### 3. Security Check
- [ ] At least 3 vulnerabilities demonstrated
- [ ] At least 1 CRITICAL severity issue
- [ ] OWASP Top 10 mapping included
- [ ] Before code is realistic (not obviously broken)
- [ ] After code is production-ready
- [ ] Security score progression shown (before/after)

#### 4. Code Check
- [ ] Before code compiles/runs (vulnerable but functional)
- [ ] After code is production-ready
- [ ] Line numbers referenced are accurate
- [ ] Code comments explain security decisions (✅)
- [ ] Syntax highlighting is correct

#### 5. Multi-Agent Orchestration Check
- [ ] Shows agent-to-agent handoff
- [ ] Demonstrates hooks (pre-commit, post-tool, etc.)
- [ ] Includes ensemble decision (if applicable)
- [ ] Shows external AI coordination (if applicable)
- [ ] Workflow is clear (Research → Validate → Test → Deploy)

#### 6. Metrics Check
- [ ] Time saved estimate included
- [ ] Security score quantified (X/100)
- [ ] Vulnerabilities counted (by severity)
- [ ] Test coverage percentage shown
- [ ] Lines of code added/changed counted

#### 7. Language-Agnostic Check
- [ ] Uses placeholders where appropriate ({linter}, {test-framework})
- [ ] Patterns are universal (not language-specific)
- [ ] Could be adapted to other languages easily
- [ ] References PLACEHOLDER_SYSTEM.md for consistency

#### 8. Documentation Check
- [ ] All sections from template included
- [ ] Markdown formatting is correct
- [ ] Links to other docs work
- [ ] Table of contents (if >500 lines)
- [ ] Clear next steps for reader

### Testing with Real Users

#### Alpha Testing (Internal)
1. Read through example yourself
2. Ask: "Would I be convinced by this?"
3. Time yourself - is duration accurate?
4. Check for typos, broken links, formatting issues

#### Beta Testing (Early Adopters)
1. Share with 2-3 developers in target language
2. Ask them to follow along and implement
3. Collect feedback:
   - Was scenario realistic?
   - Were vulnerabilities convincing?
   - Was workflow clear?
   - Did agents feel consistent?
   - Would they use the framework?

#### Gamma Testing (Community)
1. Publish draft in discussions/issues
2. Request feedback on GitHub
3. Iterate based on comments
4. Finalize and merge

### Validation Script

Create a validation script to check examples:

```bash
#!/bin/bash
# validate-example.sh

EXAMPLE_FILE="$1"

echo "Validating: $EXAMPLE_FILE"

# Check required sections
required_sections=("Scenario" "Meet the Agents" "Demo Script" "Demo Highlights" "Audience Takeaway")

for section in "${required_sections[@]}"; do
    if ! grep -q "## .*$section" "$EXAMPLE_FILE"; then
        echo "❌ Missing section: $section"
        exit 1
    fi
done

# Check agent emojis
required_agents=("🎓" "🛡️" "🔬")

for emoji in "${required_agents[@]}"; do
    if ! grep -q "$emoji" "$EXAMPLE_FILE"; then
        echo "⚠️ Missing agent emoji: $emoji"
    fi
done

# Check security content
if ! grep -q "CRITICAL" "$EXAMPLE_FILE"; then
    echo "❌ No CRITICAL severity vulnerabilities shown"
    exit 1
fi

if ! grep -q "OWASP" "$EXAMPLE_FILE"; then
    echo "⚠️ No OWASP Top 10 mapping"
fi

# Check metrics
if ! grep -q "Time saved" "$EXAMPLE_FILE"; then
    echo "❌ No time saved estimate"
    exit 1
fi

echo "✅ Example validation passed!"
```

---

## Common Pitfalls

### Pitfall 1: Trivial Examples

**Problem**: "Hello World" apps don't demonstrate value

**❌ Bad**:
```markdown
Scenario: Create a simple REST API that returns "Hello World"
```

**✅ Good**:
```markdown
Scenario: Create a customer-facing API with authentication, rate limiting, and input validation
```

**Why**: Trivial examples don't show framework's value. No security concerns, no orchestration needed.

### Pitfall 2: Language-Specific Examples That Can't Transfer

**Problem**: Example only works in one language ecosystem

**❌ Bad**:
```markdown
Scenario: Add Eloquent ORM to a Laravel app with HasMany relationships
```

**✅ Good**:
```markdown
Scenario: Add ORM-based database queries with relationship loading (works with Eloquent, SQLAlchemy, Hibernate, Prisma)
```

**Why**: First example is Laravel-specific. Second shows universal pattern.

### Pitfall 3: Inconsistent Agent Personalities

**Problem**: Agents sound identical or contradict their roles

**❌ Bad**:
```markdown
Guardian Val: "According to the documentation, we should use bcrypt..."
Dr. Test: "Not on my watch! This code has security issues..."
```

**✅ Good**:
```markdown
Professor Research: "According to the documentation, we should use bcrypt..."
Guardian Val: "Not on my watch! This code has security issues..."
```

**Why**: First example mixes personalities. Guardian Val doesn't cite docs, Professor Research doesn't block commits.

### Pitfall 4: Unclear Value Proposition

**Problem**: Example doesn't quantify benefits

**❌ Bad**:
```markdown
The framework helped improve the code.
```

**✅ Good**:
```markdown
Security Score: 18/100 → 98/100
Time Saved: 3 hours of manual review
Vulnerabilities Prevented: 2 critical (SQL injection, credential exposure)
Compliance: PCI-DSS Level 1 requirements met
```

**Why**: Second example quantifies value - measurable improvement.

### Pitfall 5: Missing Before/After Code

**Problem**: Describing vulnerabilities without showing them

**❌ Bad**:
```markdown
The agent caught SQL injection and missing validation issues.
```

**✅ Good**:
```markdown
**Before**:
```php
$query = "SELECT * FROM users WHERE id = " . $_GET['id'];
```

**Guardian Val**:
❌ SEVERITY: CRITICAL - SQL Injection
   Line 15: Direct concatenation of user input

**After**:
```php
$stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$_GET['id']]);
```
```

**Why**: Showing code makes vulnerabilities concrete and fixes clear.

### Pitfall 6: Unrealistic Vulnerabilities

**Problem**: Contrived examples that no developer would write

**❌ Bad**:
```php
// No developer would write this
$password = "admin123";
echo "Database password: $password";
```

**✅ Good**:
```php
// Common mistake developers make
if ($request->password === $user->password) {
    // Missing: bcrypt comparison, timing attack vulnerable
}
```

**Why**: Second example is a realistic mistake (comparing passwords directly).

### Pitfall 7: Too Many Agents

**Problem**: Overwhelming the narrative with too many voices

**❌ Bad**: 8 agents all providing input in one demo

**✅ Good**: 3-4 agents with distinct roles and clear handoffs

**Why**: Too many agents dilute personalities and confuse workflow.

### Pitfall 8: No Quantified Metrics

**Problem**: Vague claims without numbers

**❌ Bad**:
```markdown
The framework saved time and prevented bugs.
```

**✅ Good**:
```markdown
Time Saved: 3 hours (2 hours security review + 1 hour test writing)
Vulnerabilities Prevented: 3 critical, 1 high
Lines of Code: 87 analyzed, 12 added, 3 modified
Test Coverage: 0% → 95%
```

**Why**: Numbers are convincing and measurable.

### Pitfall 9: Generic Error Messages

**Problem**: Agent feedback is vague

**❌ Bad**:
```markdown
Guardian Val: "There are security issues in this code."
```

**✅ Good**:
```markdown
Guardian Val: "Not on my watch!"

❌ SEVERITY: CRITICAL - Missing input validation
   Line 15: $request->amount is not validated
   Risk: User could submit negative amounts or $999,999,999
   Impact: Financial loss, fraudulent transactions
   Fix: Add validation rules (see code snippet)
```

**Why**: Second example is specific, actionable, and educational.

### Pitfall 10: Skipping the Takeaway

**Problem**: Example ends without summarizing value

**❌ Bad**: Demo ends with "Commit succeeded!"

**✅ Good**:
```markdown
## Audience Takeaway

Before Framework: 2 critical vulnerabilities, 3 hours manual review, uncertain security
With Framework: All vulnerabilities caught, commit blocked until fixed, 98/100 security score

Time Saved: 3 hours
Money Saved: Potentially millions (prevented fraud/breach)
Confidence: Priceless
```

**Why**: Takeaway reinforces value and gives clear before/after comparison.

---

## Example Checklist

Use this checklist when creating or reviewing examples:

### Content Checklist

- [ ] **Scenario** is realistic and security-critical
- [ ] **Problem** is clearly stated in first 2 paragraphs
- [ ] **Duration** estimate is provided and accurate
- [ ] **Tech stack** is specified with "(but framework works with any language!)" note

### Agent Checklist

- [ ] At least **3 agents** participate
- [ ] Each agent has **distinct personality**
- [ ] **Catchphrases** used correctly
- [ ] **Emojis** are consistent (🎓, 🛡️, 🔬, 🎼, 🎯)
- [ ] Agent **roles** are clear and non-overlapping

### Security Checklist

- [ ] At least **3 vulnerabilities** demonstrated
- [ ] At least **1 CRITICAL** severity issue
- [ ] **OWASP Top 10** mapping included
- [ ] **Before code** is realistic and vulnerable
- [ ] **After code** is production-ready and secure
- [ ] **Security score** progression shown (e.g., 18/100 → 98/100)
- [ ] **Line numbers** referenced for vulnerabilities
- [ ] **Fix suggestions** are concrete and actionable

### Code Checklist

- [ ] **Before code** compiles/runs (functional but vulnerable)
- [ ] **After code** includes all security fixes
- [ ] **Comments** explain security decisions (✅)
- [ ] **Syntax highlighting** is correct
- [ ] **Code snippets** are complete (no truncation)

### Workflow Checklist

- [ ] **Multi-agent orchestration** is demonstrated
- [ ] **Hooks** are shown (pre-commit, post-tool, etc.)
- [ ] **Ensemble decision** included (if applicable)
- [ ] **External AI coordination** shown (if applicable)
- [ ] **Agent handoffs** are clear (Research → Validate → Test)

### Metrics Checklist

- [ ] **Time saved** estimate included
- [ ] **Security score** quantified (X/100)
- [ ] **Vulnerabilities** counted by severity
- [ ] **Test coverage** percentage shown
- [ ] **Lines of code** changes quantified
- [ ] **Financial impact** estimated (if applicable)

### Structure Checklist

- [ ] **Header block** with scenario, challenge, solution, duration, tech stack
- [ ] **Meet the Agents** section with personalities
- [ ] **Demo Script** with act structure
- [ ] **Demo Highlights** summarizing what was shown
- [ ] **Audience Takeaway** with before/after comparison
- [ ] **Alternative scenarios** (optional but recommended)

### Language-Agnostic Checklist

- [ ] **Placeholders** used where appropriate
- [ ] **Patterns** are universal (not language-specific features)
- [ ] **Could be adapted** to other languages easily
- [ ] **References** PLACEHOLDER_SYSTEM.md for consistency

### Documentation Checklist

- [ ] **Markdown formatting** is correct
- [ ] **Links** to other docs work
- [ ] **Table of contents** (if >500 lines)
- [ ] **No typos** or grammatical errors
- [ ] **Code blocks** properly formatted with language tags

### Final Review Checklist

- [ ] **Read through** entire example yourself
- [ ] **Time yourself** - is duration accurate?
- [ ] **Test code** - does before/after code work?
- [ ] **Get feedback** from 2-3 developers
- [ ] **Validate** with validation script (if available)
- [ ] **Publish** draft for community feedback
- [ ] **Iterate** based on comments
- [ ] **Finalize** and merge

---

## Summary

**Great examples are**:
1. **Realistic** - Real-world scenarios with real security stakes
2. **Measurable** - Quantified improvements (security scores, time saved)
3. **Multi-agent** - Show orchestration, not individual agents
4. **Security-focused** - Highlight vulnerabilities prevented
5. **Language-agnostic** - Patterns transfer across languages
6. **Well-structured** - Follow act narrative with clear before/after
7. **Personality-driven** - Agents have distinct voices and catchphrases
8. **Actionable** - Readers can implement similar features

**Remember**:
- Start with the problem, not the solution
- Show, don't tell (use concrete code examples)
- Maintain agent personalities consistently
- Quantify everything (time, security score, vulnerabilities)
- Make it relatable (common mistakes, realistic scenarios)

**Resources**:
- Example templates: `examples/DEMO_*.md`
- Placeholder reference: `docs/PLACEHOLDER_SYSTEM.md`
- Adapter interface: `adapters/ADAPTER_INTERFACE.md`
- Agent personalities: This document, "Agent Personality Consistency" section

---

**Now go create amazing examples that showcase the framework's power!**
