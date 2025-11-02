---
description: Intelligently route tasks to Gemini or Claude
argument-hint: [task description]
---

# AI Router: $ARGUMENTS

## Task Analysis

Analyzing task: **$ARGUMENTS**

Let me determine the optimal AI agent for this task.

### Decision Criteria:

**Use Gemini (via gemini CLI) for:**
- Tasks requiring massive context (>150K tokens)
- Web browsing and real-time data
- Multi-modal tasks (images, video, audio)
- Quick prototyping with Flash models
- Free tier usage (60 req/min, 1000 req/day)

**Use Claude (this session) for:**
- Complex code refactoring
- Deep codebase analysis and editing
- Multi-step workflows with tool use
- Git operations and version control
- File system operations
- Complex reasoning and planning

### Task Classification:

!echo "Task: $ARGUMENTS" | python3 -c "
import sys
task = sys.stdin.read().lower()

# Classification logic
is_code_heavy = any(word in task for word in ['refactor', 'debug', 'fix bug', 'implement', 'edit code', 'function'])
is_research = any(word in task for word in ['research', 'find', 'search', 'learn about', 'what is'])
is_multimodal = any(word in task for word in ['image', 'video', 'audio', 'screenshot', 'diagram'])
needs_large_context = any(word in task for word in ['entire codebase', 'all files', 'whole project'])
is_web_task = any(word in task for word in ['latest', 'recent', 'news', 'current', 'today'])

print('--- TASK CLASSIFICATION ---')
print(f'Code-Heavy: {is_code_heavy}')
print(f'Research: {is_research}')
print(f'Multimodal: {is_multimodal}')
print(f'Large Context: {needs_large_context}')
print(f'Web/Real-time: {is_web_task}')
print()

# Recommendation
if is_multimodal or (is_web_task and not is_code_heavy) or needs_large_context:
    print('✨ RECOMMENDATION: Use Gemini CLI')
    print('Reason: Best suited for large context, web data, or multimodal tasks')
    print()
    print('Run this command:')
    print(f'  gemini \"$ARGUMENTS\"')
elif is_code_heavy or 'git' in task or 'commit' in task:
    print('✨ RECOMMENDATION: Continue with Claude')
    print('Reason: Best suited for code manipulation and file operations')
else:
    print('✨ RECOMMENDATION: Either works, Claude is already active')
    print('Reason: General task, use current session for efficiency')
"

---

## How to Use the Recommended AI:

### If Gemini is Recommended:

1. **Install Gemini CLI** (if not already):
   ```bash
   npm install -g @google/generative-ai-cli
   ```

2. **Run your task**:
   ```bash
   gemini "$ARGUMENTS"
   ```

### If Claude is Recommended:

Continue with this session. I'm ready to help!

---

Would you like me to proceed with the task using the recommended AI?
