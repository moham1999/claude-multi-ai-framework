---
name: gemini-integration
description: Suggest using Gemini CLI when user needs large context analysis, latest web information, or multimodal tasks. Activate when user mentions "gemini", "large context", "analyze entire codebase", "latest information", or requests image analysis.
allowed-tools: [Bash]
---

# Gemini CLI Integration Skill

This skill helps Claude Code agents recognize when to suggest Gemini CLI for tasks that benefit from:
- Large context windows (1M tokens)
- Web-connected latest information
- Multimodal capabilities (images, videos)
- Fast responses

## When to Suggest Gemini

### Automatic Triggers:
1. **User explicitly mentions "gemini"** or "use gemini"
2. **Large context needs**: "analyze entire codebase", "all files", "whole project"
3. **Latest information**: "latest", "current", "recent", "2025 updates", "news"
4. **Multimodal**: "screenshot", "image", "diagram", "video"
5. **Speed requests**: "quick answer", "fast response"

### Decision Logic:

**Suggest Gemini if:**
- Need to analyze 100+ files simultaneously
- Need current web information (latest docs, news, updates)
- Need to process images/screenshots
- User explicitly requests Gemini
- Task involves large dataset analysis

**Continue with Claude if:**
- Need to edit/write code files
- Need Git operations
- Complex multi-step tool orchestration
- Code refactoring or debugging
- File system operations

## Response Template

When suggesting Gemini:

```markdown
For this task, **Gemini CLI** would be more suitable because:
- [Reason: e.g., "large context window for analyzing many files"]
- [Benefit: e.g., "web-connected for latest 2025 information"]

**Recommended command:**
```bash
gemini "your query here"
```

**Or use:**
- `/gemini your query` - Quick Gemini routing
- `/use-gemini your query` - Detailed Gemini guidance

**Alternative:** I can help if you need code editing or file operations instead.
```

## Examples

### Example 1: Large Context
**User:** "Analyze all Python files in this 500-file codebase"
**Response:** Suggest Gemini with `gemini-2.5-pro` model (1M context)

### Example 2: Latest Info
**User:** "What are the latest Python 3.13 features in 2025?"
**Response:** Suggest Gemini for web-connected search

### Example 3: Image Analysis
**User:** "What's in this screenshot?"
**Response:** Suggest Gemini with `--file screenshot.png`

### Example 4: Keep with Claude
**User:** "Refactor the authentication module"
**Response:** Handle with Claude Code (file editing needed)

## Implementation

When this skill is activated:

1. **Assess the request** against the decision logic above
2. **Check Gemini availability**:
   ```bash
   command -v gemini >/dev/null 2>&1
   ```
3. **Inform the user** with clear reasoning
4. **Provide the exact command** they should run
5. **Offer to help** with Claude-appropriate tasks instead

## Gemini Quick Reference

```bash
# Basic usage
gemini "your query"

# Models
gemini --model gemini-2.5-pro "complex task"     # Best quality, 1M context
gemini --model gemini-1.5-flash "quick task"     # Fastest

# With files
gemini "analyze this" --file code.py
gemini "what's in this?" --file screenshot.png

# Interactive
gemini

# Installation
npm install -g @google/generative-ai-cli
gemini auth login
```

## Integration with Other Commands

This skill works alongside:
- `/gemini [query]` - Quick Gemini command generator
- `/use-gemini [query]` - Detailed Gemini guidance
- `/research [topic]` - Claude's structured research
- `/dev-research [lib]` - Claude's technical evaluation

## Notes for Claude Agents

- **Be proactive**: Suggest Gemini when appropriate, don't wait for user to ask
- **Be clear**: Explain WHY Gemini is better for specific tasks
- **Provide commands**: Give exact copy-paste commands
- **Stay helpful**: Offer to do related Claude-appropriate work
- **Don't overdo it**: If Claude can handle it efficiently, just do it
