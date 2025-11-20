---
name: php-validation
description: PHP code validation adapter providing PSR-12 linting, security checks, and best practices validation
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: php
version: 1.0
---

# PHP Validation Adapter

## Purpose

This adapter provides PHP-specific validation knowledge for the generic `code-validator` agent. It implements comprehensive linting, security scanning, standards checking, and best practices validation for PHP codebases.

## Adapter Type

**Type**: `validation`
**Language**: `php`
**Version**: `1.0`

## Capabilities

### 1. Linting

**Primary Tool**: PHP CodeSniffer (phpcs)

```yaml
linter:
  tool: phpcs
  standard: PSR12
  config_file: .phpcs.xml|phpcs.xml|.phpcs.xml.dist
  command: phpcs --standard=PSR12 --report=json {file}
  fallback: php -l {file}  # Syntax check if phpcs unavailable
```

**Installation Check**:
```bash
command -v phpcs >/dev/null 2>&1
# If not found: composer global require squizlabs/php_codesniffer
```

**Standards Supported**:
- PSR-12 (default)
- PSR-2 (legacy)
- PSR-1 (basic)
- Custom standards (if .phpcs.xml present)

**Linting Procedure**:
1. Check for local phpcs: `vendor/bin/phpcs`
2. Check for global phpcs: `phpcs`
3. Fallback to syntax check: `php -l`
4. Parse output and report violations

### 2. Security Scanning

**Tools**:

```yaml
security:
  tools:
    - name: php-security-checker
      purpose: Check composer dependencies for known vulnerabilities
      command: security-checker security:check composer.lock

    - name: psalm
      purpose: Static analysis with security taint analysis
      command: psalm --taint-analysis

    - name: phpstan
      purpose: Static analysis with security rules
      command: phpstan analyse --level=max

    - name: manual-patterns
      purpose: Pattern matching for common vulnerabilities
      patterns:
        - sql_injection
        - xss
        - command_injection
        - file_inclusion
        - insecure_crypto
        - hardcoded_secrets
```

**Security Vulnerability Patterns**:

#### SQL Injection
```php
// VULNERABLE patterns to detect:
mysqli_query($conn, "SELECT * FROM users WHERE id = " . $_GET['id']);
$db->query("SELECT * FROM table WHERE name = '$name'");
$wpdb->query("DELETE FROM table WHERE id = {$_POST['id']}");

// SAFE patterns to verify:
$stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$id]);
```

#### XSS (Cross-Site Scripting)
```php
// VULNERABLE:
echo $_GET['name'];
echo $user_input;
print "<div>$_POST['content']</div>";

// SAFE:
echo htmlspecialchars($_GET['name'], ENT_QUOTES, 'UTF-8');
echo esc_html($user_input);  // WordPress
echo e($input);  // Laravel
```

#### Command Injection
```php
// VULNERABLE:
exec("ls -la " . $_GET['dir']);
system("rm -rf " . $user_path);
shell_exec("convert $file output.pdf");

// SAFE:
$dir = escapeshellarg($_GET['dir']);
exec("ls -la " . $dir);
// Better: Use native PHP functions instead of shell commands
```

#### File Inclusion
```php
// VULNERABLE:
include($_GET['page'] . '.php');
require_once($user_input);
include("templates/" . $_POST['template']);

// SAFE:
$allowed = ['home', 'about', 'contact'];
if (in_array($_GET['page'], $allowed, true)) {
    include($_GET['page'] . '.php');
}
```

#### Insecure Cryptography
```php
// VULNERABLE:
md5($password);  // MD5 is broken
sha1($password);  // SHA1 is weak
base64_encode($secret);  // Not encryption
$encrypted = openssl_encrypt($data, 'DES-ECB', $key);  // Weak cipher

// SAFE:
password_hash($password, PASSWORD_ARGON2ID);
password_verify($input, $hash);
sodium_crypto_secretbox($message, $nonce, $key);
```

#### Hardcoded Secrets
```php
// VULNERABLE patterns to detect:
$api_key = "sk_live_abc123";
$password = "admin123";
$db_pass = "p@ssw0rd";
define('SECRET_KEY', 'hardcoded-secret');

// SAFE:
$api_key = getenv('API_KEY');
$password = $_ENV['DB_PASSWORD'];
```

