# Placeholder System Documentation

**Version**: 1.0
**Date**: 2025-11-08
**Purpose**: Standard placeholder syntax for language-agnostic agent templates

---

## Introduction

### What Are Placeholders?

Placeholders are standardized tokens wrapped in curly braces (e.g., `{language}`, `{framework}`) used throughout the multi-AI framework to maintain language-agnostic agent templates and skills.

### Why Use Placeholders?

**Benefits**:
1. **Language Agnostic**: Write agent prompts once, support all languages
2. **Consistency**: Standardized tokens across all agents and adapters
3. **Maintainability**: Update templates without hardcoding language-specific values
4. **Scalability**: Add new languages without rewriting agents
5. **Clarity**: Clear indication of dynamic values in documentation

**Example**:
```markdown
Instead of:
  "Run pytest to test your Python code"
  "Run PHPUnit to test your PHP code"
  "Run Jest to test your JavaScript code"

Use:
  "Run {test-framework} to test your {language} code"
```

### How Agents Replace Placeholders

**Detection Phase**:
1. Agent reads project context (`.claude/CLAUDE.md` or `.claude/claude.md`)
2. Parses "Tech Stack" section to extract language/framework
3. Alternatively, detects via file markers (`composer.json` → PHP)

**Replacement Phase**:
1. Agent loads language-specific adapter (e.g., `php-validation`)
2. Adapter provides actual values for placeholders
3. Agent substitutes placeholders with real values in commands/output

**Example Workflow**:
```
1. test-implementer agent detects: PHP project with Laravel
2. Loads php-testing adapter
3. Replaces placeholders:
   - {language} → "PHP"
   - {framework} → "Laravel"
   - {test-framework} → "PHPUnit"
   - {test-command} → "vendor/bin/phpunit"
4. Executes: vendor/bin/phpunit tests/UserServiceTest.php
```

---

## Standard Placeholders Reference

### Core Language Placeholders

| Placeholder | Description | Example Values |
|-------------|-------------|----------------|
| `{language}` | Detected programming language | PHP, Python, Java, TypeScript, Go, Rust, Ruby |
| `{language-version}` | Language version | PHP 8.2, Python 3.11, Java 17, TypeScript 5.0 |
| `{framework}` | Detected framework | Laravel, Django, Spring Boot, Next.js, FastAPI |
| `{framework-version}` | Framework version | Laravel 10.x, Django 4.2, Spring Boot 3.1 |
| `{language-standard}` | Language-specific coding standard | PSR-12, PEP-8, Google Java Style, Airbnb JS |

### Testing Placeholders

| Placeholder | Description | Example Values |
|-------------|-------------|----------------|
| `{test-framework}` | Testing framework | PHPUnit, pytest, JUnit, Jest, Mocha, go test |
| `{test-dir}` | Test directory path | tests/, \_\_tests\_\_/, src/test/java/, test/ |
| `{test-file-pattern}` | Test file naming pattern | *Test.php, test_*.py, *.test.js, *_test.go |
| `{test-command}` | Command to run tests | vendor/bin/phpunit, pytest, npm test, mvn test |
| `{test-class-pattern}` | Test class naming convention | {ClassName}Test, Test{ClassName}, {ClassName}Tests |
| `{test-method-pattern}` | Test method naming | test*, test_*, should* |

### Project Structure Placeholders

| Placeholder | Description | Example Values |
|-------------|-------------|----------------|
| `{source-dir}` | Source code directory | src/, app/, lib/, main/java/, pkg/ |
| `{package-manager}` | Package manager | composer, pip, npm, yarn, maven, gradle, cargo, gem |
| `{dependency-file}` | Dependency manifest file | composer.json, requirements.txt, package.json, pom.xml, Cargo.toml |
| `{config-dir}` | Configuration directory | config/, etc/, conf/, settings/ |
| `{vendor-dir}` | Third-party dependencies directory | vendor/, node_modules/, target/, .venv/ |

### Linting & Validation Placeholders

