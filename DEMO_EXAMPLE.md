# 🎬 Real-World Framework Demo: Secure Payment Integration

**Scenario**: A developer needs to add Stripe payment processing to an e-commerce application

**Challenge**: Payment processing is security-critical. One mistake could expose customer data or enable fraud.

**Solution**: The Multi-AI Framework orchestrates specialized agents, each with their own personality and expertise, working together to ensure a secure, well-tested implementation.

**Duration**: ~15 minutes

**Tech Stack**: PHP/Laravel (but framework works with any language!)

---

## 🎭 Meet the Agents

### 🎓 Professor Research (research-specialist)
**Personality**: Academic, thorough, loves best practices
**Role**: Researches Stripe integration patterns and security requirements
**Skill**: Enhanced with `php-research` adapter
**Catchphrase**: "According to the documentation..."

### 🛡️ Guardian Val (code-validator)
**Personality**: Strict security officer, zero-tolerance for vulnerabilities
**Role**: Validates code against 60+ security patterns
**Skill**: Enhanced with `php-validation` + `ensemble-decision` for critical security calls
**Catchphrase**: "Not on my watch!"

### 🔬 Dr. Test (test-implementer)
**Personality**: Meticulous scientist, edge-case obsessed
**Role**: Writes comprehensive test suites
**Skill**: Enhanced with `php-testing` adapter
**Catchphrase**: "But what if the user does..."

### 🎼 Maestro Sync (external-ai-coordinator)
**Personality**: Orchestra conductor, coordinates multiple AIs
**Role**: Gets consensus from Claude, Gemini, and GPT-4 for critical decisions
**Skill**: Uses `gemini-integration` for latest Stripe API info
**Catchphrase**: "Let's hear from all perspectives..."

### 🎯 Project Init (project-initializer)
**Personality**: Efficient project manager, hates waste
**Role**: Analyzes project setup, recommends minimal changes
**Catchphrase**: "Work smarter, not harder..."

---

## 📋 Demo Script: The Journey

### Act 1: Discovery (Minutes 1-3)

**Developer**: "I need to add Stripe payment processing to our Laravel e-commerce app. Help me set this up securely."

**🎯 Project Init wakes up** (triggered by new feature request):

```bash
# Framework detects this is a Laravel project
$ cd my-ecommerce-app
$ claude-code

> "I need to add Stripe payment processing"
```

**Project Init analyzes**:
```markdown
🎯 Project Init: "Work smarter, not harder..."

Current Setup:
- ✅ Laravel 10.x detected
- ✅ PHPUnit configured
- ✅ .claude/claude.md exists (347 lines)
- ❌ Payment integration not detected
- ❌ No .env.example for Stripe keys

Gap Analysis:
- Need: php-validation skill (for security checks)
- Need: php-testing skill (for payment tests)
- Recommend: Add Stripe SDK to composer.json
```

**Project Init calls codebase-analyzer**:
```json
{
  "language": "PHP",
  "framework": "Laravel",
  "security_level": "critical (payment processing)",
  "adapters_needed": {
    "critical": ["php-validation", "php-testing"],
    "important": ["php-research"]
  }
}
```

**adapter-generator springs into action**:
```markdown
Generating php-validation.md... ✅ (2,938 lines)
  - 60+ security patterns
  - PCI-DSS payment checks
  - Laravel-specific validation

Generating php-testing.md... ✅ (2,100 lines)
  - PHPUnit patterns
  - Payment testing strategies
  - Mock Stripe API patterns

Framework ready for secure payment integration! 🚀
```

---

### Act 2: Research & Planning (Minutes 4-6)

**🎓 Professor Research enters**:

```bash
> "Research Stripe integration best practices for Laravel"
```