#### CSV Injection
```php
// VULNERABLE:
fputcsv($file, [$_POST['name'], $_POST['email']]);

// SAFE:
function escapeCsvInjection($value) {
    if (preg_match('/^[=+\-@]/', $value)) {
        return "'" . $value;
    }
    return $value;
}
```

**Security Check Procedure**:
1. Run automated security scanners (if available)
2. Pattern match for common vulnerabilities
3. Check composer.lock for known CVEs
4. Verify input validation and sanitization
5. Check for dangerous functions usage
6. Scan for hardcoded credentials

### 3. Coding Standards

**Standard**: PSR-12 (PHP Standards Recommendation)

```yaml
standards:
  - name: PSR-12
    url: https://www.php-fig.org/psr/psr-12/
    checks:
      - namespace_declaration
      - use_statements_order
      - class_declaration_format
      - method_declaration_format
      - visibility_keywords
      - brace_placement
      - indentation_4_spaces
      - line_length_120
      - encoding_utf8_no_bom
```

**Key PSR-12 Requirements**:
- Files MUST use only `<?php` tags
- Files MUST use UTF-8 without BOM
- Files SHOULD declare symbols OR execute logic, not both
- Namespace and use declarations follow specific formatting
- Class opening braces on own line
- Method opening braces on own line
- Visibility MUST be declared on all properties and methods
- Control structure keywords have one space after them
- Opening braces for control structures on same line

**Validation Checks**:
```php
// Check namespace declaration
namespace App\Services;  // ✓ Correct

// Check use statements (alphabetically ordered within groups)
use App\Models\User;
use App\Models\Product;
use Exception;
use InvalidArgumentException;

// Check class declaration
class UserService  // Opening brace on next line
{
    // Check property visibility and type hints
    private UserRepository $repository;  // ✓ Correct

    // Check method declaration
    public function getUser(int $id): ?User  // ✓ Type hints
    {
        // Check indentation (4 spaces)
        if ($id <= 0) {  // Control structure brace on same line
            throw new InvalidArgumentException('Invalid ID');
        }

        return $this->repository->find($id);
    }
}
```

### 4. Best Practices

```yaml
best_practices:
  type_hints:
    description: All parameters and return types should have type declarations
    check: Look for functions without type hints
    severity: medium

  error_handling:
    description: Proper exception handling with typed exceptions
    check: Verify try-catch blocks and exception types
    severity: medium

  solid_principles:
    single_responsibility:
      description: Each class should have one responsibility
      check: Class length, method count, complexity
      severity: low

    open_closed:
      description: Use interfaces and abstract classes for extensibility
      check: Use of interfaces, abstract classes
      severity: low

    dependency_injection:
      description: Dependencies should be injected, not instantiated
      check: new keyword in constructors, type-hinted constructor params
      severity: medium

  documentation:
    description: PHPDoc blocks for classes and methods
    check: Presence of /** */ blocks with @param, @return, @throws
    severity: low

  immutability:
    description: Prefer readonly properties and immutable objects
    check: Use of readonly keyword (PHP 8.1+)
    severity: low

  null_safety:
    description: Proper null handling with nullable types
    check: Use of ?Type, null checks before access
    severity: medium

  array_typing:
    description: Document array types in PHPDoc
    check: @param array{key: type} or @return Type[]
    severity: low
```

**Best Practices Checks**:

#### Type Hints
```php
// BAD:
public function getUser($id) {
    return $this->repository->find($id);
}

// GOOD:
public function getUser(int $id): ?User {
    return $this->repository->find($id);
}
```

#### Error Handling
```php
// BAD:
public function divide($a, $b) {
    return $a / $b;  // No validation
}

// GOOD:
public function divide(float $a, float $b): float {
    if ($b === 0.0) {
        throw new InvalidArgumentException('Division by zero');
    }
    return $a / $b;
}
```

#### Dependency Injection
```php
// BAD:
class OrderService {
    private $repository;

    public function __construct() {
        $this->repository = new OrderRepository();  // Hard dependency
    }
}

// GOOD:
class OrderService {
    public function __construct(
        private readonly OrderRepositoryInterface $repository
    ) {}
}
```

