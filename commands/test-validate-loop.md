---
description: Automated test implementation with validation feedback loop
argument-hint: [class-or-feature-to-test]
---

# Test-Validate Loop

**Testing:** $ARGUMENTS

Automated loop: Implement tests → Validate → Fix issues → Re-validate until approved.

## Loop Process

**Round 1:**
1. test-implementer creates comprehensive unit tests
2. code-validator reviews tests for quality, coverage, edge cases
3. If issues found → Round 2

**Round 2+ (if needed):**
1. test-implementer fixes issues using validator feedback
2. code-validator re-validates
3. Repeat until approved (max 5 rounds)

## Success Criteria

Loop completes when code-validator approves:
- ✅ All tests pass
- ✅ Edge cases covered (null, empty, invalid inputs)
- ✅ External dependencies mocked
- ✅ Follows language-appropriate testing framework standards
- ✅ Good assertions with clear messages

---

**Starting test-validate loop for:** $ARGUMENTS

!mkdir -p .agent-state/communication .agent-state/iterations

**Round 1: Implementation**

Use `test-implementer` subagent to write comprehensive unit tests for: $ARGUMENTS

Include:
- All public methods
- Edge cases (null, empty, invalid inputs)
- Error conditions
- Mocked external dependencies
- Clear test names and assertions

**Round 1: Validation**

Use `code-validator` subagent to review the tests.

Check validation report in `.agent-state/communication/validation-report.json`

**If issues found:**

Extract issues from validation report and pass to test-implementer for Round 2.

**Repeat until approved.**

Maximum 5 rounds. If not approved after 5 rounds, report persistent issues to user for manual review.

---

Executing automated test-validate loop...
