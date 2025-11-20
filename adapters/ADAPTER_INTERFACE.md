# Language Adapter Interface Specification

**Version**: 1.0
**Date**: 2025-11-02
**Purpose**: Standard contract that all language adapters must implement

---

## Quick Start

**Want to create a new language adapter?** Follow these steps:

1. **Choose your language and capability**: e.g., `python-validation`, `java-testing`
2. **Create the adapter directory**: `mkdir -p skills/{language}-{capability}`
3. **Copy the structure from** `skills/php-validation.md` as a reference
4. **Implement the required sections** (see [Required Capabilities](#required-capabilities))
5. **Test your adapter** with a sample project
6. **Document usage examples** in the adapter file

**5-Minute Tutorial**: See [ADAPTER_EXAMPLES.md](./ADAPTER_EXAMPLES.md) for side-by-side comparison of different language adapters.

---

## Overview

Language adapters provide language-specific knowledge and tooling to generic agents. All adapters must implement this interface to ensure consistency.

**How Adapters Work**:
1. Generic agents (like `code-validator`) invoke the `Skill` tool
2. The skill system loads the appropriate adapter based on project detection
3. The adapter provides language-specific commands, patterns, and knowledge
4. The agent executes validation using the adapter's expertise

## Adapter Structure

```
~/.claude/skills/{language}-{capability}/
├── SKILL.md           # Main skill file
├── config.yml         # Adapter configuration
├── tools.yml          # Tool specifications
└── patterns.yml       # Language-specific patterns
```

## Required Capabilities

Each adapter type must provide specific capabilities:

### 1. Validation Adapters (`{language}-validation`)

**Required Fields**:
```yaml
adapter_type: validation
language: php|python|java|javascript|...
version: 1.0

linter:
  tool: phpcs|pylint|checkstyle|eslint
  config_file: .phpcs.xml|.pylintrc|checkstyle.xml|.eslintrc
  command: phpcs --standard=PSR12 {file}
  
security:
  tools:
    - name: tool_name
      command: security_scan {file}
      
standards:
  - PSR-12|PEP-8|Google Style|Airbnb Style
  
best_practices:
  - practice_name: description
```

**Required Methods** (in SKILL.md):
- Detect project language
- Run linter with proper configuration
- Parse linter output
- Check security vulnerabilities
- Validate coding standards
- Report findings with line numbers

### 2. Testing Adapters (`{language}-testing`)

**Required Fields**:
```yaml
adapter_type: testing
language: php|python|java|javascript

test_framework:
  name: PHPUnit|pytest|JUnit|Jest
  command: phpunit|pytest|mvn test|npm test
  config_file: phpunit.xml|pytest.ini|pom.xml|jest.config.js
  
test_patterns:
  file_naming: *Test.php|test_*.py|*Test.java|*.test.js
  class_naming: {ClassName}Test
  method_naming: test*|test_*
  
mock_framework:
  name: Mockery|unittest.mock|Mockito|jest.mock
  
assertions:
  framework: PHPUnit|pytest|JUnit|Jest
```

**Required Methods**:
- Generate test files
- Create test class structure
- Implement test methods
- Add edge cases
- Mock dependencies
- Run tests
- Parse test results

### 3. Research Adapters (`{language}-research`)

**Required Fields**:
```yaml
adapter_type: research
language: php|python|java|javascript

documentation:
  official: https://...
  package_manager: packagist.org|pypi.org|mvnrepository.com|npmjs.com
  
best_practices:
  - source: URL or reference
    summary: Key takeaways
    
frameworks:
  popular:
    - name: Laravel|Django|Spring|React
      use_cases: [...]
      
design_patterns:
  - pattern_name
  - language_specific_implementation
```

**Required Methods**:
- Research best practices
- Find design patterns
- Analyze framework options
- Evaluate packages/libraries
- Document recommendations

---

## Configuration Hierarchy

Adapters respect this configuration order (highest to lowest priority):

1. **Runtime flags**: `LANG_ADAPTER=python`
2. **Environment variables**: `export PHP_LINTER=phpstan`
3. **Local config**: `.agent-config.local.yml` (git-ignored)
4. **Project config**: `.claude/adapter-config.yml`
5. **Context file**: Tech Stack in `claude.md`
6. **Adapter defaults**: Defined in adapter's `config.yml`
7. **Global defaults**: Framework-level defaults

---

## Detection Strategy

Adapters are selected via hybrid detection:

### 1. Explicit Configuration (Highest Priority)
```yaml
# .claude/adapter-config.yml
language: php
validation_adapter: php-validation
testing_adapter: php-testing
```

### 2. Context File Parsing
```markdown
## Tech Stack
- **Primary Language:** PHP 8.x
```

### 3. Auto-Detection (Fallback)
Check for project files:
- PHP: `composer.json`, `*.php`
- Python: `requirements.txt`, `setup.py`, `*.py`
- Java: `pom.xml`, `build.gradle`, `*.java`
- JavaScript: `package.json`, `*.js`, `*.jsx`

### 4. Fallback
If no language detected, use generic mode with warnings.

---

## Adapter Lifecycle

```
1. Agent invoked
2. Read project context (claude.md, config files)
3. Detect language (hybrid strategy)
4. Load adapter: ~/.claude/skills/{language}-{capability}/SKILL.md
5. Validate adapter implements interface
6. Execute with adapter's knowledge
7. Report results
```

---

## Standard Error Handling

All adapters must handle:

- **Adapter not found**: Fallback to generic mode, warn user
- **Tool not installed**: Provide installation instructions
- **Configuration invalid**: Use defaults, warn user
- **Unknown language**: List supported languages, suggest contribution

---

## Versioning & Compatibility

- Adapters are versioned independently
- Breaking changes require major version bump
- Agents specify minimum adapter version needed
- Backward compatibility maintained for 2 major versions

---

## Testing Requirements

Each adapter must include:

1. **Unit tests**: Test adapter logic
2. **Integration tests**: Test with real projects
3. **Example projects**: Demonstrate adapter usage
4. **Documentation**: Clear setup and usage guide

---

## Contribution Guidelines

To add a new language adapter:

1. Copy template: `cp -r adapter-template/ {language}-{capability}/`
2. Implement all required fields and methods
3. Write tests for your adapter
4. Create example project
5. Update `~/.claude/ai-registry.json`
6. Submit PR with documentation

---

## Real-World Examples from PHP Validation Adapter

### Example: Security Pattern Detection

From `skills/php-validation.md`, here's how the adapter provides SQL injection detection:

```yaml
security:
  tools:
    - name: manual-patterns
      purpose: Pattern matching for common vulnerabilities
      patterns:
        - sql_injection
        - xss
        - command_injection
```

**Concrete Implementation**:
```php
// VULNERABLE patterns the adapter detects:
mysqli_query($conn, "SELECT * FROM users WHERE id = " . $_GET['id']);
$db->query("SELECT * FROM table WHERE name = '$name'");

// SAFE patterns the adapter verifies:
$stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$id]);
```

### Example: Linting Configuration

The PHP adapter specifies how to run linting:

```yaml
linter:
  tool: phpcs
  standard: PSR12
  config_file: .phpcs.xml|phpcs.xml|.phpcs.xml.dist
  command: phpcs --standard=PSR12 --report=json {file}
  fallback: php -l {file}  # Syntax check if phpcs unavailable
```

### Example: Detection Logic

The adapter tells agents how to detect PHP projects:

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
```

---

## How Agents Load and Use Adapters

### Loading Process

When `code-validator` agent needs to validate code:

1. **Agent invoked**: User runs `code-validator validate src/`
2. **Agent reads prompt**: Sees instruction to "detect language and load appropriate adapter"
3. **Detection**: Agent runs detection logic (checks for composer.json, *.php files, etc.)
4. **Skill invocation**: Agent uses `Skill` tool: `Skill("php-validation")`
5. **Adapter loaded**: System loads `skills/php-validation.md` content
6. **Knowledge available**: Agent now has PHP-specific linting commands, security patterns, standards
7. **Execution**: Agent runs phpcs, checks security patterns, validates PSR-12 compliance

### In Practice

```markdown
# What the code-validator agent does:

1. Detect project is PHP (found composer.json)
2. Load adapter: Skill("php-validation")
3. Read adapter knowledge about:
   - Linter: phpcs --standard=PSR12
   - Security patterns: SQL injection, XSS, etc.
   - Standards: PSR-12 rules
   - Best practices: Type hints, DI, documentation
4. Execute validation using adapter knowledge
5. Format results according to adapter output spec
```

---

## Troubleshooting

### Issue: Adapter Not Detected

**Symptoms**: Agent uses generic validation instead of language-specific

**Solutions**:
1. Check adapter file exists: `ls skills/{language}-{capability}.md`
2. Verify frontmatter has correct `adapter_type` and `language` fields
3. Check detection logic matches your project structure
4. Add explicit config in `.claude/adapter-config.yml`

**Example fix**:
```yaml
# .claude/adapter-config.yml
language: php
validation_adapter: php-validation
```

### Issue: Tools Not Found

**Symptoms**: "Warning: phpcs not found"

**Solutions**:
1. Install the tool: `composer global require squizlabs/php_codesniffer`
2. Adapter should gracefully fallback: `php -l {file}` for syntax check
3. Document installation in adapter's "Tool Requirements" section

### Issue: Adapter Errors During Execution

**Symptoms**: Agent fails when using adapter

**Debug steps**:
1. Test tool manually: `phpcs --standard=PSR12 src/MyClass.php`
2. Check tool version compatibility
3. Verify config file paths exist
4. Review adapter command syntax

### Issue: Custom Patterns Not Working

**Symptoms**: Security patterns not detected

**Solutions**:
1. Verify regex patterns are correct
2. Test pattern with grep: `grep -E "pattern" file.php`
3. Check pattern file location and format
4. Ensure agent has access to patterns.yml

---

## FAQ

### Q: How do I create an adapter for a new language?

**A**: Follow the Quick Start guide above. Use `skills/php-validation.md` as a reference template. The key is implementing all required sections: linting, security, standards, best practices, detection, and tool requirements.

### Q: Can I have multiple adapters for the same language?

**A**: Yes! You can have `python-validation`, `python-testing`, and `python-research` as separate adapters. Each serves a different capability.

### Q: How do adapters handle missing tools?

**A**: Adapters should always provide a fallback strategy. For example, if `phpcs` is missing, fall back to `php -l` for basic syntax checking. Document the fallback in the adapter.

### Q: Can I customize an adapter for my project?

**A**: Yes! Create `.claude/adapter-config.yml` in your project to override adapter defaults:
```yaml
php:
  linter:
    standard: PSR2  # Override default PSR12
  security:
    strict_mode: false
```

### Q: How do I test my adapter?

**A**:
1. Create a sample project with your target language
2. Invoke the agent that uses your adapter
3. Verify it detects the language correctly
4. Check that tools run as expected
5. Validate output format matches spec

### Q: What if my language isn't supported?

**A**: Create an adapter! Start with the interface spec, reference `php-validation.md`, and submit a PR. The framework is designed to be extensible.

### Q: How do adapters version and update?

**A**: Adapters use semantic versioning in their frontmatter. Breaking changes require major version bump. Agents can specify minimum required adapter version.

### Q: Can adapters call external APIs?

**A**: Yes, if the agent has `allowed-tools` that permit network access. Document any API dependencies and provide fallback behavior.

### Q: How do I share adapters across projects?

**A**: Place adapters in `~/.claude/skills/` for global availability, or in `.claude/skills/` for project-specific adapters. Global takes precedence unless overridden.

### Q: What's the difference between an adapter and an agent?

**A**:
- **Agent**: Generic workflow orchestrator (e.g., `code-validator`)
- **Adapter**: Language-specific knowledge provider (e.g., `php-validation`)
- **Relationship**: Agents load adapters to gain language expertise

---

## Example Implementations

See reference adapters:
- `skills/php-validation.md` - Full PHP validation adapter (reference implementation)
- [ADAPTER_EXAMPLES.md](./ADAPTER_EXAMPLES.md) - Multi-language comparison guide

---

*This interface ensures all adapters provide consistent functionality while allowing language-specific customization.*
