# Supported Languages

**Version**: 1.0
**Date**: 2025-11-08
**Purpose**: Comprehensive overview of language support status, adapters, and roadmap

---

## Table of Contents

1. [Overview](#overview)
2. [Language Support Matrix](#language-support-matrix)
3. [Language Details](#language-details)
4. [Roadmap](#roadmap)
5. [Community Contributions](#community-contributions)
6. [How to Request Language Support](#how-to-request-language-support)

---

## Overview

### How Language Support Works

The Multi-AI Framework uses a **language adapter pattern** to provide universal automation across programming languages. Instead of building separate agents for each language, we have:

```
Generic Agents (universal workflows)
        +
Language Adapters (language-specific knowledge)
        =
Comprehensive Language Support
```

### What "Support" Means

A language is **fully supported** when it has adapters for:

1. **Validation** (`{language}-validation`)
   - Linting and code style checking
   - Security vulnerability scanning
   - Coding standards compliance
   - Best practices validation

2. **Testing** (`{language}-testing`)
   - Test framework integration
   - Test generation patterns
   - Mocking strategies
   - Coverage analysis

3. **Research** (`{language}-research`)
   - Best practices documentation
   - Popular frameworks and libraries
   - Design patterns
   - Package evaluation

### Support Levels

- ✅ **Complete**: All 3 adapters (validation, testing, research) implemented
- 🔄 **Framework Ready**: Generic agents work, adapter creation needed
- 📋 **Planned**: On roadmap, community interest confirmed
- 💭 **Requested**: Community requested, awaiting prioritization

---

## Language Support Matrix

| Language | Status | Validation | Testing | Research | Examples | Priority | Contributors Needed |
|----------|--------|------------|---------|----------|----------|----------|---------------------|
| **PHP** | ✅ Complete | php-validation | Coming Soon | Coming Soon | DEMO_PHP_LARAVEL.md | High | Testing, Research |
| **Python** | 🔄 Framework Ready | Needed | Needed | Needed | DEMO_PYTHON_FASTAPI.md | High | All adapters |
| **Java** | 🔄 Framework Ready | Needed | Needed | Needed | DEMO_JAVA_SPRINGBOOT.md | High | All adapters |
| **TypeScript** | 🔄 Framework Ready | Needed | Needed | Needed | DEMO_TYPESCRIPT_REACT.md | High | All adapters |
| **JavaScript** | 🔄 Framework Ready | Needed | Needed | Needed | Can reuse TS demo | High | All adapters |
| **Go** | 🔄 Framework Ready | Needed | Needed | Needed | None yet | Medium | All adapters |
| **Rust** | 🔄 Framework Ready | Needed | Needed | Needed | None yet | Medium | All adapters |
| **Ruby** | 🔄 Framework Ready | Needed | Needed | Needed | None yet | Medium | All adapters |
| **C#** | 🔄 Framework Ready | Needed | Needed | Needed | None yet | Medium | All adapters |
| **Kotlin** | 🔄 Framework Ready | Needed | Needed | Needed | None yet | Low | All adapters |
| **Swift** | 🔄 Framework Ready | Needed | Needed | Needed | None yet | Low | All adapters |

---

## Language Details

### PHP

**Status**: ✅ Complete (Validation)

**What Exists**:
- ✅ `php-validation` skill (2,938 lines)
  - PSR-12 linting (phpcs)
  - 60+ security patterns (SQL injection, XSS, etc.)
  - Laravel/Symfony/WordPress framework detection
  - PCI-DSS compliance checks
- ✅ Demo example: `DEMO_PHP_LARAVEL.md` (payment processing)
- ✅ Framework support: Laravel, Symfony, WordPress

**What's Needed**:
- 🔲 `php-testing` adapter
  - PHPUnit integration
  - Pest framework support
  - Mockery/Prophecy patterns
  - Test generation templates
- 🔲 `php-research` adapter
  - Package evaluation (Packagist)
  - Framework comparison (Laravel vs Symfony)
  - Design patterns (Repository, Service, etc.)
  - Best practices documentation

**Recommended Frameworks**:
- **Laravel** (Full-stack web framework)
- **Symfony** (Enterprise framework)
- **Slim** (Micro framework)
- **WordPress** (CMS platform)

**Security Standards**:
- PSR-12 (coding style)
- OWASP Top 10
- PCI-DSS (payment processing)

**Getting Started**:
```bash
# PHP projects work out of the box
cd my-laravel-app
claude-code
# Framework auto-detects PHP via composer.json
```

**Community Contributions Welcome**:
- Testing adapter (PHPUnit, Pest)
- Research adapter (Packagist, frameworks)
- Additional framework support (Laminas, CakePHP)
- More security patterns

---

### Python

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Python
- ✅ Demo example: `DEMO_PYTHON_FASTAPI.md` (async API with OAuth2)
- ✅ Example adapters in `ADAPTER_EXAMPLES.md`

**What's Needed**:
- 🔲 `python-validation` adapter
  - Linting: pylint, flake8, black
  - Security: Bandit, Safety
  - Standards: PEP-8 compliance
  - Type checking: mypy
  - Framework-specific: Django, FastAPI patterns
- 🔲 `python-testing` adapter
  - Testing: pytest, unittest
  - Mocking: unittest.mock, pytest fixtures
  - Coverage: coverage.py, pytest-cov
  - Async testing: pytest-asyncio
- 🔲 `python-research` adapter
  - Package evaluation (PyPI)
  - Framework comparison (Django vs FastAPI vs Flask)
  - Design patterns (async/await, decorators)
  - Best practices (PEP-8, type hints, virtual envs)

**Recommended Frameworks**:
- **Django** (Full-stack web framework)
- **FastAPI** (Modern async API framework)
- **Flask** (Micro framework)
- **Pyramid** (Flexible framework)

**Security Standards**:
- PEP-8 (coding style)
- OWASP Top 10
- Bandit security patterns
- Type safety (mypy, Pydantic)

**How to Contribute**:
1. Reference `adapters/ADAPTER_EXAMPLES.md` for Python validation sketch
2. Copy structure from `skills/php-validation.md`
3. Customize for Python ecosystem
4. Test with Django/FastAPI projects
5. Submit PR

**Priority**: **High** (popular language, async ecosystem)

---

### Java

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Java
- ✅ Demo example: `DEMO_JAVA_SPRINGBOOT.md` (JWT authentication)
- ✅ Example adapters in `ADAPTER_EXAMPLES.md`

**What's Needed**:
- 🔲 `java-validation` adapter
  - Linting: Checkstyle, SpotBugs
  - Security: Find Security Bugs, Dependency-Check
  - Standards: Google Java Style Guide
  - Build integration: Maven, Gradle
  - Framework-specific: Spring Boot, Jakarta EE patterns
- 🔲 `java-testing` adapter
  - Testing: JUnit 5, TestNG
  - Mocking: Mockito, EasyMock
  - Coverage: JaCoCo
  - Spring-specific: @SpringBootTest, WebMvcTest
- 🔲 `java-research` adapter
  - Package evaluation (Maven Central)
  - Framework comparison (Spring Boot vs Jakarta EE)
  - Design patterns (Dependency Injection, AOP)
  - Best practices (SOLID, clean architecture)

**Recommended Frameworks**:
- **Spring Boot** (Enterprise microservices)
- **Jakarta EE** (Enterprise Java)
- **Quarkus** (Cloud-native, GraalVM)
- **Micronaut** (Microservices)

**Security Standards**:
- Google Java Style Guide
- OWASP Top 10
- CWE Top 25
- Spring Security patterns

**How to Contribute**:
1. Reference `adapters/ADAPTER_EXAMPLES.md` for Java validation sketch
2. Copy structure from `skills/php-validation.md`
3. Integrate Maven/Gradle build tools
4. Test with Spring Boot projects
5. Submit PR

**Priority**: **High** (enterprise adoption, Spring Boot popularity)

---

### TypeScript/JavaScript

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports TypeScript/JavaScript
- ✅ Demo example: `DEMO_TYPESCRIPT_REACT.md` (Next.js dashboard)
- ✅ Example adapters in `ADAPTER_EXAMPLES.md`

**What's Needed**:
- 🔲 `typescript-validation` adapter
  - Linting: ESLint, Prettier
  - Security: npm audit, Snyk, eslint-plugin-security
  - Standards: Airbnb Style Guide, StandardJS
  - Type checking: TypeScript compiler (tsc)
  - Framework-specific: React, Next.js, Node.js patterns
- 🔲 `javascript-validation` adapter (if separate from TS)
  - Same as TypeScript but without tsc
  - Focus on ESLint rules for vanilla JS
- 🔲 `typescript-testing` adapter
  - Testing: Jest, Vitest, Mocha
  - Mocking: jest.mock, Sinon
  - Coverage: c8, nyc
  - React testing: Testing Library, React Test Renderer
- 🔲 `typescript-research` adapter
  - Package evaluation (npm, Yarn, pnpm)
  - Framework comparison (Next.js vs Remix vs Astro)
  - Design patterns (Server Components, Server Actions)
  - Best practices (TypeScript strict mode, Zod validation)

**Recommended Frameworks**:
- **Next.js** (Full-stack React framework)
- **Remix** (Full-stack React framework)
- **Express.js** (Node.js backend)
- **Nest.js** (Enterprise Node.js)
- **React** (Frontend library)
- **Vue** (Frontend framework)
- **Svelte** (Frontend framework)

**Security Standards**:
- ESLint security rules
- OWASP Top 10
- npm audit
- Content Security Policy (CSP)

**How to Contribute**:
1. Reference `adapters/ADAPTER_EXAMPLES.md` for TypeScript validation sketch
2. Copy structure from `skills/php-validation.md`
3. Integrate npm/yarn/pnpm package managers
4. Test with Next.js/React projects
5. Submit PR

**Priority**: **High** (most popular language ecosystem, frontend + backend)

---

### Go

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Go
- ✅ Placeholder examples in `PLACEHOLDER_SYSTEM.md`

**What's Needed**:
- 🔲 `go-validation` adapter
  - Linting: golangci-lint, staticcheck
  - Security: gosec, nancy (dependency scanning)
  - Standards: Effective Go, Go Code Review Comments
  - Formatting: gofmt, goimports
  - Framework-specific: Gin, Echo, Fiber patterns
- 🔲 `go-testing` adapter
  - Testing: go test (built-in)
  - Mocking: gomock, testify
  - Coverage: go test -cover
  - Table-driven tests patterns
- 🔲 `go-research` adapter
  - Package evaluation (pkg.go.dev)
  - Framework comparison (Gin vs Echo vs Fiber)
  - Design patterns (interfaces, concurrency)
  - Best practices (error handling, context usage)

**Recommended Frameworks**:
- **Gin** (Web framework)
- **Echo** (Web framework)
- **Fiber** (Web framework)
- **GORM** (ORM)
- **Chi** (Router)

**Security Standards**:
- Effective Go
- gosec security checks
- OWASP Top 10

**How to Contribute**:
1. Create `go-validation.md` in `~/.claude/skills/`
2. Reference Go best practices
3. Integrate golangci-lint
4. Test with Gin/Echo projects
5. Submit PR

**Priority**: **Medium** (growing adoption, cloud-native ecosystem)

---

### Rust

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Rust
- ✅ Placeholder examples in `PLACEHOLDER_SYSTEM.md`

**What's Needed**:
- 🔲 `rust-validation` adapter
  - Linting: clippy
  - Security: cargo-audit, cargo-deny
  - Standards: Rust Style Guide, Rust API Guidelines
  - Formatting: rustfmt
  - Framework-specific: Actix, Rocket, Axum patterns
- 🔲 `rust-testing` adapter
  - Testing: cargo test (built-in)
  - Mocking: mockall, mockers
  - Coverage: tarpaulin
  - Async testing: tokio::test
- 🔲 `rust-research` adapter
  - Package evaluation (crates.io)
  - Framework comparison (Actix vs Rocket vs Axum)
  - Design patterns (ownership, traits, async)
  - Best practices (error handling with Result, unsafe usage)

**Recommended Frameworks**:
- **Actix** (Web framework)
- **Rocket** (Web framework)
- **Axum** (Async web framework)
- **Diesel** (ORM)
- **Tokio** (Async runtime)

**Security Standards**:
- Rust Style Guide
- clippy lints
- cargo-audit security checks
- Memory safety guarantees

**How to Contribute**:
1. Create `rust-validation.md` in `~/.claude/skills/`
2. Reference Rust API Guidelines
3. Integrate clippy and rustfmt
4. Test with Actix/Rocket projects
5. Submit PR

**Priority**: **Medium** (performance-critical applications, systems programming)

---

### Ruby

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Ruby
- ✅ Placeholder examples in `PLACEHOLDER_SYSTEM.md`

**What's Needed**:
- 🔲 `ruby-validation` adapter
  - Linting: RuboCop
  - Security: Brakeman, bundler-audit
  - Standards: Ruby Style Guide
  - Framework-specific: Rails, Sinatra patterns
- 🔲 `ruby-testing` adapter
  - Testing: RSpec, Minitest
  - Mocking: RSpec mocks, Mocha
  - Coverage: SimpleCov
  - Rails-specific: factory_bot, fixtures
- 🔲 `ruby-research` adapter
  - Package evaluation (RubyGems)
  - Framework comparison (Rails vs Sinatra vs Hanami)
  - Design patterns (ActiveRecord, Convention over Configuration)
  - Best practices (Ruby idioms, metaprogramming)

**Recommended Frameworks**:
- **Ruby on Rails** (Full-stack web framework)
- **Sinatra** (Micro framework)
- **Hanami** (Full-stack framework)
- **Grape** (REST API framework)

**Security Standards**:
- Ruby Style Guide
- Brakeman security checks
- OWASP Top 10

**How to Contribute**:
1. Create `ruby-validation.md` in `~/.claude/skills/`
2. Reference Ruby Style Guide
3. Integrate RuboCop and Brakeman
4. Test with Rails projects
5. Submit PR

**Priority**: **Medium** (Rails ecosystem, mature frameworks)

---

### C#

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports C#

**What's Needed**:
- 🔲 `csharp-validation` adapter
  - Linting: StyleCop, FxCop
  - Security: Security Code Scan, Roslyn analyzers
  - Standards: .NET coding conventions
  - Framework-specific: ASP.NET Core, Entity Framework patterns
- 🔲 `csharp-testing` adapter
  - Testing: xUnit, NUnit, MSTest
  - Mocking: Moq, NSubstitute
  - Coverage: Coverlet
  - ASP.NET-specific: WebApplicationFactory, integration tests
- 🔲 `csharp-research` adapter
  - Package evaluation (NuGet)
  - Framework comparison (ASP.NET Core vs older .NET Framework)
  - Design patterns (Dependency Injection, LINQ)
  - Best practices (async/await, SOLID principles)

**Recommended Frameworks**:
- **ASP.NET Core** (Web framework)
- **Entity Framework Core** (ORM)
- **Blazor** (Frontend framework)
- **Xamarin/MAUI** (Mobile)

**Security Standards**:
- .NET coding conventions
- OWASP Top 10
- Microsoft Security Development Lifecycle

**How to Contribute**:
1. Create `csharp-validation.md` in `~/.claude/skills/`
2. Reference .NET coding conventions
3. Integrate StyleCop and Security Code Scan
4. Test with ASP.NET Core projects
5. Submit PR

**Priority**: **Medium** (enterprise adoption, .NET ecosystem)

---

### Kotlin

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Kotlin

**What's Needed**:
- 🔲 `kotlin-validation` adapter
  - Linting: ktlint, detekt
  - Security: Dependency-Check, SpotBugs (via JVM)
  - Standards: Kotlin coding conventions
  - Framework-specific: Ktor, Spring Boot Kotlin patterns
- 🔲 `kotlin-testing` adapter
  - Testing: JUnit 5, Kotest
  - Mocking: MockK, Mockito-Kotlin
  - Coverage: JaCoCo
  - Coroutines testing: kotlinx-coroutines-test
- 🔲 `kotlin-research` adapter
  - Package evaluation (Maven Central)
  - Framework comparison (Ktor vs Spring Boot Kotlin)
  - Design patterns (coroutines, sealed classes, data classes)
  - Best practices (null safety, extension functions)

**Recommended Frameworks**:
- **Ktor** (Kotlin-first web framework)
- **Spring Boot** (with Kotlin support)
- **Exposed** (Kotlin SQL framework)
- **Android** (mobile development)

**Security Standards**:
- Kotlin coding conventions
- OWASP Top 10
- Android Security Best Practices (if applicable)

**How to Contribute**:
1. Create `kotlin-validation.md` in `~/.claude/skills/`
2. Reference Kotlin coding conventions
3. Integrate ktlint and detekt
4. Test with Ktor/Spring Boot projects
5. Submit PR

**Priority**: **Low** (Android development, growing backend adoption)

---

### Swift

**Status**: 🔄 Framework Ready

**What Exists**:
- ✅ Framework architecture supports Swift

**What's Needed**:
- 🔲 `swift-validation` adapter
  - Linting: SwiftLint
  - Security: Swift Package Manager audit
  - Standards: Swift API Design Guidelines
  - Framework-specific: Vapor, Perfect patterns
- 🔲 `swift-testing` adapter
  - Testing: XCTest, Quick, Nimble
  - Mocking: Cuckoo, SwiftyMocky
  - Coverage: Xcode coverage tools
  - Async testing: Swift Concurrency testing
- 🔲 `swift-research` adapter
  - Package evaluation (Swift Package Index)
  - Framework comparison (Vapor vs Perfect)
  - Design patterns (protocols, generics, async/await)
  - Best practices (memory management, Swift Concurrency)

**Recommended Frameworks**:
- **Vapor** (Server-side Swift)
- **Perfect** (Server-side Swift)
- **SwiftUI** (iOS frontend)
- **Combine** (Reactive programming)

**Security Standards**:
- Swift API Design Guidelines
- iOS Security Best Practices
- OWASP Mobile Top 10

**How to Contribute**:
1. Create `swift-validation.md` in `~/.claude/skills/`
2. Reference Swift API Design Guidelines
3. Integrate SwiftLint
4. Test with Vapor projects
5. Submit PR

**Priority**: **Low** (iOS/macOS development, server-side Swift niche)

---

## Roadmap

### Phase 1: Core Languages (Q1 2025)

**Focus**: Languages with highest demand and existing demos

- ✅ **PHP** - Validation adapter complete
- 🔲 **PHP** - Testing and research adapters
- 🔲 **Python** - All adapters (validation, testing, research)
- 🔲 **Java** - All adapters (validation, testing, research)
- 🔲 **TypeScript** - All adapters (validation, testing, research)

**Success criteria**:
- Each language has all 3 adapters
- Comprehensive demo examples
- Real-world testing with production projects

### Phase 2: Modern Languages (Q2 2025)

**Focus**: Languages with growing adoption

- 🔲 **Go** - All adapters
- 🔲 **Rust** - All adapters
- 🔲 **Kotlin** - All adapters

**Success criteria**:
- Adapters validated with popular frameworks
- Community contributions increasing
- Active users in each language ecosystem

### Phase 3: Established Languages (Q3 2025)

**Focus**: Mature ecosystems with stable communities

- 🔲 **Ruby** - All adapters
- 🔲 **C#** - All adapters
- 🔲 **Swift** - All adapters

**Success criteria**:
- Full adapter coverage
- Integration with ecosystem tools
- Community-maintained adapters

### Phase 4: Specialized Languages (Q4 2025)

**Focus**: Niche or emerging languages based on community demand

- 🔲 **Scala** - For functional programming + JVM
- 🔲 **Elixir** - For concurrent systems
- 🔲 **Dart** - For Flutter development
- 🔲 **Zig** - For systems programming
- 🔲 **Nim** - For performance-critical apps

**Success criteria**:
- Community-requested languages supported
- Adapter templates well-established
- Easy onboarding for new languages

---

## Community Contributions

### How to Contribute an Adapter

Contributing a language adapter is one of the most valuable ways to expand the framework.

#### Step-by-Step Guide

1. **Check if requested**: Look in GitHub issues for your language
2. **Read documentation**:
   - `adapters/ADAPTER_INTERFACE.md` - Complete spec
   - `adapters/ADAPTER_EXAMPLES.md` - Multi-language examples
   - `docs/ADDING_LANGUAGE_SUPPORT.md` - Detailed guide
3. **Create adapter file**: `~/.claude/skills/{language}-validation.md`
4. **Implement all sections**:
   - Frontmatter (metadata)
   - Linting configuration
   - Security patterns
   - Detection logic
   - Best practices
5. **Test thoroughly**: Use test projects in your language
6. **Create demo example**: Show real-world usage
7. **Submit PR**: Include tests and documentation

#### What We're Looking For

**Priority adapters** (community can help immediately):
- Python validation, testing, research
- Java validation, testing, research
- TypeScript validation, testing, research
- Go validation, testing, research

**Quality standards**:
- At least 50 security patterns (validation adapters)
- Integration with popular linters/tools
- Framework detection (Django, Spring Boot, etc.)
- Comprehensive documentation
- Example project demonstrating usage

#### Contributor Recognition

Contributors will be:
- Listed in adapter frontmatter as author
- Mentioned in CHANGELOG.md
- Featured in README.md contributors section
- Given maintainer status for their language adapters

### Current Contribution Needs

| Language | Adapter | Difficulty | Impact | Status |
|----------|---------|------------|--------|--------|
| Python | validation | Medium | High | 🔴 Urgent |
| Python | testing | Medium | High | 🔴 Urgent |
| Java | validation | Medium | High | 🔴 Urgent |
| TypeScript | validation | Medium | High | 🔴 Urgent |
| Go | validation | Medium | Medium | 🟡 Needed |
| Ruby | validation | Medium | Medium | 🟡 Needed |
| Rust | validation | Hard | Medium | 🟢 Nice to have |

**Difficulty levels**:
- Easy: Copy structure from PHP adapter, swap tools
- Medium: Requires ecosystem knowledge, testing framework integration
- Hard: Complex tooling, less standardized ecosystem

---

## How to Request Language Support

### Before Requesting

**Check if already planned**:
1. Review [Language Support Matrix](#language-support-matrix)
2. Search GitHub issues for your language
3. Check [Roadmap](#roadmap) for scheduled languages

### How to Request

**If your language isn't on the roadmap**:

1. **Open a GitHub issue** with template:

```markdown
## Language Support Request: [Language Name]

**Ecosystem maturity**: [Stable/Growing/Emerging]
**Your use case**: [Describe your project/need]
**Popular frameworks**: [List 3-5 frameworks]
**Linting tools**: [What's available?]
**Testing frameworks**: [What's available?]
**Security tools**: [Any language-specific security scanners?]
**Community size**: [Estimate or reference]

**Why this language?**:
[Explain importance, adoption, your specific need]

**Can you contribute?**:
[ ] Yes, I can create adapters
[ ] Yes, I can test adapters
[ ] Yes, I can write documentation
[ ] No, but I can provide feedback
```

2. **Provide justification**:
   - Show community demand (Stack Overflow trends, GitHub activity)
   - Demonstrate use cases (what would you build?)
   - Link to popular frameworks/tools
   - Offer to help with implementation

3. **Engage with community**:
   - Upvote existing requests
   - Comment with your use case
   - Offer to beta test adapters

### Prioritization Criteria

Requests are prioritized based on:

1. **Community demand** (upvotes, comments)
2. **Ecosystem maturity** (stable tooling, frameworks)
3. **Contributor availability** (someone willing to build adapters)
4. **Strategic value** (fits roadmap, complements existing languages)
5. **Ease of implementation** (standardized tooling, similar to existing adapters)

**High priority signals**:
- 10+ upvotes on GitHub issue
- Active contributor volunteering to create adapters
- Mature ecosystem with stable linting/testing tools
- Strategic fit (e.g., Dart for Flutter, Scala for JVM functional)

---

## FAQ

### Q: Why does PHP have adapters but Python doesn't?

**A**: PHP adapter was the **proof of concept** to validate the adapter pattern. Python, Java, and TypeScript are next in line. The framework is designed to support **all languages equally** - PHP just happened to be first.

### Q: Can I use the framework with unsupported languages?

**A**: Yes! Generic agents (like context-sync, external-ai-coordinator) work language-agnostically. You just won't have language-specific validation/testing until adapters exist. You can also create your own adapter following the guide in `docs/ADDING_LANGUAGE_SUPPORT.md`.

### Q: How long does it take to create an adapter?

**A**:
- **Validation adapter**: 4-8 hours (if familiar with language ecosystem)
- **Testing adapter**: 3-6 hours (test framework integration)
- **Research adapter**: 2-4 hours (documentation and best practices)
- **Total**: 1-2 days for all three adapters

### Q: What if my language has multiple ecosystems? (e.g., JavaScript frontend vs backend)

**A**: Create separate adapters if patterns differ significantly:
- `javascript-validation` (general)
- `react-validation` (frontend-specific)
- `nodejs-validation` (backend-specific)

Or use one adapter with framework detection:
- `javascript-validation` detects React vs Node.js and adjusts patterns

### Q: Can I create a framework-specific adapter?

**A**: Yes! Examples:
- `laravel-validation` (PHP Laravel-specific)
- `django-validation` (Python Django-specific)
- `spring-validation` (Java Spring Boot-specific)

This provides more specialized validation than general language adapters.

### Q: How do I know which adapter my project will use?

**A**: Detection is automatic based on:
1. Explicit config (`.claude/adapter-config.yml`)
2. Context file (`Tech Stack` in `claude.md`)
3. Project files (e.g., `composer.json` → PHP)
4. File extensions (e.g., `*.py` → Python)

See `adapters/ADAPTER_INTERFACE.md` for full detection logic.

### Q: What if I disagree with a security pattern in an adapter?

**A**: Adapters are customizable:
1. Override in `.claude/adapter-config.yml`
2. Disable specific patterns
3. Add custom patterns
4. Fork adapter and maintain your version
5. Submit PR to improve upstream adapter

### Q: Can adapters work with older language versions?

**A**: Adapters should support:
- **Latest stable** (primary target)
- **Previous major version** (compatibility)
- **LTS versions** (long-term support)

Example: PHP adapter supports PHP 8.x and 7.4 (LTS until Nov 2022, but still common).

### Q: Are adapters versioned?

**A**: Yes! Each adapter has a version in frontmatter:
```yaml
version: 1.0
```

Breaking changes require major version bump. Agents can specify minimum required version.

---

## Summary

**Current state**:
- ✅ PHP: Validation complete, testing/research coming soon
- 🔄 Python, Java, TypeScript: Framework ready, adapters needed
- 🔄 Go, Rust, Ruby, C#: Framework ready, lower priority
- 📋 Other languages: Community-driven based on demand

**How to help**:
1. **Contribute adapters** for your language (Python, Java, TypeScript most needed)
2. **Test existing adapters** with real projects
3. **Request languages** via GitHub issues
4. **Share examples** of framework usage in your language
5. **Improve documentation** for your language ecosystem

**Resources**:
- Adapter interface: `adapters/ADAPTER_INTERFACE.md`
- Adapter examples: `adapters/ADAPTER_EXAMPLES.md`
- How to add language: `docs/ADDING_LANGUAGE_SUPPORT.md`
- Existing adapters: `skills/*-validation.md`

---

**The framework is truly language-agnostic. We just need adapters to unlock each language's full potential. Help us build them!**
