---
name: ensemble-decision
description: Automatically coordinates multiple AI perspectives for high-confidence decision making through ensemble voting. Activates when user asks comparison questions like "which is better", requests architecture decisions, technology choices, or mentions needing high confidence or multiple perspectives. Orchestrates Claude subagents plus external AIs (GPT-4, Gemini) for consensus building.
allowed-tools: Task, Bash, Read, Write
---

# Ensemble Decision Making Skill

This skill automatically detects when a decision would benefit from multiple AI perspectives and coordinates ensemble voting for high-confidence recommendations.

## Activation Triggers

This skill activates when user request includes:
- "which is better X or Y"
- "should I use X or Y"
- "what's the best approach for"
- "architecture decision"
- "need high confidence"
- "multiple perspectives"
- "compare X and Y"
- Technology/library comparison questions

## How Ensemble Voting Works

### Step 1: Identify Decision

Extract the decision question from user request:
- "PostgreSQL vs MySQL" → "Which database for application data?"
- "Redis vs Memcached" → "Which caching solution?"
- "Should we use repository pattern?" → "Best data access pattern?"

### Step 2: Spawn Multiple Perspectives

Launch specialized analyses:

**Claude Perspectives** (via Task tool):
- Technical perspective subagent
- Security perspective subagent
- Performance perspective subagent

**External AIs** (via external-ai-coordinator):
- GPT-4 perspective (different AI training)
- Gemini perspective (web search for latest info)

### Step 3: Collect Votes

Each AI provides:
```json
{
  "ai": "AI-name",
  "recommendation": "X or Y",
  "confidence": 8,  // 1-10 scale
  "reasoning": "Detailed explanation",
  "key_factors": ["factor1", "factor2"],
  "caveats": ["caveat1"]
}
```

### Step 4: Analyze Consensus

**Consensus Levels:**
- **Unanimous (5/5)**: Very High confidence
- **Strong Majority (4/5)**: High confidence
- **Majority (3/5)**: Medium confidence
- **Split (2.5/5)**: Low confidence, need human decision

### Step 5: Synthesize Recommendation

Provide clear guidance:
- What's recommended and why
- Confidence level based on consensus
- Key factors all AIs agreed on
- Dissenting views (if any)
- Final recommendation

## Voting Patterns

### Pattern 1: Binary Choice (X vs Y)

**Example:** "PostgreSQL vs MySQL?"

```
Votes:
├─> Claude-Tech: PostgreSQL (conf: 8)
├─> Claude-Sec: PostgreSQL (conf: 9)
├─> Claude-Perf: PostgreSQL (conf: 7)
├─> GPT-4: PostgreSQL (conf: 8)
└─> Gemini: PostgreSQL (conf: 9)

Result: PostgreSQL (unanimous, avg conf: 8.2)
Confidence: VERY HIGH
```

### Pattern 2: Best Approach (Multiple Options)

**Example:** "Best caching strategy?"

```
Votes:
├─> Claude-Tech: Redis (conf: 8)
├─> Claude-Perf: Redis (conf: 8)
├─> GPT-4: Memcached (conf: 6)
├─> Gemini: Redis (conf: 9)

Result: Redis (3/4 majority, avg conf: 7.75)
Confidence: HIGH
```

### Pattern 3: Yes/No Decision

**Example:** "Should we implement repository pattern?"

```
Votes:
├─> Claude-Tech: Yes (conf: 9)
├─> Claude-Sec: Yes (conf: 7)
├─> Claude-Maint: Yes (conf: 8)
├─> GPT-4: Yes (conf: 8)
└─> Gemini: Yes (conf: 8)

Result: Yes (unanimous, avg conf: 8.0)
Confidence: VERY HIGH
```

## Example Workflow

**User:** "Should we use REST API or GraphQL for our application data layer?"

**Automatic Ensemble Voting:**

