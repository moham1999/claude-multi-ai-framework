---
description: Switch to Gemini for large context or web-connected research
argument-hint: [optional: your query]
---

# Switch to Gemini CLI

You've requested to use Gemini for: $ARGUMENTS

## Why Gemini?

Gemini excels at:
- **1M token context window** (analyze entire large codebases)
- **Web-connected** (latest information, current events, recent docs)
- **Multimodal** (can view images, screenshots, PDFs)
- **Speed** (especially with flash models)

## Quick Gemini Commands

```bash
# Simple query
gemini "$ARGUMENTS"

# With specific model
gemini --model gemini-2.5-pro "$ARGUMENTS"    # Best quality, deep reasoning
gemini --model gemini-1.5-flash "$ARGUMENTS"  # Fastest

# With file
gemini "$ARGUMENTS" --file path/to/file.txt

# Interactive mode
gemini
```

## Installation (if needed)

```bash
# Install
npm install -g @google/generative-ai-cli

# Authenticate (choose one)
gemini auth login                              # OAuth (60 req/min free)
export GEMINI_API_KEY="your-key"              # API key
```

Get API key: https://aistudio.google.com/app/apikey

## Comparison: When to Use What

| Task Type | Best Tool | Why |
|-----------|-----------|-----|
| Analyze 100+ files | Gemini | 1M context window |
| Latest news/docs 2025 | Gemini | Web-connected |
| View screenshot | Gemini | Multimodal |
| Edit code files | Claude | File operations |
| Git commit/PR | Claude | Git integration |
| Multi-step workflow | Claude | Tool orchestration |
| Quick question | Gemini Flash | Speed |

## Ready to Use Gemini

!command -v gemini >/dev/null 2>&1 && echo "✓ Gemini is installed. Run: gemini \"$ARGUMENTS\"" || echo "✗ Install first: npm install -g @google/generative-ai-cli"

---

**Your Gemini command:**
```bash
gemini "$ARGUMENTS"
```

Copy and run it in your terminal, or just type `gemini` for interactive mode!
