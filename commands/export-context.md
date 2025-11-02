---
description: Export current conversation context to share with Gemini
argument-hint: [topic/focus]
---

# Export Context for Gemini Review

Export relevant parts of this conversation to get Gemini's devil's advocate perspective.

## What This Does

Creates a structured context file from:
- ✅ Key decisions made in this conversation
- ✅ Code created or modified
- ✅ Configuration changes
- ✅ Current file states
- ✅ Your specified focus area

Then Gemini can review it critically and find problems.

## Quick Export

### Auto-detect Important Context
```bash
# I'll analyze this conversation and export key parts
echo "Creating context export..."

# Create export file
EXPORT_FILE="$HOME/.claude/context-exports/conversation_$(date +%Y%m%d_%H%M%S).md"
mkdir -p "$(dirname "$EXPORT_FILE")"

cat > "$EXPORT_FILE" << 'EXPORT_EOF'
# Conversation Context Export

**Date:** $(date)
**Topic:** $ARGUMENTS

## Summary of Key Points

<!-- I'll help you fill this in -->
- Decision points discussed
- Code/config created
- Problems solved
- Open questions

## Files Modified/Created

<!-- List important files here -->

## Configuration Changes

<!-- Any settings or config changes -->

## Decisions Made

<!-- Key decisions and rationale -->

## Areas for Review

<!-- What should Gemini focus on? -->

EXPORT_EOF

echo "Context template created at: $EXPORT_FILE"
echo ""
echo "Now I'll help you populate it with relevant content from our conversation."
```

## Manual Context Export

If you want specific control:

### Step 1: Create Export File
```bash
mkdir -p ~/.claude/context-exports
EXPORT_FILE=~/.claude/context-exports/my-context.md

cat > "$EXPORT_FILE" << 'EOF'
# Context for Gemini Review

## Topic
[What are we reviewing?]

## Key Decisions
1. [Decision 1 and why]
2. [Decision 2 and why]

## Implementation Details
[Code, config, or setup details]

## Concerns/Questions
[What you're unsure about]

## Review Focus
[What should Gemini criticize?]
EOF
```

### Step 2: Add Relevant Files
```bash
# Add a config file
echo "## Config File" >> "$EXPORT_FILE"
echo '```json' >> "$EXPORT_FILE"
cat ~/.claude/settings.json >> "$EXPORT_FILE"
echo '```' >> "$EXPORT_FILE"

# Add code files
echo "## Code Implementation" >> "$EXPORT_FILE"
echo '```bash' >> "$EXPORT_FILE"
cat ~/.claude/parallel-research.sh | head -100 >> "$EXPORT_FILE"
echo '```' >> "$EXPORT_FILE"
```

### Step 3: Send to Gemini for Review
```bash
~/.claude/review-with-gemini.sh decision "your decision topic" --context "$EXPORT_FILE"
```

## What to Include

### ✅ Always Include:
- **Key decisions** and reasoning
- **Trade-offs** considered
- **Alternatives** rejected and why
- **Implementation** details
- **Concerns** or uncertainties
- **Success criteria**

### ❌ Don't Include:
- Sensitive data (API keys, credentials)
- Large amounts of irrelevant code
- Generic boilerplate
- Personal information

## Example Context Export

```markdown
# Context for Gemini Review: Parallel Research System

## Topic
Decision to implement parallel Gemini research with 2-6 agents

## Key Decisions

### 1. Use Parallel Execution
**Decision:** Run multiple Gemini agents simultaneously
**Why:** Faster than sequential, gets multiple perspectives
**Trade-off:** Higher API cost, more complex orchestration

### 2. Reconciliation Approach
**Decision:** Automatic synthesis using another Gemini call
**Why:** Better than manual, consistent format
**Trade-off:** Extra API call, could miss nuance

### 3. Number of Perspectives (2-6)
**Decision:** Allow 2-6 configurable agents
**Why:** Flexibility for quick vs thorough research
**Trade-off:** More complexity in UI

## Implementation Details

- Bash script orchestrating parallel background jobs
- Wait for all to complete before reconciliation
- Use gemini-2.5-pro for reconciliation (needs reasoning)
- Output to structured directory with multiple formats

## Concerns/Questions

1. **Rate Limiting:** What if we hit API limits?
2. **Error Handling:** What if one agent fails?
3. **Cost:** Is this too expensive for regular use?
4. **Quality:** Does reconciliation actually work well?

## Review Focus