#### Documentation
```php
// BAD:
public function calculate($amount, $rate) {
    return $amount * $rate;
}

// GOOD:
/**
 * Calculate the total amount with applied rate
 *
 * @param float $amount The base amount
 * @param float $rate The rate to apply (e.g., 0.15 for 15%)
 * @return float The calculated total
 * @throws InvalidArgumentException If rate is negative
 */
public function calculate(float $amount, float $rate): float {
    if ($rate < 0) {
        throw new InvalidArgumentException('Rate cannot be negative');
    }
    return $amount * $rate;
}
```

## Detection Strategy

This adapter is selected when any of the following conditions are met:

### 1. Explicit Configuration (Highest Priority)

```yaml
# .claude/adapter-config.yml
language: php
validation_adapter: php-validation
```

### 2. Context File Detection

Look for Tech Stack in `.claude/CLAUDE.md`:
```markdown
## Tech Stack
- **Language**: PHP 8.x
- **Framework**: Laravel|Symfony|WordPress
```

### 3. Project File Detection

Check for presence of:
- `composer.json` (PHP project)
- `*.php` files in root or src/
- `vendor/` directory
- PHP frameworks: `artisan`, `bin/console`, `cv`

### 4. File Extension Detection

When validating specific files:
- Files with `.php` extension
- Files with `.phtml` extension (templates)

**Detection Priority Order**:
1. Explicit config file
2. Context file tech stack
3. composer.json presence
4. PHP files in project
5. Framework indicators

**Auto-Detection Code**:
```bash
# Check for PHP project
if [ -f "composer.json" ]; then
    echo "PHP project detected via composer.json"
    exit 0
fi

# Check for PHP files
if ls *.php >/dev/null 2>&1 || ls src/*.php >/dev/null 2>&1; then
    echo "PHP project detected via .php files"
    exit 0
fi

# Check context file
if grep -q "PHP\|php" .claude/CLAUDE.md 2>/dev/null; then
    echo "PHP detected in context file"
    exit 0
fi

# Check for PHP frameworks
if [ -f "artisan" ] || [ -f "bin/console" ] || [ -f "cv" ]; then
    echo "PHP framework detected"
    exit 0
fi

echo "Not a PHP project"
exit 1
```

## Usage by Generic Code-Validator

The generic `code-validator` agent invokes this adapter as follows:

### Step 1: Detect Language
```
code-validator reads project files
→ Detects PHP via composer.json
→ Loads ~/.claude/skills/php-validation/SKILL.md
```

### Step 2: Load Adapter Knowledge
```
Adapter provides:
- Linting commands (phpcs)
- Security patterns to check
- Standards to validate (PSR-12)
- Best practices to verify
```

### Step 3: Execute Validation
```
code-validator uses adapter knowledge to:
1. Run phpcs with PSR-12 standard
2. Pattern match for security issues
3. Check coding standards compliance
4. Validate best practices
```

### Step 4: Report Results
```
Adapter provides formatting for:
- Linting violations with line numbers
- Security findings with severity
- Standards violations with fixes
- Best practice recommendations
```

## Configuration

### Default Configuration

```yaml
# ~/.claude/skills/php-validation/config.yml
adapter_type: validation
language: php
version: 1.0

linter:
  tool: phpcs
  standard: PSR12
  extensions: php,phtml
  ignore_patterns:
    - vendor/
    - node_modules/
    - cache/
    - .cache/

security:
  enabled: true
  patterns_file: patterns.yml
  strict_mode: true

standards:
  default: PSR12
  fallback: PSR2

best_practices:
  check_type_hints: true
  check_documentation: true
  check_solid: true
  min_php_version: "8.0"

reporting:
  format: json
  include_context: true
  show_fixes: true
```

### Custom Configuration

Projects can override via `.claude/adapter-config.yml`:
```yaml
php:
  linter:
    standard: PSR2  # Use PSR-2 instead
  security:
    strict_mode: false
  best_practices:
    min_php_version: "7.4"
```

## Tool Requirements

### Required Tools

1. **PHP CLI** (required)
   - Purpose: Syntax validation
   - Check: `php -v`
   - Install: System package manager

2. **Composer** (required)
   - Purpose: Dependency management
   - Check: `composer --version`
   - Install: https://getcomposer.org/

### Recommended Tools

3. **PHP CodeSniffer** (recommended)
   - Purpose: Linting and standards checking
   - Check: `phpcs --version`
   - Install: `composer global require squizlabs/php_codesniffer`
   - Fallback: Syntax check only with `php -l`