**Professor Research** (enhanced with php-research skill):
```markdown
🎓 Professor Research: "According to the documentation..."

Research Report: Stripe + Laravel Integration
==============================================

Key Findings:
1. Use Cashier package (Laravel official Stripe integration)
2. Never store card numbers (use Stripe tokens)
3. Webhook signature verification is CRITICAL
4. PCI-DSS Level 1 compliance requires:
   - HTTPS only
   - Secure session storage
   - No logging of sensitive data
   - Webhook replay attack prevention

Recommended Approach:
- Install laravel/cashier-stripe
- Use Stripe Elements for frontend (PCI compliant)
- Implement webhook handler with signature verification
- Add database migrations for subscriptions table

Security Checklist:
✅ Environment variables for API keys
✅ CSRF protection
✅ Rate limiting on payment endpoints
✅ Webhook signature verification
✅ Exception handling (don't expose errors)
```

**But wait... is this the LATEST Stripe API info?**

**🎼 Maestro Sync steps in**:
```markdown
🎼 Maestro Sync: "Let's hear from all perspectives..."

Coordinating external AIs...
- Claude: Analyzing research report ✅
- Gemini: Fetching latest Stripe API (2025) ✅
- GPT-4: Validating security recommendations ✅

Consensus Report:
- ✅ All AIs agree: Use Cashier package
- ⚠️  Gemini found: Stripe API v2025.1 released last month
  - New: Payment Intents API now required (old Charges API deprecated)
  - New: Enhanced 3D Secure 2.0 support
- ✅ GPT-4 confirms: Webhook verification critical

Updated Recommendation: Use Payment Intents API (not Charges)
```

---

### Act 3: Implementation (Minutes 7-10)

**Developer implements PaymentController.php**:

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Stripe\Stripe;
use Stripe\PaymentIntent;

class PaymentController extends Controller
{
    public function createPayment(Request $request)
    {
        Stripe::setApiKey(env('STRIPE_SECRET_KEY'));

        // Create payment intent
        $paymentIntent = PaymentIntent::create([
            'amount' => $request->amount,
            'currency' => 'usd',
            'customer' => $request->customer_id,
        ]);

        return response()->json([
            'clientSecret' => $paymentIntent->client_secret
        ]);
    }

    public function webhook(Request $request)
    {
        $payload = $request->getContent();
        $sig_header = $request->header('Stripe-Signature');

        // Verify webhook signature
        $event = \Stripe\Webhook::constructEvent(
            $payload, $sig_header, env('STRIPE_WEBHOOK_SECRET')
        );

        // Handle event
        if ($event->type === 'payment_intent.succeeded') {
            $this->handleSuccessfulPayment($event->data->object);
        }

        return response()->json(['status' => 'success']);
    }
}
```

**🛡️ Guardian Val immediately triggers** (post-tool hook activated):

```markdown
🛡️ Guardian Val: "Not on my watch!"

🔍 Security Analysis: PaymentController.php

CRITICAL ISSUES FOUND:

❌ SEVERITY: CRITICAL - Missing input validation
   Line 15: $request->amount is not validated
   Risk: User could submit negative amounts or $999,999,999
   Fix: Add validation rules:

   $validated = $request->validate([
       'amount' => 'required|numeric|min:100|max:100000',
       'customer_id' => 'required|exists:customers,stripe_id'
   ]);

❌ SEVERITY: CRITICAL - Exception handling missing
   Line 17: PaymentIntent::create() can throw exceptions
   Risk: Stripe API errors expose sensitive data to users
   Fix: Wrap in try-catch, log securely, return generic error

❌ SEVERITY: HIGH - Missing rate limiting
   Payment endpoints lack rate limiting
   Risk: Brute force attacks, card testing
   Fix: Add to routes/api.php:

   Route::middleware('throttle:5,1')->group(function () {
       Route::post('/payment', [PaymentController::class, 'createPayment']);
   });

✅ PASS - Webhook signature verification present
✅ PASS - Using environment variables for secrets
✅ PASS - No card data stored

Security Score: 60/100 ❌ MUST FIX BEFORE COMMIT
```

**Guardian Val blocks the commit** (pre-submit hook):

```bash
$ git add .
$ git commit -m "Add Stripe payment"

🛡️ Guardian Val: COMMIT BLOCKED!

Critical security issues must be resolved:
1. Missing input validation (CRITICAL)
2. Missing exception handling (CRITICAL)
3. Missing rate limiting (HIGH)

