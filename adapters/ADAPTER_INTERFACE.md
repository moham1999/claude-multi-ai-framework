# Language Adapter Interface Specification

**Version**: 1.0
**Date**: 2025-11-02
**Purpose**: Standard contract that all language adapters must implement

---

## Overview

Language adapters provide language-specific knowledge and tooling to generic agents. All adapters must implement this interface to ensure consistency.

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

## Example Implementations

See reference adapters:
- `~/.claude/skills/php-validation/` - Full PHP validation adapter
- `~/.claude/skills/python-testing/` - Python testing adapter
- `~/.claude/skills/java-research/` - Java research adapter

---

*This interface ensures all adapters provide consistent functionality while allowing language-specific customization.*