Please challenge:
- Is parallel execution worth the complexity?
- Could this be simpler?
- What breaks in edge cases?
- Security implications?
- Better alternatives?
```

## Common Use Cases

### 1. Review a Technical Decision

```bash
# Export decision context
cat > ~/.claude/context-exports/jwt-decision.md << 'EOF'
# JWT Authentication Decision

## Decision
Use JWT with RS256 for API authentication

## Reasoning
- Stateless (scales better)
- Industry standard
- Good library support

## Alternatives Rejected
- Sessions: Doesn't scale horizontally
- Basic Auth: Too simple, no expiration
- OAuth only: Overkill for internal APIs

## Implementation Plan
- Use RS256 (public/private keys)
- 15-minute access tokens
- 7-day refresh tokens
- Redis for token blacklist

## Concerns
- Token storage on client (XSS risk?)
- Can't revoke immediately
- Key rotation strategy unclear
EOF

# Get Gemini's critical review
~/.claude/review-with-gemini.sh decision "JWT auth" \
  --context ~/.claude/context-exports/jwt-decision.md
```

### 2. Review Implementation Code

```bash
# Export code with context
cat > ~/.claude/context-exports/auth-impl.md << 'EOF'
# Auth Implementation Review

## What This Does
JWT authentication middleware for Express API

## Key Decisions
- RS256 algorithm
- Token in Authorization header
- Automatic refresh logic

## Code
```javascript
// [paste relevant code here]
```

## Questions
- Is error handling sufficient?
- Security holes?
- Performance issues?
EOF

~/.claude/review-with-gemini.sh code \
  --context ~/.claude/context-exports/auth-impl.md
```

### 3. Review Architecture Decision

```bash
# Export architecture context
cat > ~/.claude/context-exports/microservices.md << 'EOF'
# Microservices Architecture Decision

## Current State
Monolithic Laravel application

## Proposed Change
Split into microservices:
- Auth service
- Donor service
- Reporting service
- Payment service

## Reasoning
- Better scalability
- Independent deployment
- Technology flexibility

## Concerns
- Complexity increase
- Network latency
- Data consistency challenges
- DevOps overhead

## Timeline
6-month migration
EOF

~/.claude/review-with-gemini.sh decision "microservices migration" \
  --context ~/.claude/context-exports/microservices.md --harsh
```

## Workflow Integration

### Standard Workflow:

**Step 1: Work with Claude**
```
# Build something or make decisions
# (in current session)
```

**Step 2: Export Context**
```
/export-context "what we just built"
# I'll help create structured export
```

**Step 3: Gemini Review**
```bash
~/.claude/review-with-gemini.sh decision "topic" \
  --context ~/.claude/context-exports/latest.md
```

**Step 4: Address Feedback**
```
# Back in Claude Code
"Fix the issues Gemini identified in the review"
```

## Helper: Quick Export Current Setup

```bash
# Export entire current setup for review
~/.claude/review-with-gemini.sh setup
# This automatically exports and reviews everything
```

## Tips for Good Context

### 1. Be Specific
❌ "Review my auth system"
✅ "Review JWT implementation with RS256 and refresh tokens"

### 2. Include Reasoning
Not just *what* you did, but *why*

### 3. Show Alternatives
What did you *not* choose and why?

### 4. State Concerns
What are you uncertain about?

### 5. Define Success
What would "good" look like?

## Integration with Parallel Research

After parallel research, export for review:

```bash
# 1. Do parallel research
ai-agent parallel -p 5 "Kubernetes security"

# 2. Export the findings
cat ~/.claude/parallel-research-outputs/latest/RECONCILED_REPORT.md \
  > ~/.claude/context-exports/k8s-security-findings.md

# 3. Get Gemini to review the research itself
~/.claude/review-with-gemini.sh decision \
  "Kubernetes security approach based on parallel research" \
  --context ~/.claude/context-exports/k8s-security-findings.md
```

## Output Locations

**Context exports:**
```
~/.claude/context-exports/
├── conversation_TIMESTAMP.md
├── my-context.md
└── [your custom exports]
```

**Reviews:**
```
~/.claude/gemini-reviews/
├── decision_review_TIMESTAMP.md
└── decision_context_TIMESTAMP.md
```

---

## Ready to Export?

**I'll help you create a structured context export for Gemini review.**

Tell me:
1. What topic/decision should Gemini review?
2. What files or context should be included?
3. What are your main concerns?

Then I'll create the export and you can send it to Gemini for critical analysis!

---

## Quick Commands

```bash
# Export and review current setup
~/.claude/review-with-gemini.sh setup

# Review a decision with context
~/.claude/review-with-gemini.sh decision "your decision" \
  --context your-context.md

# Get harsh review
~/.claude/review-with-gemini.sh setup --harsh
```