4. **Psalm** (optional)
   - Purpose: Static analysis
   - Check: `psalm --version`
   - Install: `composer require --dev vimeo/psalm`

5. **PHPStan** (optional)
   - Purpose: Static analysis
   - Check: `phpstan --version`
   - Install: `composer require --dev phpstan/phpstan`

### Installation Instructions

If tools are missing, provide these instructions:

```bash
# Install PHP CodeSniffer globally
composer global require squizlabs/php_codesniffer

# Or install locally in project
composer require --dev squizlabs/php_codesniffer

# Install Psalm for static analysis
composer require --dev vimeo/psalm

# Install PHPStan for static analysis
composer require --dev phpstan/phpstan

# Install security checker
composer require --dev enlightn/security-checker
```

## Validation Workflow

### Full Validation Process

```
1. Pre-flight Checks
   ├─> Detect PHP version
   ├─> Check tool availability
   └─> Load configuration

2. Syntax Validation
   ├─> Run: php -l {file}
   └─> Report syntax errors

3. Linting (if phpcs available)
   ├─> Run: phpcs --standard=PSR12 {file}
   ├─> Parse violations
   └─> Report with line numbers

4. Security Scanning
   ├─> Pattern match vulnerabilities
   ├─> Check dangerous functions
   ├─> Scan for secrets
   └─> Report security issues

5. Standards Compliance
   ├─> Verify PSR-12 compliance
   ├─> Check namespace declarations
   ├─> Validate class structure
   └─> Report violations

6. Best Practices
   ├─> Check type hints
   ├─> Verify error handling
   ├─> Check documentation
   ├─> Validate SOLID principles
   └─> Report recommendations

7. Generate Report
   ├─> Aggregate findings
   ├─> Calculate severity
   ├─> Provide fixes
   └─> Output JSON/Markdown
```

### Example Validation Command

```bash
# Full validation of a PHP file
phpcs --standard=PSR12 --report=json src/Services/UserService.php

# Syntax check fallback
php -l src/Services/UserService.php

# Security pattern scan
grep -rn "mysqli_query\|eval\|exec\|system" src/

# Static analysis (if available)
psalm src/Services/UserService.php
phpstan analyse src/Services/UserService.php
```

## Output Format

### Validation Report Structure

```json
{
  "adapter": "php-validation",
  "version": "1.0",
  "language": "php",
  "timestamp": "2025-11-02T17:00:00Z",
  "files_validated": ["src/Services/UserService.php"],
  "status": "passed_with_warnings",

  "syntax": {
    "status": "passed",
    "errors": []
  },

  "linting": {
    "tool": "phpcs",
    "standard": "PSR12",
    "violations": [
      {
        "file": "src/Services/UserService.php",
        "line": 25,
        "column": 5,
        "severity": "warning",
        "message": "Line exceeds 120 characters",
        "code": "Generic.Files.LineLength.TooLong",
        "fix": "Break line into multiple lines"
      }
    ],
    "total_violations": 1
  },

  "security": {
    "status": "passed",
    "vulnerabilities": [],
    "checks_performed": [
      "sql_injection",
      "xss",
      "command_injection",
      "file_inclusion",
      "insecure_crypto",
      "hardcoded_secrets",
      "csv_injection"
    ]
  },

  "standards": {
    "psr12_compliance": "passed",
    "violations": []
  },

  "best_practices": {
    "type_hints": "passed",
    "error_handling": "passed",
    "documentation": "warning",
    "recommendations": [
      {
        "severity": "low",
        "message": "Method 'processData' missing PHPDoc block",
        "file": "src/Services/UserService.php",
        "line": 45
      }
    ]
  },

  "summary": {
    "total_issues": 2,
    "errors": 0,
    "warnings": 2,
    "passed": true
  }
}
```

## Integration Examples

### Example 1: Validate Single File

```bash
# code-validator invokes php-validation adapter
php-validation validate src/Services/UserService.php

# Adapter executes:
1. php -l src/Services/UserService.php
2. phpcs --standard=PSR12 src/Services/UserService.php
3. grep -E "mysqli_query|eval|exec" src/Services/UserService.php
4. Check for type hints, documentation, etc.
```

### Example 2: Validate Entire Project

