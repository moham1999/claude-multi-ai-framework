# Language Adapters

**Purpose**: Provide language-specific knowledge and tooling to generic agents, enabling them to work expertly with any programming language.

---

## What Are Adapters?

Adapters are specialized knowledge modules that transform generic agents into language experts. Instead of building separate agents for each language, we have:

- **Generic Agents**: Universal workflows (e.g., `code-validator`, `test-implementer`)
- **Language Adapters**: Language-specific expertise (e.g., `php-validation`, `python-testing`)
- **Result**: One agent + many adapters = comprehensive language support

### The Architecture

```
┌─────────────────────────────────────────────────────────────┐
│ Generic Agent (code-validator)                              │
│ "I validate code, but I need language-specific knowledge"  │
└─────────────────────────────────────────────────────────────┘
                           │
                           │ Detects: PHP project (composer.json found)
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│ Language Adapter (php-validation)                           │
│ "Here's how to validate PHP:"                               │
│ • Linter: phpcs --standard=PSR12                            │
│ • Security: Check for SQL injection, XSS, etc.              │
│ • Standards: PSR-12 compliance                              │
│ • Best Practices: Type hints, DI, documentation             │
└─────────────────────────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│ Validation Results                                           │
│ • Syntax: ✓ Passed                                          │
│ • Linting: ⚠ 3 warnings                                     │
│ • Security: ✓ No vulnerabilities                            │
│ • Standards: ✓ PSR-12 compliant                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Available Adapters

### Implemented

| Adapter | Language | Capability | Status | Location |
|---------|----------|------------|--------|----------|
| **php-validation** | PHP | Validation | ✅ Complete | `skills/php-validation.md` |

### Planned

| Adapter | Language | Capability | Status | Priority |
|---------|----------|------------|--------|----------|
| **python-validation** | Python | Validation | 📋 Planned | High |
| **java-validation** | Java | Validation | 📋 Planned | Medium |
| **typescript-validation** | TypeScript | Validation | 📋 Planned | High |
| **python-testing** | Python | Testing | 📋 Planned | High |
| **java-testing** | Java | Testing | 📋 Planned | Medium |
| **typescript-testing** | TypeScript | Testing | 📋 Planned | Medium |
| **go-validation** | Go | Validation | 📋 Planned | Medium |
| **rust-validation** | Rust | Validation | 📋 Planned | Low |
| **ruby-validation** | Ruby | Validation | 📋 Planned | Low |

### Community Requested

Want to see an adapter for your language? Submit an issue or PR!

---

## Quick Start

### Using an Adapter

Adapters are automatically loaded by agents. You don't invoke them directly:

```bash
# Agent detects language and loads appropriate adapter
code-validator validate src/MyClass.php
# → Detects PHP → Loads php-validation → Validates with PSR-12
```

### Creating an Adapter

**3 Simple Steps**:

1. **Copy the template**:
   ```bash
   cp skills/php-validation.md skills/python-validation.md
   ```

2. **Customize for your language**:
   - Update frontmatter (name, language, version)
   - Change linter configuration
   - Update security patterns
   - Modify detection logic
   - Adjust standards and best practices

3. **Test it**:
   ```bash
   # Create test project with your language
   # Run validation through generic agent
   # Verify adapter is detected and used
   ```

**Detailed Guide**: See [ADAPTER_EXAMPLES.md](./ADAPTER_EXAMPLES.md) for side-by-side multi-language comparison.

---

## Adapter Types

### 1. Validation Adapters (`{language}-validation`)

**Purpose**: Code quality, linting, security, standards compliance

**Provides**:
- Linting commands and configuration
- Security vulnerability patterns
- Coding standards rules
- Best practices checks
- Output formatting

**Examples**:
- `php-validation`: PSR-12, phpcs, security patterns
- `python-validation`: PEP-8, black, pylint, Bandit
- `java-validation`: Google Style, Checkstyle, SpotBugs

### 2. Testing Adapters (`{language}-testing`)

**Purpose**: Test generation, execution, coverage analysis

**Provides**:
- Test framework commands
- Test file templates
- Mocking strategies
- Assertion patterns
- Coverage tools

**Examples**:
- `php-testing`: PHPUnit, test structure, mocking
- `python-testing`: pytest, unittest, fixtures
- `java-testing`: JUnit, Mockito, assertions

### 3. Research Adapters (`{language}-research`)

**Purpose**: Best practices, design patterns, library evaluation

**Provides**:
- Official documentation links
- Popular frameworks and libraries
- Design patterns for the language
- Community best practices
- Package evaluation criteria

**Examples**:
- `php-research`: Laravel, Symfony, design patterns
- `python-research`: Django, Flask, Pythonic patterns
- `java-research`: Spring, Jakarta EE, enterprise patterns

---

## How to Use This Directory

### For Users

1. **Check available adapters**: See [Available Adapters](#available-adapters) above
2. **Understand how they work**: Read [What Are Adapters?](#what-are-adapters)
3. **Use through agents**: Agents automatically detect and load adapters
4. **Customize if needed**: Create `.claude/adapter-config.yml` in your project

### For Contributors

1. **Read the interface spec**: [ADAPTER_INTERFACE.md](./ADAPTER_INTERFACE.md)
2. **Study examples**: [ADAPTER_EXAMPLES.md](./ADAPTER_EXAMPLES.md)
3. **Reference implementation**: `skills/php-validation.md`
4. **Create new adapter**: Follow Quick Start guide above
5. **Test thoroughly**: Use test projects, verify detection, check fallbacks
6. **Submit PR**: Include tests and documentation

### For Agent Developers

1. **Learn adapter interface**: [ADAPTER_INTERFACE.md](./ADAPTER_INTERFACE.md)
2. **Implement detection**: Use hybrid detection strategy
3. **Load adapters**: Use `Skill` tool to load adapter knowledge
4. **Apply knowledge**: Execute commands, check patterns, validate output
5. **Handle gracefully**: Fallback when adapter not available

---

## Common Tasks

### Task: Validate PHP Code

```bash
# Automatic detection and validation
code-validator validate src/

