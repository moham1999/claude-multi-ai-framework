# Multi-Agent Framework Refactoring Plan

**Date**: 2025-11-02
**Issue**: Framework too language-specific, not plug-and-play
**Goal**: Generic, reusable framework for GitHub release

---

## Current Problems

### Agents (Language-Specific Issues)

1. **research-specialist.md**
   - Description: Was language/framework-specific
   - Content: Had hardcoded language/framework references
   - Should be: Generic research agent

2. **test-implementer.md**
   - Description: Was language/framework-specific
   - Content: Had testing framework and standards hardcoded
   - Should be: Generic test implementation agent

3. **code-validator.md**
   - Description: Was language/framework-specific
   - Content: Had coding standards and validation tools hardcoded
   - Should be: Generic validation agent

4. **context-sync.md** ✅
   - Already generic (AI-agnostic)

5. **session-closer.md** ✅
   - Already generic (AI-agnostic)

6. **external-ai-coordinator.md** ✅
   - Already generic

### Skills (Need Language Adapters)

Current skills are generic:
- guided-learning ✅
- multi-agent-orchestrator ✅
- gemini-integration ✅
- ensemble-decision ✅

**Missing**: Language-specific adapter skills

### Commands (Need Review)

Need to check for language-specific references in:
- dev-research.md
- hybrid-implement.md
- test-validate-loop.md
- All other commands

---

## Gemini Research Recommendations

From Gemini 2.5 Pro independent research:

### Core Principle: Generic Agents + Adapters

```
Core Agent (generic)
├── PHPAdapter (language-specific)
├── PythonAdapter (language-specific)
├── JavaAdapter (language-specific)
└── JavaScriptAdapter (language-specific)
```

### Configuration Hierarchy

1. **Global defaults** (framework level)
2. **Language-specific base configs** (framework level)
3. **Project-specific configs** (project level)
4. **Local overrides** (developer level)

### How It Works

1. Agent reads project context file (claude.md)
2. Detects language from "Tech Stack" section
3. Loads appropriate adapter skill
4. Executes with language-specific knowledge

---

## Proposed New Architecture

```
~/.claude/
├── agents/ (GENERIC - no language specifics)
│   ├── code-validator.md (generic core)
│   ├── test-implementer.md (generic core)
│   ├── research-specialist.md (generic core)
│   ├── context-sync.md ✅
│   ├── session-closer.md ✅
│   └── external-ai-coordinator.md ✅
│
├── skills/ (LANGUAGE ADAPTERS)
│   ├── php-validation/
│   │   └── SKILL.md (PSR-12, security, PHPUnit validation)
│   ├── php-testing/
│   │   └── SKILL.md (PHPUnit test implementation)
│   ├── php-research/
│   │   └── SKILL.md (PHP best practices, framework knowledge)
│   ├── python-validation/
│   │   └── SKILL.md (PEP-8, pylint, security)
│   ├── python-testing/
│   │   └── SKILL.md (pytest test implementation)
│   ├── java-validation/
│   │   └── SKILL.md (Checkstyle, SpotBugs, security)
│   ├── java-testing/
│   │   └── SKILL.md (JUnit test implementation)
│   ├── javascript-validation/
│   │   └── SKILL.md (ESLint, security)
│   ├── javascript-testing/
│   │   └── SKILL.md (Jest test implementation)
│   └── ... (existing generic skills remain)
│
├── commands/ (check for language specifics)
│   └── ... (update if needed)
│
└── config/
    └── language-adapters.json (adapter registry)
```

---

## How Skill Overloading Works

User asked: "Can we have php-test-impl, java-test-impl skills, and agent picks the right one?"

**Answer**: YES! Here's how:

### Option 1: Auto-Detection (Recommended)

```markdown
# Generic test-implementer agent workflow:

1. Read project context file (.claude/claude.md)
2. Parse "Tech Stack" section:
   - **Primary Language:** PHP 8.x
3. Look for skill: `{language}-testing`
   - Found: php-testing skill
4. Load skill and execute with language-specific knowledge
```

