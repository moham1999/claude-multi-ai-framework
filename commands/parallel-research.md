---
description: Deploy multiple Gemini agents for parallel research with reconciliation
argument-hint: [topic]
---

# Parallel Research: $ARGUMENTS

Deploying multiple Gemini agents to research: **$ARGUMENTS**

## What This Does

This command orchestrates **parallel Gemini research agents**, each analyzing the topic from a different perspective:

1. **Technical/Implementation** - How it works, architecture, tech details
2. **Business/Strategic** - Value, ROI, market positioning
3. **Security/Risk** - Vulnerabilities, compliance, risk mitigation
4. **Performance/Scalability** - Speed, efficiency, scale considerations
5. **Practical/Best Practices** - Real-world usage, common patterns

All findings are then **automatically reconciled** into:
- Executive summary (quick overview)
- Comprehensive report (synthesized findings)
- Individual agent reports (detailed perspectives)

## Recommended Command

### Basic (3 perspectives - balanced)
```bash
~/.claude/parallel-research.sh "$ARGUMENTS"
```

### Comprehensive (5 perspectives - thorough)
```bash
~/.claude/parallel-research.sh -p 5 "$ARGUMENTS"
```

### Fast (2 perspectives - quick)
```bash
~/.claude/parallel-research.sh -p 2 --fast "$ARGUMENTS"
```

### Technical Focus
```bash
~/.claude/parallel-research.sh -t technical -p 4 "$ARGUMENTS"
```

### Business Focus
```bash
~/.claude/parallel-research.sh -t business -p 4 "$ARGUMENTS"
```

## Options Explained

**Number of Perspectives** (`-p N`):
- `2` - Quick, binary perspectives (fast)
- `3` - Balanced, covers main angles (default)
- `4` - Comprehensive, good depth
- `5` - Very thorough, multiple viewpoints
- `6` - Exhaustive, maximum coverage

**Research Type** (`-t TYPE`):
- `technical` - Code, architecture, implementation
- `business` - Strategy, ROI, market analysis
- `general` - Broad, balanced coverage (default)

**Model** (`-m MODEL` or `--fast`):
- `gemini-2.5-pro` - Best quality, 1M context (default)
- `gemini-1.5-flash` - Fast, lighter (use `--fast`)

## When to Use Parallel Research

✅ **Perfect for:**
- Complex topics needing multiple viewpoints
- Strategic decisions requiring thorough analysis
- Contradictory information in the field
- When you need confidence through consensus
- Time-sensitive comprehensive research

❌ **Not needed for:**
- Simple factual questions
- Quick lookups
- Single-perspective research
- When you already have clear direction

## Output Structure

After completion, you'll get:

```
~/.claude/parallel-research-outputs/TIMESTAMP_TOPIC/
├── INDEX.md                 # Start here - navigation
├── EXECUTIVE_SUMMARY.md     # Quick overview (1 min)
├── RECONCILED_REPORT.md     # Full synthesis (10 min)
├── agent_1.txt             # Perspective 1 details
├── agent_2.txt             # Perspective 2 details
├── agent_3.txt             # Perspective 3 details
└── combined_raw.txt        # All raw outputs
```

## Example Workflow

**Step 1: Launch parallel research**
```bash
~/.claude/parallel-research.sh -p 4 "$ARGUMENTS"
```

**Step 2: Read executive summary** (shows automatically)

**Step 3: Review reconciled report**
```bash
cat ~/.claude/parallel-research-outputs/latest/RECONCILED_REPORT.md
```

**Step 4: Deep dive specific perspectives** (if needed)
```bash
cat ~/.claude/parallel-research-outputs/latest/agent_2.txt
```

## Comparison: Parallel vs Single Research

| Feature | Single Agent | Parallel Research |
|---------|-------------|-------------------|
| Speed | Fast (1-2 min) | Moderate (2-5 min) |
| Depth | Single view | Multi-perspective |
| Confidence | Lower | Higher (consensus) |
| Conflicts | May miss | Identifies & resolves |
| Best for | Quick answers | Complex decisions |

## Advanced Usage

**Custom perspectives with technical type:**
```bash
~/.claude/parallel-research.sh -t technical -p 5 "$ARGUMENTS"
# Gets: implementation, performance, security, DX, integration
```

**Business analysis:**
```bash
~/.claude/parallel-research.sh -t business -p 5 "$ARGUMENTS"
# Gets: ROI, market, risk, cost, stakeholder impact
```

**Maximum thoroughness:**
```bash
~/.claude/parallel-research.sh -p 6 --type general "$ARGUMENTS"
# Gets 6 different angles + full synthesis
```

## Check Prerequisites

!command -v gemini >/dev/null 2>&1 && echo "✓ Gemini CLI ready" || echo "✗ Install: npm install -g @google/generative-ai-cli"

---

## Ready to Launch?

**Recommended command for your topic:**
```bash
~/.claude/parallel-research.sh -p 3 "$ARGUMENTS"
```

This will:
1. ⚡ Deploy 3 Gemini agents in parallel
2. 🔄 Each researches from different perspective
3. 🤝 Automatically reconcile findings
4. 📊 Generate executive summary
5. 📄 Create comprehensive report

**Estimated time:** 2-4 minutes

Copy the command above and run it in your terminal!

---

## Alternative: Use via CLI Helper

If you've installed the global alias:
```bash
ai-agent parallel-research "$ARGUMENTS"
```

---

**Need help?** Run: `~/.claude/parallel-research.sh --help`
