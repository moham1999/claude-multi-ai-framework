---
description: Route task to Gemini CLI for large context or latest info
argument-hint: [query or task]
---

# Gemini CLI Router

User wants to use **Gemini** for: $ARGUMENTS

## About Gemini CLI

Gemini CLI is Google's AI agent optimized for:
- **Large context windows** (1M tokens with gemini-2.5-pro)
- **Latest information** (web-connected for current data)
- **Multimodal tasks** (images, screenshots, diagrams)
- **Fast responses** (gemini-1.5-flash for speed)

## Pre-flight Check

Before routing to Gemini, verify:

1. **Is Gemini installed?**
!command -v gemini >/dev/null 2>&1 && echo "✓ Gemini CLI is installed" || echo "✗ Gemini not installed. Run: npm install -g @google/generative-ai-cli"

2. **Is it authenticated?**
![ -n "$GEMINI_API_KEY" ] && echo "✓ API key set" || echo "⚠ May need auth. Run: gemini auth login"

## Recommended Command

Based on the user's request, here's the suggested Gemini command:

```bash
gemini "$ARGUMENTS"
```

### For Advanced Usage:

**Use Pro model (1M context, deeper reasoning):**
```bash
gemini --model gemini-2.5-pro "$ARGUMENTS"
```

**Use Flash model (faster, lighter tasks):**
```bash
gemini --model gemini-1.5-flash "$ARGUMENTS"
```

**With file input:**
```bash
gemini "$ARGUMENTS" --file your-file.txt
```

**Interactive mode:**
```bash
gemini
# Then type your query interactively
```

## When to Recommend Gemini vs Continue with Claude

**Recommend Gemini if:**
- ✅ Need to analyze very large files (>100K tokens)
- ✅ Need latest/current information (news, updates, recent docs)
- ✅ Need to process images or screenshots
- ✅ Quick brainstorming or fast responses needed
- ✅ User explicitly requested Gemini

**Continue with Claude (me) if:**
- ✅ Need to edit/write files
- ✅ Need Git operations
- ✅ Complex multi-step workflows
- ✅ Code refactoring or debugging
- ✅ Task requires tool use (Read, Write, Edit, Bash, etc.)

## Output to User

---

**Gemini CLI Command Ready:**

```bash
gemini "$ARGUMENTS"
```

**Alternative models:**
- `gemini --model gemini-2.5-pro "$ARGUMENTS"` (best quality, 1M context)
- `gemini --model gemini-1.5-flash "$ARGUMENTS"` (fastest)

**If Gemini is not installed:**
```bash
npm install -g @google/generative-ai-cli
gemini auth login
```

Would you like me to help with anything else that Claude Code can handle directly?