### Option 2: Explicit in Agent Prompt

Supervisor can specify which skill to use:
```
"Use test-implementer agent with python-testing skill"
```

### Option 3: Multi-Skill Loading

For polyglot projects:
```yaml
Tech Stack:
  - Backend: PHP 8.x
  - Frontend: JavaScript/React
  
Agent loads:
  - php-testing skill (for backend)
  - javascript-testing skill (for frontend)
```

---

## Implementation Steps

### Phase 1: Audit & Document (Now)

1. ✅ Identify language-specific agents
2. ✅ Document Gemini recommendations
3. ⏳ Audit all commands for language specifics
4. ⏳ Create comprehensive refactoring plan

### Phase 2: Create Language Adapter Skills

For each language (PHP, Python, Java, JavaScript):

1. Create `{language}-validation` skill
   - Linter configurations
   - Security patterns
   - Code standards

2. Create `{language}-testing` skill
   - Testing framework specifics
   - Mock patterns
   - Edge case templates

3. Create `{language}-research` skill (if needed)
   - Language best practices
   - Framework knowledge

### Phase 3: Refactor Generic Agents

Update each agent to:

1. Remove language-specific references
2. Add skill detection logic
3. Document skill system
4. Update examples to be language-agnostic

**Example Generic test-implementer**:
```markdown
### Step 1: Detect Project Language

Read context file, parse Tech Stack:
- If "PHP" → load php-testing skill
- If "Python" → load python-testing skill
- If "Java" → load java-testing skill
- If "JavaScript" → load javascript-testing skill

### Step 2: Execute with Language Skill

Use loaded skill's knowledge for:
- Test framework selection
- Assertion patterns
- Mock strategies
- Edge cases
```

### Phase 4: Create Adapter Registry

**File**: `~/.claude/config/language-adapters.json`

```json
{
  "languages": {
    "php": {
      "validation_skill": "php-validation",
      "testing_skill": "php-testing",
      "research_skill": "php-research",
      "linter": "phpcs",
      "test_framework": "phpunit"
    },
    "python": {
      "validation_skill": "python-validation",
      "testing_skill": "python-testing",
      "linter": "pylint",
      "test_framework": "pytest"
    }
  }
}
```

### Phase 5: GitHub Preparation

1. Create new repository structure:
   ```
   claude-multi-ai-framework/
   ├── agents/
   ├── skills/
   ├── commands/
   ├── config/
   ├── init-project.sh
   ├── README.md
   └── LICENSE
   ```

2. Set up git locally
3. Create comprehensive README
4. Add LICENSE (MIT or Apache 2.0)
5. Push to GitHub

---

## Testing Plan

1. Test with PHP project (current setup)
2. Test with Python project (create sample)
3. Test with Java project (create sample)
4. Test with JavaScript project (create sample)
5. Test with polyglot project (multiple languages)

---

## Benefits

### Before (Current):
- ❌ Language/framework-specific agents
- ❌ Can't use in different language projects
- ❌ Need to duplicate agents per language
- ❌ Not shareable on GitHub (too specific)

### After (Refactored):
- ✅ Generic agents work with any language
- ✅ Language skills provide specialization
- ✅ One framework, all languages
- ✅ GitHub-ready, plug-and-play
- ✅ Easy to add new languages (just add skill)
- ✅ Follows industry best practices (Gemini validated)

---

## Next Steps

1. Deploy agent to audit commands for language specifics
2. Create first language adapter skills (PHP, Python, Java, JavaScript)
3. Refactor generic agents (code-validator, test-implementer, research-specialist)
4. Create adapter registry
5. Set up GitHub repository structure
6. Test with multiple language projects
7. Write comprehensive README
8. Push to GitHub

---

**Estimated Effort**: 4-6 hours
**Impact**: High - Framework becomes truly universal and shareable
