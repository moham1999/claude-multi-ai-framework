---
description: Multi-AI ensemble voting for high-confidence decisions
argument-hint: [decision-question]
---

# Ensemble Decision Making

**Decision:** $ARGUMENTS

Coordinating multiple AI perspectives for high-confidence recommendation through ensemble voting.

## Process

This will gather perspectives from:

**Claude Subagents (3):**
- Technical analysis perspective
- Security analysis perspective
- Performance analysis perspective

**External AIs (via external-ai-coordinator):**
- GPT-4 (if available via MCP)
- Gemini 2.5 Pro (via CLI with web search for latest 2025 info)

Each AI provides:
- Recommendation
- Confidence level (1-10)
- Detailed reasoning
- Key factors considered

## Consensus Analysis

Results will be synthesized to show:
- Unanimous recommendation → Very High confidence
- Strong majority (4/5) → High confidence
- Majority (3/5) → Medium confidence
- Split decision → Human decision needed

---

**Initiating ensemble voting for:** $ARGUMENTS

!mkdir -p .agent-state/communication

Use the `external-ai-coordinator` subagent to orchestrate multi-AI ensemble voting.

The coordinator will:
1. Spawn multiple Claude perspective analyses (via Task tool)
2. Query external AIs (GPT-4, Gemini) for diverse viewpoints
3. Collect all votes with confidence ratings
4. Analyze consensus and identify any dissenting views
5. Synthesize clear recommendation with confidence level

Context for decision: $ARGUMENTS

Then read the ensemble results from `.agent-state/communication/ensemble-results.json` and provide a comprehensive summary including:
- Vote distribution
- Consensus recommendation
- Confidence level
- Key factors all AIs agreed on
- Any dissenting views
- Final actionable recommendation