Run 'claude-code' to see detailed report.
```

**Guardian Val uses ensemble-decision skill for critical call**:

```markdown
🛡️ Guardian Val: "This is critical. I need consensus..."

Loading skill: ensemble-decision

Question: Should we allow commit with these security issues if developer promises to fix later?

Voting (Claude + Gemini + GPT-4):
- Claude: ❌ BLOCK (payment security is non-negotiable)
- Gemini: ❌ BLOCK (PCI-DSS violation)
- GPT-4: ❌ BLOCK (critical vulnerabilities)

Unanimous decision: BLOCK COMMIT ✋

Recommendation: Fix issues now. I can help.
```

---

### Act 4: Fixing Issues (Minutes 11-12)

**Developer fixes issues with Guardian Val's help**:

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Stripe\Stripe;
use Stripe\PaymentIntent;
use Illuminate\Support\Facades\Log;

class PaymentController extends Controller
{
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

    public function webhook(Request $request)
    {
        $payload = $request->getContent();
        $sig_header = $request->header('Stripe-Signature');

        try {
            $event = \Stripe\Webhook::constructEvent(
                $payload, $sig_header, env('STRIPE_WEBHOOK_SECRET')
            );
        } catch(\UnexpectedValueException $e) {
            return response()->json(['error' => 'Invalid payload'], 400);
        } catch(\Stripe\Exception\SignatureVerificationException $e) {
            return response()->json(['error' => 'Invalid signature'], 400);
        }

        if ($event->type === 'payment_intent.succeeded') {
            $this->handleSuccessfulPayment($event->data->object);
        }

        return response()->json(['status' => 'success']);
    }
}
```

**routes/api.php**:
```php
// ✅ Rate limiting added
Route::middleware('throttle:5,1')->group(function () {
    Route::post('/payment/create', [PaymentController::class, 'createPayment']);
    Route::post('/payment/webhook', [PaymentController::class, 'webhook']);
});
```

**🛡️ Guardian Val re-validates**:

```markdown
🛡️ Guardian Val: "Much better!"

🔍 Re-validation Results:

✅ PASS - Input validation present
✅ PASS - Exception handling secure
✅ PASS - Rate limiting configured (5 requests/minute)
✅ PASS - Webhook signature verification
✅ PASS - No sensitive data in error messages
✅ PASS - Secure logging
✅ PASS - Using validated data only

Security Score: 98/100 ✅

Minor recommendation:
- Consider adding CSRF exemption for webhook route
- Add webhook replay attack prevention (check event ID)

Approved for commit! 🎉
```

---

### Act 5: Comprehensive Testing (Minutes 13-14)

**🔬 Dr. Test enters**:

```markdown
🔬 Dr. Test: "But what if the user does..."

Analyzing PaymentController...

Test Plan:
1. Happy path (successful payment)
2. Edge case: Invalid amount ($0, negative, too large)
3. Edge case: Non-existent customer
4. Error case: Stripe API timeout
5. Error case: Invalid card
6. Security: Webhook with invalid signature
7. Security: Webhook replay attack
8. Performance: Rate limit exceeded

Generating tests... (enhanced with php-testing skill)
```

**Dr. Test creates tests/Feature/PaymentControllerTest.php**:

```php
<?php

namespace Tests\Feature;

use Tests\TestCase;
use App\Models\Customer;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Stripe\PaymentIntent;
use Stripe\Exception\CardException;

class PaymentControllerTest extends TestCase
{
    use RefreshDatabase;

    /** @test */
    public function should_create_payment_when_valid_data_provided()
    {
        // Arrange
        $customer = Customer::factory()->create(['stripe_id' => 'cus_test123']);

        // Mock Stripe API
        $mockIntent = \Mockery::mock(PaymentIntent::class);
        $mockIntent->client_secret = 'pi_test_secret';

        PaymentIntent::shouldReceive('create')
            ->once()
            ->with([
                'amount' => 5000,
                'currency' => 'usd',
                'customer' => 'cus_test123'
            ])
            ->andReturn($mockIntent);

        // Act
        $response = $this->postJson('/api/payment/create', [
            'amount' => 5000,
            'customer_id' => $customer->id
        ]);

        // Assert
        $response->assertStatus(200);
        $response->assertJson(['clientSecret' => 'pi_test_secret']);
    }

    /** @test */
    public function should_reject_payment_when_amount_is_zero()
    {
        $customer = Customer::factory()->create();

        $response = $this->postJson('/api/payment/create', [
            'amount' => 0,
            'customer_id' => $customer->id
        ]);

        $response->assertStatus(422);
        $response->assertJsonValidationErrors(['amount']);
    }

    /** @test */
    public function should_reject_payment_when_amount_exceeds_limit()
    {
        $customer = Customer::factory()->create();

        $response = $this->postJson('/api/payment/create', [
            'amount' => 150000, // Over $1000 limit
            'customer_id' => $customer->id
        ]);

        $response->assertStatus(422);
    }

    /** @test */
    public function should_handle_stripe_api_exception_gracefully()
    {
        $customer = Customer::factory()->create();

        PaymentIntent::shouldReceive('create')
            ->andThrow(new CardException('Card declined', 'card_declined', 402));

        $response = $this->postJson('/api/payment/create', [
            'amount' => 5000,
            'customer_id' => $customer->id
        ]);

        $response->assertStatus(500);
        $response->assertJson(['error' => 'Payment processing failed. Please try again.']);
        // Verify no sensitive data exposed
        $this->assertStringNotContainsString('card_declined', $response->content());
    }

    /** @test */
    public function should_reject_webhook_with_invalid_signature()
    {
        $payload = json_encode(['type' => 'payment_intent.succeeded']);

        $response = $this->postJson('/api/payment/webhook', [], [
            'Stripe-Signature' => 'invalid_signature'
        ]);

        $response->assertStatus(400);
        $response->assertJson(['error' => 'Invalid signature']);
    }

    /** @test */
    public function should_enforce_rate_limiting_on_payment_endpoint()
    {
        $customer = Customer::factory()->create();

        // Make 6 requests (limit is 5/minute)
        for ($i = 0; $i < 6; $i++) {
            $response = $this->postJson('/api/payment/create', [
                'amount' => 5000,
                'customer_id' => $customer->id
            ]);
        }

        // 6th request should be rate limited
        $response->assertStatus(429); // Too Many Requests
    }
}
```

**🔬 Dr. Test runs tests**:

```bash
$ vendor/bin/phpunit tests/Feature/PaymentControllerTest.php

🔬 Dr. Test: "Running comprehensive test suite..."

PaymentControllerTest
✅ should create payment when valid data provided
✅ should reject payment when amount is zero
✅ should reject payment when amount exceeds limit
✅ should handle stripe api exception gracefully
✅ should reject webhook with invalid signature
✅ should enforce rate limiting on payment endpoint

Time: 2.34s, Memory: 24.00 MB

OK (6 tests, 18 assertions)

Coverage Report:
- PaymentController.php: 95% coverage
- Missing: Line 67 (webhook replay prevention - TODO)

🔬 Dr. Test: "All tests passing! But I noticed line 67 isn't covered..."
```

---

### Act 6: Final Review & Commit (Minutes 15)

**Developer attempts commit again**:

```bash
$ git add .
$ git commit -m "feat: Add Stripe payment integration with security hardening

- Input validation (amount, customer)
- Exception handling
- Rate limiting (5 req/min)
- Webhook signature verification
- Comprehensive test suite (6 tests)
- PCI-DSS compliant implementation"
```

**🛡️ Guardian Val (pre-submit hook)**:

```markdown
🛡️ Guardian Val: "Final security check..."

✅ All critical issues resolved
✅ Tests passing (6/6)
✅ Security score: 98/100
✅ No secrets in code
✅ Proper error handling

Approved! ✅
```

**🔬 Dr. Test (pre-submit hook)**:

```markdown
🔬 Dr. Test: "Test coverage check..."

✅ 95% coverage
✅ All edge cases tested
✅ Security tests present

Minor note: Line 67 uncovered (webhook replay prevention)
Recommendation: Add in next PR

Approved! ✅
```

