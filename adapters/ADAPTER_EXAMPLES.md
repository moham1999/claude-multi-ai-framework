# Adapter Examples: Multi-Language Comparison

**Purpose**: Show how different language adapters implement the same validation patterns, making it easy to create new adapters by comparing existing ones.

---

## Table of Contents

1. [Introduction to Adapter Patterns](#introduction-to-adapter-patterns)
2. [PHP Validation Adapter (Reference)](#php-validation-adapter-reference)
3. [Python Validation Adapter (Sketch)](#python-validation-adapter-sketch)
4. [Java Validation Adapter (Sketch)](#java-validation-adapter-sketch)
5. [TypeScript Validation Adapter (Sketch)](#typescript-validation-adapter-sketch)
6. [Common Patterns Across All Adapters](#common-patterns-across-all-adapters)
7. [Language-Specific Features](#language-specific-features)
8. [Design Patterns and Best Practices](#design-patterns-and-best-practices)

---

## Introduction to Adapter Patterns

All validation adapters follow the same high-level structure but adapt it to their language's ecosystem:

### Universal Adapter Structure

```
1. Frontmatter (metadata)
   ├─ name, description, version
   ├─ adapter_type, language
   └─ allowed-tools

2. Capabilities
   ├─ Linting (coding style)
   ├─ Security (vulnerability scanning)
   ├─ Standards (language conventions)
   └─ Best Practices (design patterns)

3. Detection Strategy
   ├─ Project files (package.json, composer.json, etc.)
   ├─ File extensions (.py, .php, .java, .ts)
   └─ Framework indicators

4. Tool Requirements
   ├─ Required tools (language runtime, package manager)
   ├─ Recommended tools (linters, security scanners)
   └─ Installation instructions

5. Output Format
   └─ Standardized JSON validation report
```

### Key Differences Between Languages

| Aspect | PHP | Python | Java | TypeScript |
|--------|-----|--------|------|------------|
| **Linter** | phpcs | pylint/black | Checkstyle | ESLint |
| **Standards** | PSR-12 | PEP-8 | Google Style | Airbnb Style |
| **Security** | Manual patterns | Bandit | SpotBugs | npm audit |
| **Package Manager** | Composer | pip | Maven/Gradle | npm/yarn |
| **Static Analysis** | Psalm/PHPStan | mypy | SpotBugs | TypeScript compiler |

---

## PHP Validation Adapter (Reference)

**Location**: `skills/php-validation.md`
**Status**: Implemented

### Frontmatter

```yaml
---
name: php-validation
description: PHP code validation adapter providing PSR-12 linting, security checks, and best practices validation
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: php
version: 1.0
---
```

### Linting Configuration

```yaml
linter:
  tool: phpcs
  standard: PSR12
  config_file: .phpcs.xml|phpcs.xml|.phpcs.xml.dist
  command: phpcs --standard=PSR12 --report=json {file}
  fallback: php -l {file}  # Syntax check if phpcs unavailable
```

### Security Patterns

#### SQL Injection
```php
// VULNERABLE:
mysqli_query($conn, "SELECT * FROM users WHERE id = " . $_GET['id']);

// SAFE:
$stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$id]);
```

#### XSS
```php
// VULNERABLE:
echo $_GET['name'];

// SAFE:
echo htmlspecialchars($_GET['name'], ENT_QUOTES, 'UTF-8');
```

### Detection Logic

```bash
# Check for PHP project
if [ -f "composer.json" ]; then
    echo "PHP project detected"
fi

# Check for PHP files
if ls *.php >/dev/null 2>&1; then
    echo "PHP files found"
fi
```

### Best Practices

```yaml
best_practices:
  type_hints:
    description: All parameters and return types should have type declarations
    severity: medium

  dependency_injection:
    description: Dependencies should be injected, not instantiated
    severity: medium
```

---

## Python Validation Adapter (Sketch)

**Location**: `skills/python-validation.md` (to be created)
**Status**: Planned

### Frontmatter

```yaml
---
name: python-validation
description: Python code validation adapter providing PEP-8 linting, security checks, and best practices validation
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: python
version: 1.0
---
```

### Linting Configuration

```yaml
linter:
  primary: black
  command: black --check --diff {file}
  config_file: pyproject.toml|setup.cfg|.black.ini

  secondary: pylint
  command: pylint --output-format=json {file}
  config_file: .pylintrc|pylintrc|pyproject.toml

  formatter: black
  command: black {file}

  fallback: python -m py_compile {file}  # Syntax check
```

### Security Patterns

#### SQL Injection
```python
# VULNERABLE:
cursor.execute("SELECT * FROM users WHERE id = " + user_id)

# SAFE:
cursor.execute("SELECT * FROM users WHERE id = ?", (user_id,))
# Or with named parameters:
cursor.execute("SELECT * FROM users WHERE id = :id", {"id": user_id})
```

#### Command Injection
```python
# VULNERABLE:
os.system("ls -la " + user_dir)

# SAFE:
subprocess.run(["ls", "-la", user_dir], check=True)
```

#### Pickle Deserialization
```python
# VULNERABLE:
data = pickle.loads(untrusted_data)  # Remote code execution

# SAFE:
data = json.loads(untrusted_data)  # Use JSON instead
```

### Security Tools

```yaml
security:
  tools:
    - name: bandit
      purpose: Security vulnerability scanner
      command: bandit -r {path} -f json
      install: pip install bandit

    - name: safety
      purpose: Check dependencies for known vulnerabilities
      command: safety check --json
      install: pip install safety

    - name: manual-patterns
      patterns:
        - sql_injection
        - command_injection
        - pickle_usage
        - eval_usage
        - hardcoded_secrets
```

### Detection Logic

```bash
# Check for Python project
if [ -f "requirements.txt" ] || [ -f "setup.py" ] || [ -f "pyproject.toml" ]; then
    echo "Python project detected"
    exit 0
fi

# Check for Python files
if ls *.py >/dev/null 2>&1 || ls src/*.py >/dev/null 2>&1; then
    echo "Python files found"
    exit 0
fi

# Check for virtual environment
if [ -d "venv" ] || [ -d ".venv" ] || [ -d "env" ]; then
    echo "Python virtual environment found"
    exit 0
fi
```

### Best Practices

```yaml
best_practices:
  type_hints:
    description: Use type hints (PEP 484) for function parameters and returns
    check: Look for functions without -> return type
    severity: medium
    example: |
      # BAD:
      def calculate(a, b):
          return a + b

      # GOOD:
      def calculate(a: float, b: float) -> float:
          return a + b

  docstrings:
    description: All public functions should have docstrings (PEP 257)
    check: Functions starting with def (not _) should have """..."""
    severity: low
    example: |
      # GOOD:
      def calculate(a: float, b: float) -> float:
          """Calculate the sum of two numbers.

          Args:
              a: First number
              b: Second number

          Returns:
              The sum of a and b
          """
          return a + b

  context_managers:
    description: Use context managers for resource management
    check: Look for file operations without 'with' statement
    severity: medium
    example: |
      # BAD:
      f = open('file.txt')
      data = f.read()
      f.close()

      # GOOD:
      with open('file.txt') as f:
          data = f.read()

  comprehensions:
    description: Prefer list/dict comprehensions over loops for simple transformations
    severity: low
```

### Standards

```yaml
standards:
  - name: PEP-8
    url: https://peps.python.org/pep-0008/
    checks:
      - indentation_4_spaces
      - max_line_length_79
      - imports_order
      - naming_conventions
      - whitespace_rules
```

---

## Java Validation Adapter (Sketch)

**Location**: `skills/java-validation.md` (to be created)
**Status**: Planned

### Frontmatter

```yaml
---
name: java-validation
description: Java code validation adapter providing Checkstyle linting, security checks, and best practices validation
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: java
version: 1.0
---
```

### Linting Configuration

```yaml
linter:
  tool: checkstyle
  standard: google_checks.xml
  command: checkstyle -c google_checks.xml {file}
  config_file: checkstyle.xml|google_checks.xml

  alternative: spotless
  command: mvn spotless:check

  fallback: javac -Xlint:all {file}  # Compiler warnings
```

### Security Patterns

#### SQL Injection
```java
// VULNERABLE:
String query = "SELECT * FROM users WHERE id = " + userId;
Statement stmt = connection.createStatement();
ResultSet rs = stmt.executeQuery(query);

// SAFE:
String query = "SELECT * FROM users WHERE id = ?";
PreparedStatement pstmt = connection.prepareStatement(query);
pstmt.setString(1, userId);
ResultSet rs = pstmt.executeQuery();
```

#### Path Traversal
```java
// VULNERABLE:
File file = new File(userInput);

// SAFE:
Path basePath = Paths.get("/safe/directory");
Path requestedPath = basePath.resolve(userInput).normalize();
if (!requestedPath.startsWith(basePath)) {
    throw new SecurityException("Path traversal detected");
}
```

#### Deserialization
```java
// VULNERABLE:
ObjectInputStream ois = new ObjectInputStream(inputStream);
Object obj = ois.readObject();  // Remote code execution

// SAFE:
// Use JSON instead, or implement custom readObject() with validation
```

### Security Tools

```yaml
security:
  tools:
    - name: spotbugs
      purpose: Static analysis for bugs and security issues
      command: mvn spotbugs:check
      install: Add to pom.xml

    - name: find-sec-bugs
      purpose: SpotBugs plugin for security audits
      command: mvn spotbugs:check

    - name: dependency-check
      purpose: Check dependencies for known vulnerabilities
      command: mvn dependency-check:check

    - name: manual-patterns
      patterns:
        - sql_injection
        - path_traversal
        - xxe_injection
        - deserialization
        - weak_crypto
```

### Detection Logic

```bash
# Check for Java project
if [ -f "pom.xml" ] || [ -f "build.gradle" ] || [ -f "build.gradle.kts" ]; then
    echo "Java project detected"
    exit 0
fi

# Check for Java files
if ls *.java >/dev/null 2>&1 || ls src/main/java/**/*.java >/dev/null 2>&1; then
    echo "Java files found"
    exit 0
fi

# Check for Maven/Gradle wrapper
if [ -f "mvnw" ] || [ -f "gradlew" ]; then
    echo "Java build tool detected"
    exit 0
fi
```

### Best Practices

```yaml
best_practices:
  immutability:
    description: Prefer immutable objects and final fields
    severity: medium
    example: |
      // GOOD:
      public final class User {
          private final String name;
          private final String email;

          public User(String name, String email) {
              this.name = name;
              this.email = email;
          }
      }

  exception_handling:
    description: Catch specific exceptions, not generic Exception
    severity: medium
    example: |
      // BAD:
      try {
          // code
      } catch (Exception e) {
          e.printStackTrace();
      }

      // GOOD:
      try {
          // code
      } catch (IOException e) {
          logger.error("IO error", e);
      } catch (SQLException e) {
          logger.error("Database error", e);
      }

  resource_management:
    description: Use try-with-resources for AutoCloseable
    severity: high
    example: |
      // BAD:
      FileInputStream fis = new FileInputStream("file.txt");
      try {
          // use fis
      } finally {
          fis.close();
      }

      // GOOD:
      try (FileInputStream fis = new FileInputStream("file.txt")) {
          // use fis
      }  // auto-closed

  dependency_injection:
    description: Use constructor injection with final fields
    severity: medium
```

### Standards

```yaml
standards:
  - name: Google Java Style Guide
    url: https://google.github.io/styleguide/javaguide.html
    checks:
      - indentation_2_spaces
      - brace_style
      - imports_order
      - naming_conventions
      - javadoc_requirements
```

---

## TypeScript Validation Adapter (Sketch)

**Location**: `skills/typescript-validation.md` (to be created)
**Status**: Planned

### Frontmatter

```yaml
---
name: typescript-validation
description: TypeScript code validation adapter providing ESLint linting, security checks, and best practices validation
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: typescript
version: 1.0
---
```

### Linting Configuration

```yaml
linter:
  tool: eslint
  standard: airbnb-typescript
  command: eslint --format json {file}
  config_file: .eslintrc.js|.eslintrc.json|eslint.config.js

  formatter: prettier
  command: prettier --check {file}
  config_file: .prettierrc|prettier.config.js

  type_checker: tsc
  command: tsc --noEmit
  config_file: tsconfig.json

  fallback: tsc --noEmit {file}  # Type check only
```

### Security Patterns

#### XSS
```typescript
// VULNERABLE:
const html = `<div>${userInput}</div>`;
element.innerHTML = html;

// SAFE (React):
return <div>{userInput}</div>;  // Auto-escaped

// SAFE (vanilla):
element.textContent = userInput;
// Or use DOMPurify:
element.innerHTML = DOMPurify.sanitize(userInput);
```

#### Prototype Pollution
```typescript
// VULNERABLE:
function merge(target: any, source: any) {
  for (const key in source) {
    target[key] = source[key];  // Can pollute __proto__
  }
}

// SAFE:
function merge(target: any, source: any) {
  for (const key in source) {
    if (Object.prototype.hasOwnProperty.call(source, key) && key !== '__proto__') {
      target[key] = source[key];
    }
  }
}
```

#### ReDoS (Regular Expression Denial of Service)
```typescript
// VULNERABLE:
const regex = /^(a+)+$/;  // Catastrophic backtracking

// SAFE:
const regex = /^a+$/;  // Linear time
```

### Security Tools

```yaml
security:
  tools:
    - name: npm-audit
      purpose: Check dependencies for known vulnerabilities
      command: npm audit --json

    - name: eslint-plugin-security
      purpose: ESLint rules for security
      command: eslint --plugin security {file}

    - name: snyk
      purpose: Find and fix vulnerabilities
      command: snyk test --json

    - name: manual-patterns
      patterns:
        - xss
        - prototype_pollution
        - redos
        - eval_usage
        - hardcoded_secrets
```

### Detection Logic

```bash
# Check for TypeScript project
if [ -f "tsconfig.json" ]; then
    echo "TypeScript project detected"
    exit 0
fi

# Check for package.json with TypeScript dependency
if [ -f "package.json" ] && grep -q "typescript" package.json; then
    echo "TypeScript dependency found"
    exit 0
fi

# Check for TypeScript files
if ls *.ts >/dev/null 2>&1 || ls src/**/*.ts >/dev/null 2>&1; then
    echo "TypeScript files found"
    exit 0
fi
```

### Best Practices

```yaml
best_practices:
  strict_mode:
    description: Enable strict mode in tsconfig.json
    check: Verify "strict": true in tsconfig.json
    severity: high
    example: |
      // tsconfig.json
      {
        "compilerOptions": {
          "strict": true,
          "noImplicitAny": true,
          "strictNullChecks": true,
          "strictFunctionTypes": true
        }
      }

  type_annotations:
    description: Prefer explicit type annotations over 'any'
    severity: medium
    example: |
      // BAD:
      function process(data: any) {
          return data.value;
      }

      // GOOD:
      interface Data {
          value: string;
      }
      function process(data: Data): string {
          return data.value;
      }

  async_await:
    description: Use async/await instead of promise chains
    severity: low
    example: |
      // BAD:
      function getData() {
          return fetch(url)
              .then(res => res.json())
              .then(data => processData(data));
      }

      // GOOD:
      async function getData() {
          const res = await fetch(url);
          const data = await res.json();
          return processData(data);
      }

  immutability:
    description: Use readonly and const where possible
    severity: medium
    example: |
      // GOOD:
      interface User {
          readonly id: string;
          readonly name: string;
      }

      const config: Readonly<Config> = { ... };
```

### Standards

```yaml
standards:
  - name: Airbnb TypeScript Style Guide
    url: https://github.com/airbnb/javascript
    checks:
      - indentation_2_spaces
      - semicolons_required
      - single_quotes
      - trailing_commas
      - naming_conventions
```

---

## Common Patterns Across All Adapters

### 1. Frontmatter Structure

All adapters use YAML frontmatter with consistent fields:

```yaml
---
name: {language}-{capability}
description: Brief description of adapter purpose
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation|testing|research
language: php|python|java|typescript
version: 1.0
---
```

### 2. Detection Strategy Pattern

All adapters implement a fallback detection hierarchy:

```
1. Explicit config (.claude/adapter-config.yml)
2. Context file (Tech Stack in CLAUDE.md)
3. Package manager files (composer.json, package.json, etc.)
4. Source files (*.php, *.py, etc.)
5. Framework indicators (artisan, manage.py, etc.)
```

### 3. Tool Fallback Pattern

All adapters provide graceful degradation:

```yaml
primary_tool: Advanced linting/analysis
fallback_tool: Basic syntax checking
error_handling: Warn user, provide installation instructions
```

**Examples**:
- PHP: `phpcs` → `php -l`
- Python: `black` + `pylint` → `python -m py_compile`
- Java: `checkstyle` → `javac -Xlint`
- TypeScript: `eslint` → `tsc --noEmit`

### 4. Security Pattern Structure

All adapters check common vulnerability categories:

```yaml
security:
  - injection_attacks (SQL, Command, XXE, etc.)
  - xss (Cross-site scripting)
  - authentication_issues
  - cryptography_weaknesses
  - hardcoded_secrets
  - dependency_vulnerabilities
```

### 5. Output Format Standard

All adapters produce consistent JSON reports:

```json
{
  "adapter": "{language}-validation",
  "version": "1.0",
  "language": "{language}",
  "timestamp": "ISO-8601",
  "files_validated": ["..."],
  "status": "passed|passed_with_warnings|failed",

  "syntax": { "status": "...", "errors": [] },
  "linting": { "tool": "...", "violations": [] },
  "security": { "status": "...", "vulnerabilities": [] },
  "standards": { "compliance": "...", "violations": [] },
  "best_practices": { "recommendations": [] },

  "summary": {
    "total_issues": 0,
    "errors": 0,
    "warnings": 0,
    "passed": true
  }
}
```

---

## Language-Specific Features

### PHP: Framework Integration

PHP adapter can detect and provide framework-specific advice:

```yaml
frameworks:
  laravel:
    validation: Use $request->validate()
    security: Use Laravel's built-in escaping
    eloquent: Use query builder or Eloquent ORM

  symfony:
    validation: Use Symfony Validator component
    security: Use Security component
    doctrine: Use DQL or Query Builder

  wordpress:
    validation: Use sanitize_* functions
    security: Use esc_* functions
    database: Use $wpdb->prepare()
```

### Python: Virtual Environment Awareness

Python adapter handles virtual environments:

```bash
# Activate virtual environment if present
if [ -f "venv/bin/activate" ]; then
    source venv/bin/activate
fi

# Use virtual environment's tools
if [ -f "venv/bin/pylint" ]; then
    ./venv/bin/pylint {file}
else
    pylint {file}
fi
```

### Java: Build Tool Integration

Java adapter integrates with Maven/Gradle:

```yaml
build_integration:
  maven:
    validate: mvn validate
    test: mvn test
    lint: mvn checkstyle:check
    security: mvn dependency-check:check

  gradle:
    validate: gradle check
    test: gradle test
    lint: gradle checkstyleMain
    security: gradle dependencyCheckAnalyze
```

### TypeScript: Module System Awareness

TypeScript adapter understands different module systems:

```yaml
module_systems:
  esm:
    import: "import { foo } from 'bar'"
    export: "export { foo }"

  commonjs:
    import: "const { foo } = require('bar')"
    export: "module.exports = { foo }"

  checks:
    - Consistent module system usage
    - No mixing ESM and CommonJS
    - Proper tsconfig.json module setting
```

---

## Design Patterns and Best Practices

### Pattern 1: Progressive Enhancement

Start with basic validation and enhance when tools are available:

```
Level 1: Syntax check (always available - language compiler)
Level 2: Linting (if linter installed)
Level 3: Security scanning (if scanner installed)
Level 4: Static analysis (if analyzer installed)
Level 5: Framework-specific (if framework detected)
```

### Pattern 2: Configuration Hierarchy

Allow customization at multiple levels:

```
1. Adapter defaults (in adapter file)
2. User global config (~/.claude/config.yml)
3. Project config (.claude/adapter-config.yml)
4. Local override (.claude/adapter-config.local.yml) [git-ignored]
5. Runtime flags (command-line arguments)
```

### Pattern 3: Extensibility Points

Make adapters extensible for custom rules:

```yaml
# .claude/adapter-config.yml
{language}:
  custom_rules:
    - name: rule_name
      pattern: regex_pattern
      severity: error|warning|info
      message: "Description of violation"

  custom_security:
    - name: custom_vulnerability
      pattern: dangerous_function_pattern
      severity: high
      fix_suggestion: "Use safe_function instead"
```

### Pattern 4: Performance Optimization

Cache results and parallelize when possible:

```yaml
performance:
  caching:
    enabled: true
    cache_dir: .cache/validation
    cache_key: file_path + file_mtime
    ttl: 3600  # 1 hour

  parallelization:
    enabled: true
    max_workers: 4
    batch_size: 10
```

### Pattern 5: Reporting Consistency

Always provide actionable feedback:

```yaml
violation_format:
  file: "path/to/file.ext"
  line: 42
  column: 15
  severity: error|warning|info
  rule: "rule-name"
  message: "Human-readable description"
  fix: "Suggested fix or how to resolve"
  docs: "URL to documentation about this rule"
```

---

## Creating Your Own Adapter

### Step-by-Step Guide

1. **Choose language and capability**: e.g., `rust-validation`

2. **Create adapter file**: `skills/rust-validation.md`

3. **Copy structure from this guide**: Use PHP as template

4. **Customize for your language**:
   ```yaml
   linter:
     tool: clippy
     command: cargo clippy -- -D warnings
     fallback: rustc --check {file}
   ```

5. **Define security patterns**:
   ```rust
   // VULNERABLE: Unsafe block without justification
   unsafe { ... }

   // SAFE: Document why unsafe is needed
   // SAFETY: This is safe because...
   unsafe { ... }
   ```

6. **Implement detection**:
   ```bash
   if [ -f "Cargo.toml" ]; then
       echo "Rust project detected"
   fi
   ```

7. **Test your adapter**:
   - Create test project with intentional violations
   - Run validation through agent
   - Verify all patterns detected
   - Check fallback behavior

8. **Document usage examples**

### Quick Reference Checklist

- [ ] Frontmatter with all required fields
- [ ] Linting configuration with fallback
- [ ] Security patterns (at least 5 common vulnerabilities)
- [ ] Language standards and conventions
- [ ] Best practices (at least 5)
- [ ] Detection logic (at least 3 methods)
- [ ] Tool requirements and installation
- [ ] Output format specification
- [ ] Usage examples
- [ ] Error handling and fallbacks
- [ ] Performance considerations
- [ ] Testing instructions

---

**This guide shows the patterns common to all adapters while highlighting language-specific differences. Use it as a reference when creating new adapters or understanding existing ones.**
