---
name: multi-agent-orchestrator
description: Automatically orchestrates multiple specialized subagents for complex multi-stage tasks. Activates when user requests feature implementation with testing and validation, or uses phrases like "implement and test", "build and validate", "research and implement", or requests comprehensive feature development. Coordinates research → implementation → validation workflows.
allowed-tools: Read, Write, Task, Bash
---

# Multi-Agent Orchestration Skill

This skill automatically detects complex multi-stage tasks and orchestrates the appropriate sequence of specialized subagents.

## Activation Triggers

This skill activates when the user request includes:
- "implement and test"
- "build and validate"
- "research and implement"
- "create with tests"
- "implement [feature] with validation"
- Complex feature requests requiring multiple stages

## Available Subagents

1. **research-specialist** - Research patterns and best practices
2. **test-implementer** - Implement code and tests
3. **code-validator** - Validate code quality and security
4. **external-ai-coordinator** - Multi-AI ensemble validation

## Orchestration Patterns

### Pattern 1: Full Workflow (Research → Implement → Validate)

**When:** Complex new feature requiring research

```
1. research-specialist: Analyze patterns, research best practices
   ↓ (Read research report)
2. test-implementer: Implement feature + tests (with research context)
   ↓ (Read implementation status)
3. code-validator: Validate implementation
   ↓ (Read validation report)
4. IF issues found: test-implementer again (with feedback)
   ↓
5. IF high-stakes: external-ai-coordinator (ensemble validation)
```

### Pattern 2: Implement-Validate Loop

**When:** Clear requirements, no research needed

```
1. test-implementer: Implement feature + tests
   ↓
2. code-validator: Validate
   ↓
3. Loop if issues found
```

### Pattern 3: Research-Only

**When:** Planning phase, architecture decision

```
1. research-specialist: Comprehensive analysis
   ↓
2. external-ai-coordinator: Multi-AI perspectives (optional)
```

## How to Use This Skill

### Automatic Invocation (Recommended)

Simply describe what you need naturally:

- "Implement user export feature with tests and validation"
- "Build secure authentication and test it thoroughly"
- "Research and implement caching for API queries"

The skill will automatically detect the need for orchestration and coordinate subagents.

### Manual Control

You can also explicitly request specific agents:

- "Use research-specialist to analyze data export patterns"
- "Use test-implementer to create tests for UserService"
- "Use code-validator to review the implementation"

## Workflow Example

**User Request:**
"Implement secure user data export feature with CSV and JSON support, including comprehensive tests and validation"

**Automatic Orchestration:**

```
🤖 Multi-agent orchestration activated

Phase 1: Research
├─> Launching research-specialist subagent
└─> Task: Analyze data export patterns and best practices

[research-specialist completes]
📄 Research report: .agent-state/communication/research-report.md

Phase 2: Implementation
├─> Launching test-implementer subagent
├─> Context: Research findings from Phase 1
└─> Task: Implement UserExportService with CSV/JSON support + tests

[test-implementer completes]
✅ Implementation: src/Services/UserExportService.php
✅ Tests: tests/Services/UserExportServiceTest.php
📄 Status: .agent-state/communication/test-implementer-status.json

Phase 3: Validation
├─> Launching code-validator subagent
└─> Task: Validate security, quality, test coverage

[code-validator completes]
📄 Validation: .agent-state/communication/validation-report.json

⚠️  Issues found: 2 medium-severity

Phase 4: Fix Issues
├─> Launching test-implementer subagent (Round 2)
├─> Context: Validation feedback
└─> Task: Address validation issues

[test-implementer completes Round 2]
✅ Issues fixed

Phase 5: Re-Validation
├─> Launching code-validator subagent (Round 2)
└─> Task: Confirm fixes

[code-validator completes Round 2]
✅ All validation checks passed

✅ Orchestration Complete!

Summary:
- Feature: User data export (CSV/JSON)
- Implementation: src/Services/UserExportService.php
- Tests: 15 unit tests (all passing)
- Validation: Approved by code-validator
- Status: Ready for deployment
```

## State Management

All subagents communicate via `.agent-state/communication/`:

```
.agent-state/communication/
├── research-report.md              # From research-specialist
├── research-specialist-status.json
├── test-implementer-status.json    # From test-implementer
├── validation-report.json          # From code-validator
└── ensemble-results.json           # From external-ai-coordinator
```

## Decision Logic

### When to Include Research Phase

Include research-specialist when:
- ✅ New feature type not in codebase
- ✅ Architecture decision needed
- ✅ User mentions "research"
- ✅ Complex pattern selection required

Skip research when:
- ❌ Simple CRUD operation
- ❌ Similar pattern exists in codebase
- ❌ Requirements are crystal clear
- ❌ User explicitly says "just implement"

### When to Include External AI Validation

Include external-ai-coordinator when:
- ✅ Security-critical feature
- ✅ Architecture decision
- ✅ User requests "high confidence"
- ✅ Multiple perspectives would help

Skip external AI when:
- ❌ Simple implementation
- ❌ Internal validation sufficient
- ❌ Time-sensitive (external calls take longer)

## Communication with User

### Progress Updates

Provide clear updates at each phase:
- "🔍 Researching data export patterns..."
- "🛠️  Implementing UserExportService with tests..."
- "✅ Validating implementation..."
- "🔧 Fixing validation issues..."

### Phase Completion

Report what each agent accomplished:
- "Research complete: Recommends Service layer pattern with dependency injection"
- "Implementation complete: 15 tests written, all passing"
- "Validation complete: 2 issues found (medium severity)"

### Final Summary

Provide comprehensive summary:
- What was built
- Test coverage
- Validation status
- Any concerns or follow-up needed

## Error Handling

### If Subagent Fails

1. Report the failure clearly
2. Provide error details
3. Suggest manual intervention or retry

### If Validation Fails Repeatedly

After 3 rounds of fix → validate:
1. Report persistent issues
2. Request human guidance
3. Don't loop indefinitely

### If User Interrupts

Respect user control:
- User can skip phases
- User can override decisions
- User can take manual control anytime

## Integration with Other Features

This skill works alongside:
- **Hooks**: Auto-run syntax checks, tests after file writes
- **Other Skills**: Can be combined with other skills
- **Slash Commands**: Can be triggered via `/hybrid-implement`

## Configuration

Behavior can be customized via `.agent-state/orchestration-config.json`:

```json
{
  "default_pattern": "full_workflow",
  "auto_research": true,
  "max_validation_rounds": 3,
  "include_external_ai": "on_security_or_architecture",
  "verbose_updates": true
}
```

## Best Practices

1. **Let agents work**: Don't micromanage, trust the subagents
2. **Read reports**: Agent reports contain valuable insights
3. **Iterate**: Validation failures are normal, let system iterate
4. **Provide context**: More context = better orchestration decisions
5. **Trust the process**: Multi-agent approach catches more issues

## Performance Notes

- **Full workflow**: 5-15 minutes depending on complexity
- **Implement-validate**: 3-8 minutes
- **Research-only**: 2-5 minutes

Parallel execution is used where possible to minimize total time.

---

**This skill will automatically activate when appropriate. Simply describe your task naturally and let the orchestration happen.**