| Placeholder | Description | Example Values |
|-------------|-------------|----------------|
| `{linter}` | Primary linter tool | phpcs, pylint, eslint, checkstyle, golint, clippy |
| `{linter-config}` | Linter configuration file | .phpcs.xml, .pylintrc, .eslintrc, checkstyle.xml |
| `{linter-command}` | Command to run linter | phpcs --standard=PSR12, pylint, eslint |
| `{formatter}` | Code formatter | php-cs-fixer, black, prettier, gofmt, rustfmt |
| `{static-analyzer}` | Static analysis tool | phpstan, mypy, typescript, sonarqube |

### Adapter Placeholders

| Placeholder | Description | Example Values |
|-------------|-------------|----------------|
| `{language}-validation` | Validation adapter skill name | php-validation, python-validation, java-validation |
| `{language}-testing` | Testing adapter skill name | php-testing, python-testing, javascript-testing |
| `{language}-research` | Research adapter skill name | php-research, python-research, java-research |

### Documentation Placeholders

| Placeholder | Description | Example Values |
|-------------|-------------|----------------|
| `{doc-comment-style}` | Documentation comment format | PHPDoc, Docstring, JSDoc, Javadoc, /// (Rust) |
| `{doc-generator}` | Documentation generator | phpDocumentor, Sphinx, JSDoc, Javadoc, rustdoc |

---

## Language-Specific Mappings

### PHP Mappings

| Placeholder | PHP Value |
|-------------|-----------|
| `{language}` | PHP |
| `{language-standard}` | PSR-12 |
| `{test-framework}` | PHPUnit (or Pest) |
| `{source-dir}` | src/ or app/ |
| `{test-dir}` | tests/ |
| `{test-file-pattern}` | *Test.php |
| `{package-manager}` | composer |
| `{dependency-file}` | composer.json |
| `{linter}` | phpcs |
| `{linter-config}` | .phpcs.xml or phpcs.xml |
| `{linter-command}` | phpcs --standard=PSR12 {file} |
| `{formatter}` | php-cs-fixer |
| `{static-analyzer}` | phpstan |
| `{doc-comment-style}` | PHPDoc |
| `{test-command}` | vendor/bin/phpunit |

### Python Mappings