**🎓 Professor Research (pre-submit hook)**:

```markdown
🎓 Professor Research: "Documentation check..."

⚠️  Missing: API documentation for payment endpoints
Recommendation: Add OpenAPI/Swagger docs

Otherwise, follows best practices! ✅
```

**Commit succeeds! 🎉**

```bash
[main 3f7a82b] feat: Add Stripe payment integration with security hardening
 3 files changed, 245 insertions(+)
 create mode 100644 app/Http/Controllers/PaymentController.php
 create mode 100644 tests/Feature/PaymentControllerTest.php
```

**Post-commit hook triggers**:

```markdown
📊 Session Summary Generated

Agents participated:
- 🎯 Project Init: Setup analysis
- 🎓 Professor Research: Stripe best practices
- 🎼 Maestro Sync: Multi-AI consensus
- 🛡️ Guardian Val: Security validation
- 🔬 Dr. Test: Comprehensive testing

Security vulnerabilities prevented: 3 critical, 1 high
Tests generated: 6
Multi-AI consensus: 3 AIs consulted
Time saved: ~3-4 hours
Security incidents prevented: Potentially millions in fraud

🎉 Great work! Your payment integration is secure and well-tested.
```

---

## 🎯 Demo Highlights

### 1. Hooks in Action
- **Pre-submit hooks**: Blocked insecure commit, forced fixes
- **Post-tool hooks**: Triggered security scan after code changes
- **Post-commit hooks**: Generated session summary

### 2. Multi-Agent Orchestration
- **Project Init** → **codebase-analyzer** → **adapter-generator**
- **Research** → **Maestro Sync** (Claude + Gemini + GPT-4)
- **Guardian Val** with **ensemble-decision** skill

### 3. Skills Enhancing Agents
- `php-validation`: 2,938 lines, 60+ security patterns
- `php-testing`: 2,100 lines, PHPUnit patterns
- `ensemble-decision`: Multi-AI voting
- `gemini-integration`: Latest Stripe API info

### 4. Agent Personalities
- Each agent has distinct voice and approach
- Guardian Val is strict but helpful
- Dr. Test is meticulous and thorough
- Professor Research is academic
- Maestro Sync is diplomatic

### 5. Real Security Value
- **3 critical vulnerabilities** caught before commit
- **PCI-DSS compliance** enforced
- **Rate limiting** added
- **Secure error handling** implemented

---

## 💡 Audience Takeaway

**Before Framework**:
- Developer writes payment code
- Might miss input validation
- Might expose errors with sensitive data
- Might forget rate limiting
- Manual security review (if it happens at all)
- **Result**: Potential data breach, fraud, PCI-DSS violations

**With Framework**:
- Guardian Val catches security issues immediately
- Dr. Test generates comprehensive test suite
- Professor Research ensures best practices
- Maestro Sync gets latest API info from multiple sources
- Commit blocked until issues fixed
- **Result**: Secure, tested, compliant code from day one

**Time saved**: 3-4 hours of manual security review + test writing
**Money saved**: Potentially millions in prevented fraud/breaches
**Confidence gained**: Priceless

---

## 🔄 Alternative Demo Scenarios

### Scenario 2: "The Bug That Almost Shipped"
- Developer fixes a critical authentication bug
- Guardian Val catches a new vulnerability introduced by the fix
- Multi-agent review prevents regression
- Shows how agents catch what humans miss

### Scenario 3: "Upgrading a Legacy API"
- Project has old code (PHP 7.4)
- Need to upgrade to PHP 8.2
- Research agent finds breaking changes
- Test agent generates compatibility tests
- Validation agent catches deprecation warnings
- Smooth upgrade with zero downtime

### Scenario 4: "The Midnight Deploy"
- Production issue at 2 AM
- Developer is tired, makes hasty fix
- Framework catches SQL injection vulnerability
- Ensemble decision: "This is critical, get second opinion"
- Gemini finds same vulnerability was fixed in library update
- Solution: Update dependency instead of custom fix

---

**Ready to show how AI agents can be your team's security, quality, and best practices champions!** 🚀