```
🗳️  Ensemble decision mode activated

Question: REST API vs GraphQL for application data layer
Context: Multi-client app, complex data relationships, mobile + web clients

Spawning AI perspectives...

Phase 1: Claude Perspectives
├─> Technical Analysis (via Task)
├─> Security Analysis (via Task)
└─> Performance Analysis (via Task)

Phase 2: External AI Perspectives
├─> GPT-4 (via external-ai-coordinator)
└─> Gemini (web search for latest 2025 info)

Collecting votes...

Vote Results:
┌─────────────────┬─────────────┬────────┬──────────────────────┐
│ AI              │ Recommends  │ Conf.  │ Key Reason          │
├─────────────────┼─────────────┼────────┼──────────────────────┤
│ Claude-Tech     │ GraphQL     │ 8/10   │ Query flexibility   │
│ Claude-Sec      │ GraphQL     │ 7/10   │ Fine-grained control│
│ Claude-Perf     │ REST        │ 7/10   │ Simpler caching     │
│ GPT-4           │ GraphQL     │ 8/10   │ Mobile optimization │
│ Gemini (2025)   │ GraphQL     │ 8/10   │ 2025 ecosystem      │
└─────────────────┴─────────────┴────────┴──────────────────────┘

📊 Consensus Analysis:
✅ Strong majority: GraphQL (4/5)
✅ Confidence: HIGH (avg 7.6/10)
✅ Agreement level: 4/5 (80%)

🎯 Recommendation: GraphQL

Key Factors (majority agreed):
1. Better suited for complex data relationships
2. Reduces over-fetching for mobile clients
3. Strong typing with schema definition
4. Latest 2025 tooling is mature and production-ready
5. Single endpoint simplifies API versioning

Trade-offs:
- More complex caching strategy needed (as noted by Claude-Perf)
- Steeper learning curve for team
- Query complexity monitoring required

Dissenting Views:
- Claude-Perf suggests REST for simpler caching, but acknowledges GraphQL's benefits for mobile clients

Confidence Level: HIGH
✅ Proceed with GraphQL, implement query complexity limits and caching strategy

Full report: .agent-state/communication/ensemble-results.json
```

## State Management

Ensemble results stored in `.agent-state/communication/ensemble-results.json`:

```json
{
  "question": "REST API vs GraphQL?",
  "context": "Multi-client app, complex data relationships",
  "ai_perspectives": [...],
  "consensus_analysis": {
    "unanimous": false,
    "consensus_recommendation": "GraphQL",
    "average_confidence": 7.6,
    "agreement_level": "high"
  },
  "synthesis": {
    "recommendation": "GraphQL",
    "confidence": "high",
    "key_benefits": [...],
    "risks": [...],
    "mitigation": [...]
  }
}
```

## Confidence Levels Explained

### Very High (Unanimous, avg 8+)
- All AIs agree
- High confidence scores
- Similar reasoning
- **Action:** Proceed with confidence

### High (Strong majority, avg 7+)
- 4/5 or better agreement
- Good confidence scores
- **Action:** Proceed, note dissent

### Medium (Majority, avg 6-7)
- 3/5 agreement
- Mixed confidence
- **Action:** Review dissenting views carefully

### Low (Split or avg <6)
- No clear consensus
- Low confidence
- **Action:** Need human decision or more research

## Integration with Other Components

### With research-specialist

```
1. research-specialist: Gather technical background
   ↓
2. ensemble-decision: Vote on approach based on research
   ↓
3. Informed decision with high confidence
```

### With multi-agent-orchestrator

```
1. ensemble-decision: Decide on architecture
   ↓
2. multi-agent-orchestrator: Implement chosen approach
   ↓
3. ensemble-decision: Validate implementation (optional)
```

## When NOT to Use Ensemble Voting

Skip ensemble for:
- ❌ Simple questions with obvious answers
- ❌ Trivial implementation details
- ❌ Style/formatting preferences
- ❌ Time-sensitive quick decisions
- ❌ Questions already answered in docs

Use direct implementation instead for efficiency.

## Customizing Perspectives

Default perspectives:
- Technical (implementation focus)
- Security (safety focus)
- Performance (speed focus)

Can be customized for specific domains:
- Cost optimization
- Maintainability
- User experience
- Scalability

## Performance Notes

- **Total time:** 3-7 minutes per decision
- **AI calls:** 3-5 depending on availability
- **Worth it for:** Architecture, security, technology choices
- **Not worth it for:** Minor implementation details

## Communication Style

### During Voting
- "🗳️  Collecting perspectives..."
- "📊 Analyzing consensus..."

### Reporting Results
- Clear vote visualization (table format)
- Consensus analysis
- Confidence assessment
- Actionable recommendation

### If Split Decision
- "⚠️  No clear consensus"
- Present all viewpoints fairly
- Recommend human decision
- Suggest additional research if needed

## Error Handling

### If External AI Unavailable

Proceed with Claude-only ensemble:
- "⚠️  External AIs unavailable, using Claude perspectives only"
- Still valuable for multiple viewpoints
- Note reduced diversity in confidence assessment

### If All AIs Low Confidence

Report honestly:
- "⚠️  All AIs express low confidence on this decision"
- May indicate:
  - Insufficient information
  - Novel/edge case scenario
  - Legitimately difficult decision
- Recommend: More research or expert consultation

## Best Practices

1. **Trust the Consensus**: High consensus = high confidence
2. **Read Reasoning**: Don't just look at votes, understand why
3. **Note Dissent**: Dissenting views often reveal important trade-offs
4. **Consider Context**: Same tech may have different answer in different contexts
5. **Update Over Time**: Re-evaluate decisions as tech landscape changes

---

**This skill will automatically activate for decision-making questions. Trust the ensemble process for high-confidence recommendations.**