```bash
# Validate all PHP files
php-validation validate src/

# Adapter processes:
- Find all .php files in src/
- Validate each file
- Aggregate results
- Generate comprehensive report
```

### Example 3: Pre-commit Hook

```bash
#!/bin/bash
# .git/hooks/pre-commit

# Get list of PHP files being committed
FILES=$(git diff --cached --name-only --diff-filter=ACM | grep '\.php$')

if [ -n "$FILES" ]; then
    echo "Validating PHP files..."
    for FILE in $FILES; do
        # Use php-validation adapter
        php -l "$FILE" || exit 1
        phpcs --standard=PSR12 "$FILE" || exit 1
    done
fi
```

## Framework-Specific Validation

This adapter can be extended for framework-specific validation:

### Laravel-Specific Checks
```php
// CHECK: Use Laravel helpers and facades appropriately
use Illuminate\Support\Facades\DB;
DB::table('users')->where('id', $id)->get();  // ✓ Good

// CHECK: Use Laravel validation
$request->validate(['email' => 'required|email']);  // ✓ Good
```

### Symfony-Specific Checks
```php
// CHECK: Use Symfony security
$this->denyAccessUnlessGranted('ROLE_ADMIN');  // ✓ Good

// CHECK: Use Doctrine properly
$entityManager->persist($entity);
$entityManager->flush();  // ✓ Good
```

### WordPress-Specific Checks
```php
// CHECK: Use WordPress sanitization functions
$clean = sanitize_text_field($_POST['input']);  // ✓ Good
$clean_html = wp_kses_post($_POST['content']);  // ✓ Good
```

## Error Handling

### Adapter Not Available
```
⚠ Warning: php-validation adapter not found
Fallback: Using generic validation with basic PHP syntax check
Suggestion: Ensure adapter is at ~/.claude/skills/php-validation/SKILL.md
```

### Tool Not Installed
```
⚠ Warning: phpcs not found
Using: Basic PHP syntax validation with php -l
Install: composer global require squizlabs/php_codesniffer
```

### Invalid Configuration
```
⚠ Warning: Invalid PSR standard specified in config
Using: PSR12 (default)
Valid options: PSR1, PSR2, PSR12
```

## Performance Considerations

- **Syntax check**: ~50ms per file
- **Linting**: ~200ms per file
- **Security scan**: ~100ms per file
- **Full validation**: ~500ms per file

**Optimization**:
- Cache results for unchanged files
- Parallel validation of multiple files
- Skip vendor/ and cache/ directories

## Version Compatibility

- **PHP Version**: 7.4+ (8.0+ recommended)
- **phpcs**: 3.0+
- **Composer**: 2.0+
- **PSR Standards**: PSR-1, PSR-2, PSR-12

## Extending the Adapter

To add custom rules:

```yaml
# .claude/adapter-config.yml
php:
  custom_rules:
    - name: no_dump_functions
      pattern: "\\b(var_dump|print_r|dd)\\("
      severity: error
      message: "Debug functions not allowed in production"

    - name: require_strict_types
      pattern: "declare\\(strict_types=1\\)"
      invert: true  # Check for absence
      severity: warning
      message: "File should declare strict_types"
```

## Testing the Adapter

### Unit Tests
```bash
# Test adapter detection
test_php_detection() {
    assert_detects_php "composer.json present"
    assert_detects_php "*.php files found"
}

# Test linting
test_linting() {
    assert_lint_error "syntax_error.php"
    assert_lint_pass "valid_code.php"
}

# Test security scanning
test_security() {
    assert_security_violation "sql_injection.php" "SQL Injection"
    assert_security_pass "safe_code.php"
}
```

### Integration Tests
```bash
# Test with real project
cd test-project/
php-validation validate src/
assert_exit_code 0
```

## Maintenance

- **Update frequency**: Monthly for security patterns
- **Version bumps**: Semantic versioning
- **Compatibility**: Test with PHP 7.4, 8.0, 8.1, 8.2, 8.3

## Support

- **Documentation**: This file
- **Examples**: See `~/.claude/skills/php-validation/examples/`
- **Issues**: Report to adapter maintainer

---

**This adapter transforms the generic code-validator into a PHP-aware validation expert. It provides all the language-specific knowledge needed for comprehensive PHP code validation.**
