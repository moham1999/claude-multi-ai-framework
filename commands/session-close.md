---
description: Close work session with git commit and context update
argument-hint: [optional custom commit message]
---

# Session Close Command

Properly close your work session by spawning the session-closer agent to automate:
- Progress summarization
- CLAUDE.md context updates
- Git commit with meaningful message
- Session report generation
- Next session preparation

## Usage

### Basic (Auto-generate commit message)
```
/session-close
```

The agent will analyze your changes and create an appropriate commit message automatically.

### With Custom Commit Message
```
/session-close "Implemented session management with NetworkChuck patterns"
```

Use this when you want to specify the commit message manually.

---

## What Happens

The **session-closer agent** will:

### 1. Analyze Session Activity
- Reads `.agent-state/` files to see what agents ran
- Checks `git status` to see what changed
- Reviews `git diff` to understand modifications
- Extracts key accomplishments

### 2. Update CLAUDE.md
- **Current Session** section: Updates progress, active focus, last modified
- **Key Files** section: Adds new important files
- **Decision Log** section: Records major decisions made
- **Next Steps** section: Marks completed items, adds new ones

### 3. Git Operations
- Stages all changes (`git add .`)
- Generates meaningful commit message based on actual changes
- Commits with proper format and attribution
- Shows commit hash and status

### 4. Create Session Report
Generates `.agent-state/sessions/session-YYYY-MM-DD-HHMM.md` with:
- Session duration and timeline
- Agents used and their outputs
- Files modified with line counts
- Key accomplishments
- Security/test results (if applicable)
- Git commit information
- Next session recommendations

### 5. Present Summary
Shows you:
- What was accomplished
- What was committed
- Where the session report is
- What to focus on next

---

## Example Output

```markdown
# 🎯 Session Closed Successfully

## Summary
- Enhanced CLAUDE.md with NetworkChuck best practices
- Created session-closer agent with full automation
- Added /session-close command for easy workflow
- Generated comprehensive session reports
- Fixed all security vulnerabilities identified by Gemini

## Changes Committed
- Files: 5 modified, 2 created
- Commit: a1b2c3d "feat: Add session management and context file improvements"
- Lines: +450 / -25

## Context Updated
✅ CLAUDE.md updated with Current Session, Decision Log, Next Steps
✅ Decision: "Session Management Implementation" added to log
✅ Next Steps: 3 items completed, 2 new items added

## Session Report
📄 Saved to: .agent-state/sessions/session-2025-11-02-1430.md

## Ready for Next Session
**Recommended focus:** Create adapter pattern for code-validator
**Blockers to resolve:** Task tool errors preventing subagent spawning

---
Session duration: 45 minutes
All work properly documented and version controlled.
```

---

## When to Use

### ✅ Good Times to Close Session:

- **End of work day** - Document progress before signing off
- **Before switching contexts** - Clean commit before new task
- **After major milestone** - Capture completion of feature/phase
- **Before long break** - Ensure work is saved and documented
- **When requested** - User explicitly asks to finalize session

### ⚠️ Consider Waiting If:

- **In middle of debugging** - Might want to keep exploring
- **Tests are failing** - Fix issues before closing
- **Changes are incomplete** - Finish logical unit of work
- **No significant progress** - Not much to commit yet

---

## Integration with Workflow

### Typical Session Flow:

```
1. Start session (automatic via SessionStart hook)
   → Framework initializes .agent-state/

2. Work on tasks
   → Use agents, create code, run tests

3. Close session
   → /session-close
   → Agent automates documentation and git

4. Next session
   → CLAUDE.md loaded automatically
   → Know exactly where you left off
```

### Multi-Day Project Flow:

```
Day 1: Research phase
  → /hybrid-implement "feature X"
  → research-specialist gathers info
  → /session-close "feat: Research and architecture for feature X"

Day 2: Implementation
  → Continue from Next Steps in CLAUDE.md
  → test-implementer creates tests
  → /session-close "feat: Implement feature X with comprehensive tests"

Day 3: Validation
  → code-validator reviews
  → Fix issues found
  → /session-close "fix: Security improvements from validation"
```

---

## Comparison with Manual Approach

| Task | Manual | With /session-close |
|------|--------|-------------------|
| Summarize work | Write notes manually | ✅ Auto-analyzed |
| Update CLAUDE.md | Edit file manually | ✅ Auto-updated |
| Write commit message | Think of message | ✅ Auto-generated |
| Stage & commit | `git add` & `git commit` | ✅ Automated |
| Create audit trail | Create file manually | ✅ Auto-generated |
| Prepare next session | Remember where you were | ✅ Next Steps ready |
| **Time taken** | 10-15 minutes | **30 seconds** |

---

## Advanced Options

### Skip Git Commit
If you want to update context without committing:
```
"Close session but don't commit yet, I want to review changes"
```
The agent will skip git operations but still update CLAUDE.md.

### Quick Close
For minimal sessions with few changes:
```
/session-close "chore: Minor documentation updates"
```

### Detailed Close
For complex sessions with many changes:
```
"Close session with detailed report including all agent outputs"
```
The agent will create an extended session report.

---

## Troubleshooting

**Q: What if I haven't made any changes?**
A: The agent will skip git commit but still update CLAUDE.md with time tracking.

**Q: What if git is not initialized?**
A: The agent will warn you and skip git operations, but still update context.

**Q: Can I edit the commit message after?**
A: Yes, use `git commit --amend` to modify the message.

**Q: What if the session was interrupted?**
A: Run `/session-close` whenever ready - it will analyze what happened based on files.

---

## Best Practices

1. **Close regularly** - End of each work block
2. **Review before closing** - Make sure work is complete
3. **Use meaningful custom messages** - When auto-generation isn't specific enough
4. **Check session reports** - Good for audit and learning
5. **Update Next Steps manually if needed** - Agent does its best but you know best

---

## Files Created/Modified

When you run `/session-close`, these files are affected:

- `.claude/CLAUDE.md` - Context updated
- `.agent-state/sessions/session-*.md` - New session report
- `.git/` - New commit created
- `.agent-state/session-manifest.json` - Session closed flag

---

*This command implements NetworkChuck's session management pattern with full automation via Claude Code native agents.*
