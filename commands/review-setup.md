---
description: Get Gemini to critically review the AI agent setup (devil's advocate)
---

# Gemini Setup Review - Devil's Advocate Mode

Get Gemini to act as a critical technical advisor and find problems with our setup.

## What This Does

Exports your entire AI agent configuration and asks Gemini to:
- 🔍 Find security vulnerabilities
- ⚠️  Identify architectural problems
- 🐛 Spot edge cases and failure modes
- 💡 Suggest improvements
- 🚩 Flag red flags and anti-patterns

**Gemini acts as devil's advocate** - it's job is to be critical, not supportive.

## Quick Start

### Standard Critical Review
```bash
~/.claude/review-with-gemini.sh setup
```

### Extra Harsh Mode (Brutal Honesty)
```bash
~/.claude/review-with-gemini.sh setup --harsh
```

### Fast Review
```bash
~/.claude/review-with-gemini.sh setup --quick
```

## What Gets Reviewed

Gemini analyzes:
- ✅ All slash commands
- ✅ Global skills configuration
- ✅ Hooks and automation
- ✅ Settings and memory files
- ✅ Script implementations
- ✅ Directory structure
- ✅ Security posture
- ✅ Error handling
- ✅ Performance patterns

## Output Sections

### 🔴 CRITICAL ISSUES
Problems that could break things or expose security risks.
**Fix these immediately.**

### 🟡 SIGNIFICANT CONCERNS
Notable issues that should be addressed soon.
**Plan to fix within a week.**

### 🟢 MINOR IMPROVEMENTS
Nice-to-have enhancements.
**Fix when you have time.**

### ⚠️  EDGE CASES & FAILURE MODES
What happens when things go wrong?

### 🎯 MISSING FEATURES
What should exist but doesn't?

### 📊 OVERALL ASSESSMENT
Scoring on:
- Complexity (is it over-engineered?)
- Maintainability (can you maintain this?)
- User Experience (is it easy to use?)
- Security (is it safe?)
- Robustness (does it handle errors?)

### 💡 TOP 3 RECOMMENDATIONS
Prioritized action items.

## Example Output

```markdown
# Devil's Advocate Review

## 🔴 CRITICAL ISSUES
1. **API Key Exposure**: GEMINI_API_KEY in shell config
   could leak in error logs

2. **No Rate Limiting**: Parallel research could hit API
   limits without warning

## 🟡 SIGNIFICANT CONCERNS
1. **Error Handling**: Scripts don't handle network failures
2. **No Backup**: Lost research outputs if directory deleted
3. **Complex Dependencies**: Too many nested scripts

## 📊 OVERALL ASSESSMENT
- Complexity: 7/10 (Could be simpler)
- Security: 6/10 (API key handling needs work)
- Robustness: 7/10 (Missing error recovery)

## 💡 TOP 3 RECOMMENDATIONS
1. Add rate limiting and quota checking
2. Implement backup/restore for outputs
3. Simplify command structure
```

## When to Use This

✅ **Use devil's advocate review when:**
- Before deploying to production
- After making major changes
- Quarterly for maintenance
- When something feels "off"
- Before sharing with team
- To find blind spots

❌ **Don't use if:**
- You just want validation (this will be critical)
- You're not ready for honest feedback
- You need encouragement

## Review Process

**Step 1: Export context**
- Gathers all config files
- Documents structure
- Exports settings

**Step 2: Send to Gemini**
- Uses gemini-2.5-pro (best reasoning)
- Applies critical analysis lens
- Acts as devil's advocate

**Step 3: Analyze findings**
- Structured review format
- Prioritized by severity
- Actionable recommendations

**Step 4: Output**
- Saved to `~/.claude/gemini-reviews/`
- Full review + context preserved
- Quick summary shown

## Advanced Usage

### Review with Extra Context

If you have notes or decisions to include:

```bash
~/.claude/review-with-gemini.sh setup --context my-notes.md
```

### Extra Harsh Mode

When you need brutal honesty:

```bash
~/.claude/review-with-gemini.sh setup --harsh
# Gemini will assume worst-case scenarios
# Challenge every design decision
# Be extra skeptical
```

### Save to Specific File

```bash
~/.claude/review-with-gemini.sh setup -o ~/reviews/setup-review.md
```

## After the Review

**Step 1: Read the full review**
```bash
cat ~/.claude/gemini-reviews/setup_review_*.md
```

**Step 2: Prioritize fixes**
- Start with 🔴 CRITICAL ISSUES
- Then 🟡 SIGNIFICANT CONCERNS
- Finally 🟢 MINOR IMPROVEMENTS

**Step 3: Create action plan**
```bash
# In Claude Code
"Based on the Gemini review at ~/.claude/gemini-reviews/latest,
help me fix the critical issues one by one"
```

**Step 4: Re-review after fixes**
```bash
~/.claude/review-with-gemini.sh setup
# Compare with previous review
```

## Integration with Workflow

**Monthly maintenance:**
```bash
# Get critical review
~/.claude/review-with-gemini.sh setup --harsh

# Fix issues with Claude
# (in Claude Code session)
"Fix the top 3 critical issues from the Gemini review"

# Verify fixes
~/.claude/review-with-gemini.sh setup
```

## Understanding Gemini's Perspective

Gemini is intentionally critical because:
- ✅ Finds problems you missed
- ✅ Challenges assumptions
- ✅ Identifies edge cases
- ✅ Prevents future issues
- ✅ Improves overall quality

**Don't take it personally** - this is about making the system better.

## Comparison: Claude vs Gemini Review

| Aspect | Claude (Implementation) | Gemini (Review) |
|--------|------------------------|-----------------|
| Role | Builder | Critic |
| Perspective | What works | What breaks |
| Tone | Supportive | Critical |
| Focus | Features | Problems |
| Bias | Confirmation | Skeptical |
| Best for | Building | Validating |

**Use both**: Claude builds, Gemini critiques, Claude fixes.

## Example Workflow

```bash
# 1. Build with Claude
# (in Claude Code session - already done)
"Set up the AI agent system"

# 2. Get Gemini to review
~/.claude/review-with-gemini.sh setup --harsh

# 3. Read review
cat ~/.claude/gemini-reviews/latest_review.md

# 4. Fix issues with Claude
# (in Claude Code session)
"Fix the security issues Gemini identified in the review"

# 5. Verify with Gemini again
~/.claude/review-with-gemini.sh setup
```

## Check Prerequisites

!command -v gemini >/dev/null 2>&1 && echo "✓ Gemini CLI ready" || echo "✗ Install: npm install -g @google/generative-ai-cli"

---

## Ready to Get Critical Feedback?

**Run the review now:**
```bash
~/.claude/review-with-gemini.sh setup
```

**Or extra harsh:**
```bash
~/.claude/review-with-gemini.sh setup --harsh
```

Gemini will analyze everything and find the problems you might have missed!

---

## Output Location

Reviews saved to:
```
~/.claude/gemini-reviews/
├── setup_review_TIMESTAMP.md     # Full review
└── setup_context_TIMESTAMP.md    # Exported context
```

View latest:
```bash
ls -t ~/.claude/gemini-reviews/setup_review_*.md | head -1 | xargs cat
```
