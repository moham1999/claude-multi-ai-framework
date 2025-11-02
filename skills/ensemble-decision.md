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
- "PostgreSQL vs MySQL" → "Which database for donor management?"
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

**User:** "Should we use PostgreSQL or MySQL for our CiviCRM donor database?"

**Automatic Ensemble Voting:**

```
🗳️  Ensemble decision mode activated

Question: PostgreSQL vs MySQL for CiviCRM donor management
Context: ~10k donors, CiviCRM 5.x, need reliability and performance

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
│ Claude-Tech     │ PostgreSQL  │ 8/10   │ JSON support, ACID  │
│ Claude-Sec      │ PostgreSQL  │ 9/10   │ Better integrity    │
│ Claude-Perf     │ PostgreSQL  │ 7/10   │ Good performance    │
│ GPT-4           │ PostgreSQL  │ 8/10   │ Mature ecosystem    │
│ Gemini (2025)   │ PostgreSQL  │ 9/10   │ Latest benchmarks   │
└─────────────────┴─────────────┴────────┴──────────────────────┘

📊 Consensus Analysis:
✅ Unanimous recommendation: PostgreSQL
✅ Confidence: VERY HIGH (avg 8.2/10)
✅ Agreement level: 5/5 (100%)

🎯 Recommendation: PostgreSQL

Key Factors (all AIs agreed):
1. Superior ACID compliance for donor data integrity
2. Better JSON support for flexible donor attributes
3. CiviCRM officially recommends PostgreSQL
4. Latest 2025 benchmarks show better performance
5. Excellent foreign key handling for donor relationships

Trade-offs:
- Slightly higher resource usage (acceptable for 10k donors)
- Team familiarity if currently using MySQL (mitigated by CiviCRM docs)

Dissenting Views: None

Confidence Level: VERY HIGH
✅ Proceed with PostgreSQL implementation

Full report: .agent-state/communication/ensemble-results.json
```

## State Management

Ensemble results stored in `.agent-state/communication/ensemble-results.json`:

```json
{
  "question": "PostgreSQL vs MySQL?",
  "context": "CiviCRM donor management, 10k donors",
  "ai_perspectives": [...],
  "consensus_analysis": {
    "unanimous": true,
    "consensus_recommendation": "PostgreSQL",
    "average_confidence": 8.2,
    "agreement_level": "very_high"
  },
  "synthesis": {
    "recommendation": "PostgreSQL",
    "confidence": "very_high",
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