| Placeholder | Python Value |
|-------------|--------------|
| `{language}` | Python |
| `{language-standard}` | PEP-8 |
| `{test-framework}` | pytest (or unittest) |
| `{source-dir}` | src/ or app/ |
| `{test-dir}` | tests/ or \_\_tests\_\_/ |
| `{test-file-pattern}` | test_*.py or *_test.py |
| `{package-manager}` | pip |
| `{dependency-file}` | requirements.txt or pyproject.toml |
| `{linter}` | pylint or flake8 |
| `{linter-config}` | .pylintrc or setup.cfg |
| `{linter-command}` | pylint {file} |
| `{formatter}` | black |
| `{static-analyzer}` | mypy |
| `{doc-comment-style}` | Docstring (""") |
| `{test-command}` | pytest |

### JavaScript/TypeScript Mappings

| Placeholder | JavaScript/TypeScript Value |
|-------------|----------------------------|
| `{language}` | JavaScript or TypeScript |
| `{language-standard}` | Airbnb Style Guide or StandardJS |
| `{test-framework}` | Jest, Mocha, or Vitest |
| `{source-dir}` | src/ or lib/ |
| `{test-dir}` | \_\_tests\_\_/ or test/ |
| `{test-file-pattern}` | *.test.js or *.spec.js |
| `{package-manager}` | npm or yarn |
| `{dependency-file}` | package.json |
| `{linter}` | eslint |
| `{linter-config}` | .eslintrc.json or .eslintrc.js |
| `{linter-command}` | eslint {file} |
| `{formatter}` | prettier |
| `{static-analyzer}` | typescript (for TS projects) |
| `{doc-comment-style}` | JSDoc |
| `{test-command}` | npm test or yarn test |

### Java Mappings

| Placeholder | Java Value |
|-------------|------------|
| `{language}` | Java |
| `{language-standard}` | Google Java Style Guide |
| `{test-framework}` | JUnit |
| `{source-dir}` | src/main/java/ |
| `{test-dir}` | src/test/java/ |
| `{test-file-pattern}` | *Test.java |
| `{package-manager}` | maven or gradle |
| `{dependency-file}` | pom.xml or build.gradle |
| `{linter}` | checkstyle |
| `{linter-config}` | checkstyle.xml |
| `{linter-command}` | checkstyle -c checkstyle.xml {file} |
| `{formatter}` | google-java-format |
| `{static-analyzer}` | SpotBugs or SonarQube |
| `{doc-comment-style}` | Javadoc |
| `{test-command}` | mvn test or gradle test |

### Go Mappings

| Placeholder | Go Value |
|-------------|----------|
| `{language}` | Go |
| `{language-standard}` | Effective Go |
| `{test-framework}` | go test (built-in) |
| `{source-dir}` | pkg/ or internal/ |
| `{test-dir}` | Same as source (co-located) |
| `{test-file-pattern}` | *_test.go |
| `{package-manager}` | go modules |
| `{dependency-file}` | go.mod |
| `{linter}` | golint or golangci-lint |
| `{linter-config}` | .golangci.yml |
| `{linter-command}` | golangci-lint run |
| `{formatter}` | gofmt or goimports |
| `{static-analyzer}` | go vet |
| `{doc-comment-style}` | // comment above declaration |
| `{test-command}` | go test ./... |

### Rust Mappings

| Placeholder | Rust Value |
|-------------|------------|
| `{language}` | Rust |
| `{language-standard}` | Rust Style Guide |
| `{test-framework}` | cargo test (built-in) |
| `{source-dir}` | src/ |
| `{test-dir}` | tests/ or src/ (inline tests) |
| `{test-file-pattern}` | *.rs (with #[test]) |
| `{package-manager}` | cargo |
| `{dependency-file}` | Cargo.toml |
| `{linter}` | clippy |
| `{linter-config}` | clippy.toml |
| `{linter-command}` | cargo clippy |
| `{formatter}` | rustfmt |
| `{static-analyzer}` | cargo check |
| `{doc-comment-style}` | /// (triple slash) |
| `{test-command}` | cargo test |

---

## Usage Examples

### Example 1: Agent Template with Placeholders

**test-implementer agent template**:
```markdown
### Step 7: Run Tests

Execute tests using language-specific command:

```bash
# Run all tests
{test-command}

# Run specific test file
{test-command} {test-dir}/{TestFileName}.{file-extension}
```

**Check for project-specific test commands:**
```bash
# Check project configuration
test -f .claude/project-config.json && cat .claude/project-config.json
# Use "test.command" value if present
```
```

### Example 2: Placeholder Replacement in Action

**Before (Template)**:
```markdown
Run {linter} to check code quality:
```bash
{linter-command} {source-dir}
```

Follow {language-standard} guidelines.
```

**After (PHP Project)**:
```markdown
Run phpcs to check code quality:
```bash
phpcs --standard=PSR12 src/
```

Follow PSR-12 guidelines.
```

**After (Python Project)**:
```markdown
Run pylint to check code quality:
```bash
pylint src/
```

Follow PEP-8 guidelines.
```

### Example 3: Multi-Placeholder Report Template

**validation-report.json template**:
```json
{
  "language": "{language}",
  "framework": "{framework}",
  "linter_used": "{linter}",
  "standard": "{language-standard}",
  "test_framework": "{test-framework}",
  "files_checked": ["{source-dir}/**/*.{file-extension}"]
}
```

**Replaced (PHP/Laravel project)**:
```json
{
  "language": "PHP",
  "framework": "Laravel",
  "linter_used": "phpcs",
  "standard": "PSR-12",
  "test_framework": "PHPUnit",
  "files_checked": ["src/**/*.php"]
}
```

### Example 4: Adapter Loading with Placeholders

**Agent detection code**:
```markdown
Detected: {language} with {framework}
Action: Use Skill tool to invoke skill "{language}-testing"
Result: Adapter provides {test-framework} patterns, assertions, mocking strategies
```

**Actual execution (JavaScript/React project)**:
```markdown
Detected: JavaScript with React
Action: Use Skill tool to invoke skill "javascript-testing"
Result: Adapter provides Jest patterns, assertions, mocking strategies
```

---

## Creating New Placeholders

### When to Create New Placeholders

**Create a new placeholder when:**
1. Value varies across languages but serves same purpose
2. Value appears in 3+ agent templates
3. Value requires language-specific adaptation
4. Value is documented in language/framework standards

**Don't create placeholders for:**
- One-off values specific to single agent
- User-specific configuration (use project-config.json)
- Values that never change across languages
- Overly specific edge cases

### Naming Conventions

**Format**: `{category-specific-descriptor}`

**Examples**:
- `{test-framework}` (category: test, descriptor: framework)
- `{linter-config}` (category: linter, descriptor: config)
- `{source-dir}` (category: source, descriptor: dir)

**Rules**:
1. Use lowercase
2. Hyphenate multi-word descriptors
3. Be concise but clear
4. Follow existing patterns

**Good**:
- `{build-command}`
- `{coverage-tool}`
- `{migration-dir}`

**Bad**:
- `{BuildCommand}` (not lowercase)
- `{build_command}` (underscores not standard)
- `{cmd-to-build-project}` (too verbose)
- `{bc}` (too cryptic)

### Documentation Requirements

When creating a new placeholder:

1. **Add to this document**:
   - Add row to appropriate table
   - Provide 3+ example values
   - Explain when to use

2. **Map for all supported languages**:
   - Add to each language-specific mapping section
   - Verify value is valid for each language
   - Note if placeholder is N/A for certain languages

3. **Update adapter templates**:
   - Add to relevant adapter config.yml files
   - Document in ADAPTER_INTERFACE.md if generally applicable

4. **Provide usage example**:
   - Show before/after for 2+ languages
   - Demonstrate in realistic agent context

---

## Best Practices

### Using Placeholders in Agent Templates

**Do**:
- ✅ Use placeholders for all language-specific values
- ✅ Document placeholder in comments if non-obvious
- ✅ Provide fallback behavior if placeholder not available
- ✅ Use consistent placeholder names across agents

**Don't**:
- ❌ Hard-code language-specific values
- ❌ Create placeholders that only apply to one language
- ❌ Use placeholders for user-specific configuration
- ❌ Mix placeholder styles (`{language}` vs `$language`)

### Placeholder vs. Multi-Language Examples

**Use placeholders when**:
- Describing commands agents will execute
- Writing report templates
- Creating reusable instructions
- Defining adapter interfaces

**Use multi-language examples when**:
- Teaching developers about language differences
- Showing test structure variations
- Documenting language-specific edge cases
- Comparing framework patterns

**Example**:

**Placeholder approach** (agent template):
```markdown
Run tests with {test-command} and ensure {test-framework} configuration is valid.
```

**Multi-language example** (documentation):
```markdown
Test frameworks vary by language:

**Python**:
```python
def test_should_return_true():
    assert function() == True
```

**JavaScript**:
```javascript
test('should return true', () => {
  expect(function()).toBe(true);
});
```

**PHP**:
```php
public function testShouldReturnTrue(): void
{
    $this->assertTrue($this->function());
}
```
```

### Maintaining Consistency

**Agent authors should**:
1. Reference this document when writing templates
2. Use exact placeholder names (case-sensitive)
3. Test placeholder replacement with 2+ languages
4. Update this doc if adding new placeholders

**Adapter authors should**:
1. Provide actual values for all applicable placeholders
2. Document language-specific exceptions
3. Validate placeholder values match language standards
4. Test adapter with generic agent templates

---

## Common Mistakes to Avoid

### Mistake 1: Inconsistent Placeholder Names

**Wrong**:
```markdown
Agent A: Run {test_framework}
Agent B: Run {test-framework}
Agent C: Run {testing-framework}
```

**Correct**:
```markdown
All agents: Run {test-framework}
```

### Mistake 2: Overly Specific Placeholders

**Wrong**:
```markdown
{laravel-artisan-test-command}  // Too specific to Laravel
```

**Correct**:
```markdown
{test-command}  // Generic, adapters provide specific value
```

### Mistake 3: Missing Fallback

**Wrong**:
```markdown
Run {custom-linter} on all files
# If custom-linter not defined, command fails
```

**Correct**:
```markdown
Run {linter} on all files
# Generic placeholder always has value from adapter
```

### Mistake 4: Using Placeholders for User Config

**Wrong**:
```markdown
{user-preferred-editor}  // User-specific, not language-specific
```

**Correct**:
```markdown
Store in .claude/project-config.json:
{
  "editor": "vscode"  // User configuration, not placeholder
}
```

---

## Integration with Adapters

### How Adapters Provide Values

**config.yml in adapter**:
```yaml
adapter_type: testing
language: python

placeholders:
  language: "Python"
  language-standard: "PEP-8"
  test-framework: "pytest"
  test-dir: "tests/"
  test-file-pattern: "test_*.py"
  test-command: "pytest"
  source-dir: "src/"
  linter: "pylint"
  linter-command: "pylint {file}"
```

### Adapter Loading Process

```
1. Agent starts task
2. Detects project language: Python
3. Loads skill: python-testing
4. Reads adapter config.yml
5. Loads placeholder mappings
6. Replaces {placeholders} in agent template
7. Executes with actual values
```

### Custom Adapter Placeholders

Adapters can define custom placeholders for framework-specific needs:

```yaml
# laravel-integration adapter
custom_placeholders:
  framework-cli: "artisan"
  migration-command: "php artisan migrate"
  seeder-command: "php artisan db:seed"
```

---

## Validation

### Placeholder Validation Rules

**Valid placeholder**:
- ✅ Enclosed in curly braces: `{name}`
- ✅ Lowercase with hyphens: `{test-framework}`
- ✅ Documented in this file
- ✅ Mapped for all supported languages (or marked N/A)

**Invalid placeholder**:
- ❌ Missing braces: `test-framework`
- ❌ Uppercase or mixed case: `{Test-Framework}`
- ❌ Underscores: `{test_framework}`
- ❌ Undocumented custom placeholders

### Testing Placeholders

**When adding new placeholder**:
1. Write agent template with placeholder
2. Test with 3+ languages
3. Verify correct value replacement
4. Check edge cases (missing adapter, unknown language)

**Example test**:
```bash
# Test {test-command} placeholder
# PHP: Should execute "vendor/bin/phpunit"
# Python: Should execute "pytest"
# JavaScript: Should execute "npm test"
```

---

## Future Enhancements

### Potential New Placeholders

**Under consideration**:
- `{orm-framework}` - Database ORM (Eloquent, SQLAlchemy, Hibernate)
- `{db-migration-command}` - Database migration command
- `{container-command}` - Docker/containerization command
- `{ci-config-file}` - CI/CD configuration file
- `{api-doc-generator}` - API documentation tool

**Request new placeholders**:
1. Open issue with use case
2. Demonstrate need across 3+ languages
3. Propose naming convention
4. Provide mapping examples

---

## Summary

**Placeholders enable**:
- Language-agnostic agent templates
- Consistent multi-language support
- Easy addition of new languages
- Clear separation of generic logic and language-specific details

**Key principles**:
1. Use placeholders for language-varying values
2. Follow naming conventions strictly
3. Document all placeholders in this file
4. Map placeholders for all languages
5. Test with multiple languages

**For more information**:
- Adapter interface: `adapters/ADAPTER_INTERFACE.md`
- Agent templates: `agents/*.md`
- Language adapters: `~/.claude/skills/*-{validation|testing|research}.md`

---

*Last updated: 2025-11-08*
*Maintained by: Claude Multi-AI Framework Team*