# Agent detects PHP → Loads php-validation → Runs validation
```

**What happens**:
1. Agent detects `composer.json`
2. Loads `skills/php-validation.md`
3. Runs `phpcs --standard=PSR12`
4. Checks security patterns
5. Reports results

### Task: Create Python Validation Adapter

```bash
# 1. Copy reference adapter
cp skills/php-validation.md skills/python-validation.md

# 2. Update for Python
# - Change linter to: black, pylint
# - Update security patterns: SQL injection (Python syntax)
# - Change standards to: PEP-8
# - Update detection: requirements.txt, *.py files

# 3. Test with Python project
code-validator validate python-project/
```

### Task: Override Adapter Settings

```yaml
# .claude/adapter-config.yml in your project
php:
  linter:
    standard: PSR2  # Use PSR-2 instead of PSR-12
  security:
    strict_mode: false
  best_practices:
    min_php_version: "7.4"
```

### Task: Debug Adapter Detection

```bash
# Check which adapter would be detected
ls -la composer.json package.json requirements.txt pom.xml

# Verify adapter exists
ls -la skills/php-validation.md

# Check adapter frontmatter
head -20 skills/php-validation.md
```

---

## Adapter Naming Convention

### Format

```
{language}-{capability}
```

### Examples

- `php-validation` ✅
- `python-testing` ✅
- `java-research` ✅
- `typescript-validation` ✅

### Language Names

Use lowercase, full language names:
- ✅ `python` (not `py`)
- ✅ `javascript` or `typescript` (not `js` or `ts`)
- ✅ `php` (already lowercase)
- ✅ `java` (not `Java`)

### Capability Names

Use singular form:
- ✅ `validation` (not `validator`)
- ✅ `testing` (not `test`)
- ✅ `research` (not `researcher`)

---

## Integration with Agents

### Code Validator Agent

```markdown
# agents/code-validator.md

## Language Detection and Adapter Loading

1. Detect project language (check for package files)
2. Load appropriate adapter: Skill("{language}-validation")
3. Use adapter knowledge for:
   - Linting commands
   - Security patterns
   - Standards rules
   - Best practices
4. Execute validation using adapter guidance
5. Format output according to adapter spec
```

### Test Implementer Agent

```markdown
# agents/test-implementer.md

## Language Detection and Adapter Loading

1. Detect project language
2. Load adapter: Skill("{language}-testing")
3. Use adapter knowledge for:
   - Test framework setup
   - Test file templates
   - Mocking strategies
   - Assertion patterns
4. Generate and run tests using adapter guidance
```

### Research Specialist Agent

```markdown
# agents/research-specialist.md

## Language Detection and Adapter Loading

1. Detect language from query or context
2. Load adapter: Skill("{language}-research")
3. Use adapter knowledge for:
   - Official docs links
   - Popular frameworks
   - Design patterns
   - Best practices
