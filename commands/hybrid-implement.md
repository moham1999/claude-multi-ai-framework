---
description: Full workflow - Research → Implement → Validate using multi-agent orchestration
argument-hint: [feature-description]
---

# Hybrid Implementation Workflow

**Feature:** $ARGUMENTS

Initiating complete multi-agent workflow for feature implementation with research, testing, and validation.

## Workflow Overview

This command orchestrates:
1. **Research Phase** - research-specialist analyzes patterns and best practices
2. **Implementation Phase** - test-implementer creates feature + comprehensive tests
3. **Validation Phase** - code-validator reviews security, quality, standards
4. **Iteration** - Fix any issues found (automated loop)
5. **Optional:** External AI ensemble validation for high-stakes features

## Starting Workflow...

!mkdir -p .agent-state/communication .agent-state/outputs .agent-state/iterations

**Phase 1: Research & Planning**

Use the `research-specialist` subagent to:
- Analyze existing codebase patterns for similar functionality
- Research best practices for: $ARGUMENTS
- Evaluate technical approaches and provide recommendations
- Document security considerations and performance implications

Then read the research report from `.agent-state/communication/research-report.md`

**Phase 2: Implementation**

Based on research findings, use the `test-implementer` subagent to:
- Implement the feature following recommended approach
- Create comprehensive unit tests (edge cases, mocks, validation)
- Follow applicable coding standards for the project language
- Document implementation in status JSON

**Phase 3: Validation**

Use the `code-validator` subagent to:
- Review code for security vulnerabilities
- Check standards compliance for the project language
- Verify test coverage and quality
- Run tests and validate results

**Phase 4: Iteration (if needed)**

If validation finds issues:
- Pass validation feedback to test-implementer
- Fix issues
- Re-validate
- Loop until approved

**Phase 5: Final Report**

Synthesize all results:
- What was implemented
- Test coverage
- Validation status
- Any concerns or follow-up needed

---

**Executing hybrid workflow for:** $ARGUMENTS

The multi-agent orchestrator will coordinate all phases automatically.