4. Research and recommend using adapter guidance
```

---

## Documentation Structure

```
adapters/
├── README.md                    # This file - Overview and quick reference
├── ADAPTER_INTERFACE.md         # Complete interface specification
├── ADAPTER_EXAMPLES.md          # Multi-language comparison guide
└── [Future: templates/]         # Adapter templates for new languages
```

### Document Purpose

| File | Purpose | Audience |
|------|---------|----------|
| **README.md** | Quick overview, available adapters, common tasks | All users |
| **ADAPTER_INTERFACE.md** | Complete specification, requirements, standards | Adapter developers |
| **ADAPTER_EXAMPLES.md** | Side-by-side comparisons, patterns, best practices | Adapter developers |

---

## FAQ

### Q: Do I need to install adapters separately?

**A**: No! Adapters are just markdown files in the `skills/` directory. They're loaded automatically by agents when needed.

### Q: Can I create a project-specific adapter?

**A**: Yes! Place it in `.claude/skills/{language}-{capability}.md` in your project. It will override global adapters.

### Q: What if my language isn't supported?

**A**: Create an adapter! Use [ADAPTER_EXAMPLES.md](./ADAPTER_EXAMPLES.md) as a guide. Copy the structure from `php-validation.md` and customize for your language.

### Q: How do I know which adapter is being used?

**A**: The validation output includes the adapter name:
```json
{
  "adapter": "php-validation",
  "version": "1.0",
  "language": "php",
  ...
}
```

### Q: Can one project use multiple adapters?

**A**: Yes! If you have a polyglot project, agents will detect and use different adapters for different files:
- `src/*.php` → `php-validation`
- `scripts/*.py` → `python-validation`
- `frontend/*.ts` → `typescript-validation`

### Q: How do adapters handle missing tools?

**A**: Every adapter provides graceful fallback:
- Primary: Advanced tool (phpcs, black, etc.)
- Fallback: Basic tool (php -l, python -m py_compile)
- Message: Installation instructions if tool missing

### Q: Are adapters versioned?

**A**: Yes! Each adapter has a version in its frontmatter. Agents can specify minimum required version. Breaking changes require major version bump.

### Q: Can adapters work with frameworks?

**A**: Yes! Adapters can detect frameworks and provide framework-specific guidance. For example, `php-validation` detects Laravel, Symfony, WordPress and provides appropriate validation rules for each.

---

## Contributing

### Adding a New Adapter

1. **Check if requested**: Search issues for language requests
2. **Read documentation**: Interface spec + examples
3. **Create adapter file**: `skills/{language}-{capability}.md`
4. **Implement fully**: All required sections
5. **Test thoroughly**: Multiple test projects
6. **Document usage**: Include examples
7. **Submit PR**: With test results and documentation

### Improving Existing Adapters

1. **Identify improvement**: New security pattern, better detection, etc.
2. **Test changes**: Verify with real projects
3. **Update documentation**: If interface changes
4. **Submit PR**: With rationale and test results

### Reporting Issues

- **Adapter not detected**: Include project structure, files present
- **Tool not working**: Include tool version, command output
- **False positives**: Include code sample, expected vs actual
- **Missing patterns**: Include vulnerability example, suggested fix

---

## Resources

### Internal Documentation

- [ADAPTER_INTERFACE.md](./ADAPTER_INTERFACE.md) - Complete specification
- [ADAPTER_EXAMPLES.md](./ADAPTER_EXAMPLES.md) - Multi-language guide
- [skills/php-validation.md](../skills/php-validation.md) - Reference implementation

### External Resources

- **PHP**: [PSR-12](https://www.php-fig.org/psr/psr-12/), [PHP CodeSniffer](https://github.com/squizlabs/PHP_CodeSniffer)
- **Python**: [PEP-8](https://peps.python.org/pep-0008/), [Black](https://github.com/psf/black), [Pylint](https://www.pylint.org/)
- **Java**: [Google Java Style](https://google.github.io/styleguide/javaguide.html), [Checkstyle](https://checkstyle.org/)
- **TypeScript**: [ESLint](https://eslint.org/), [Prettier](https://prettier.io/)

---

## Version History

- **v1.0** (2025-11-08): Initial adapter system with PHP validation reference
  - ADAPTER_INTERFACE.md created with full specification
  - ADAPTER_EXAMPLES.md created with multi-language comparison
  - php-validation.md implemented as reference
  - Documentation structure established

---

## Support

### Getting Help

1. **Read the docs**: Start with this README, then interface spec
2. **Check examples**: ADAPTER_EXAMPLES.md shows patterns
3. **Review reference**: php-validation.md is complete implementation
4. **Ask questions**: Open an issue with "Question:" prefix

### Useful Commands

```bash
# List available adapters
ls skills/*-validation.md skills/*-testing.md skills/*-research.md

# Check adapter frontmatter
head -20 skills/php-validation.md

# Test adapter detection
cd test-project && code-validator validate .

# Verify adapter structure
grep -A 5 "^## " skills/php-validation.md
```

---

**The adapter system enables one agent to expertly work with any language. Generic workflow + language-specific knowledge = comprehensive coverage.**
