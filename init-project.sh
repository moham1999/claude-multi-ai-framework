#!/bin/bash
# Claude Multi-Agent Project Bootstrap Script
# Version: 2.0
# Integrates: NetworkChuck patterns + Native Claude Code orchestration

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

PROJECT_NAME="${1:-my-project}"
PROJECT_TECH="${2:-PHP}"
PROJECT_DESC="${3:-A new project}"

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}🚀 Claude Multi-Agent Project Initialization${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${GREEN}Project:${NC} $PROJECT_NAME"
echo -e "  ${GREEN}Tech Stack:${NC} $PROJECT_TECH"
echo -e "  ${GREEN}Description:${NC} $PROJECT_DESC"
echo ""

# Create .claude directory
mkdir -p .claude

echo -e "${YELLOW}[1/6]${NC} Creating multi-AI context files (claude.md, gemini.md, gpt4.md)..."

# Create claude.md with NetworkChuck + our enhancements
cat > .claude/claude.md << EOF
# $PROJECT_NAME - Project Memory

## Project Overview
$PROJECT_DESC

## Current Session
**Phase:** Initial setup
**Progress:** Project initialized with multi-agent framework
**Active Focus:** Setting up project structure
**Blocked By:** None
**Last Modified:** $(date +%Y-%m-%d)

## Key Files
*(Add important files as you create them)*

## Tech Stack
- **Primary Language:** $PROJECT_TECH
- **Framework:** [TODO: Add framework]
- **Database:** [TODO: Add if applicable]
- **Testing:** [TODO: Add testing framework]

## Coding Standards

### General
- Follow language-specific best practices
- Use type hints/annotations where applicable
- Write clear, self-documenting code
- Add comments for complex logic

### Security
- Validate all input data
- Never expose secrets or credentials
- Use parameterized queries for databases
- Follow OWASP top 10 guidelines

### Testing
- Write tests for all new features
- Aim for >80% code coverage
- Test edge cases and error conditions

## Common Tasks

### Research Workflows
- \`/research [topic]\` - Deep research with full report
- \`/quick-research [topic]\` - Fast 5-min research
- \`/dev-research [library]\` - Technical library evaluation

### Development Workflows
- \`/hybrid-implement [feature]\` - Full research → implement → validate
- \`/test-validate-loop [class]\` - Automated test implementation with validation

### Multi-AI Coordination
- \`/ensemble-decide [question]\` - Multi-AI voting for decisions
- \`/route-ai [task]\` - Route task to best AI (Claude or Gemini)

### Session Management
- \`/session-close [message]\` - Close session with git commit and context update

## AI Agent Strategy

### Use Claude Code For:
- Code implementation and refactoring
- Multi-step workflows with orchestration
- Complex reasoning and planning
- Git operations (commits, PRs, branches)
- File operations (read, write, edit)

### Use Gemini CLI For:
- Research on latest information (2025+)
- Large context analysis (1M tokens)
- Quick questions with web search
- Multimodal tasks (screenshots, images)

## Decision Log

### $(date +%Y-%m-%d): Project Initialization
**Decision:** Initialize project with multi-agent framework
**Reasoning:** Enable automated workflows, session management, and multi-AI coordination
**Impact:** Full framework available: 5 agents, 4 skills, 13 slash commands

## Next Steps

### Priority 1: Project Setup
1. 🔲 Define project structure
2. 🔲 Set up version control (\`git init\`)
3. 🔲 Install dependencies
4. 🔲 Configure development environment

### Priority 2: Development
1. 🔲 Implement core functionality
2. 🔲 Add tests
3. 🔲 Security review
4. 🔲 Documentation

### Priority 3: Deployment
1. 🔲 CI/CD pipeline setup
2. 🔲 Production environment configuration
3. 🔲 Monitoring and logging

## Important Paths
*(Add project-specific paths as needed)*

## Notes
- Always backup data before major changes
- Document all major decisions
- Update context file regularly
- Use \`/session-close\` at end of work sessions

---

## Claude Code Specific Notes

### Tools Available:
- Task tool for spawning subagents
- Read/Write/Edit for file operations
- Bash for shell commands
- Grep/Glob for code search
- Git operations native

### Skills Auto-Activation:
- \`multi-agent-orchestrator\` - "implement and test", "research and implement"
- \`ensemble-decision\` - "which is better", "should I use"
- \`guided-learning\` - "teach me", "how does this work"
- \`gemini-integration\` - "use gemini", "latest information"

### Session Management:
- Always use \`/session-close\` to properly finalize work sessions
- session-closer agent will update this file automatically
- Git commits are generated with proper formatting

---

*Last Updated: $(date +%Y-%m-%d) (Auto-updated by context management)*
*This file is synchronized with gemini.md and gpt4.md by context-sync agent*
EOF

echo -e "${GREEN}✓${NC} claude.md created"

# Create gemini.md
cat > .claude/gemini.md << 'GEMINI_EOF'
# [PROJECT_NAME] - Project Memory

## Project Overview
[PROJECT_DESC]

## Current Session
**Phase:** Initial setup
**Progress:** Project initialized with multi-agent framework
**Active Focus:** Setting up project structure
**Blocked By:** None
**Last Modified:** [TODAY]

## Tech Stack
- **Primary Language:** [PROJECT_TECH]
- **Framework:** [TODO: Add framework]
- **Multi-AI Framework:** Claude Code + Gemini CLI + GPT-4 (planned)

## Coding Standards
(Same as claude.md - see AI-agnostic content)

## Common Tasks
- \`/research [topic]\` - Deep research (Claude Code command)
- \`gemini "query"\` - Direct query (your native CLI)
- \`/ensemble-decide [question]\` - Multi-AI voting (Claude Code)

## AI Agent Strategy

### Claude Code:
- Code implementation and refactoring
- Multi-step workflows with orchestration
- Git operations
- File operations

### Gemini CLI (This AI):
- Research on latest information (2025+ data)
- Large context analysis (1M tokens)
- Quick questions with web search
- Multimodal tasks (screenshots, diagrams)

### GPT-4 (planned):
- Alternative perspectives for ensemble voting
- Cross-validation of critical decisions

## Decision Log

### [TODAY]: Project Initialization
**Decision:** Initialize project with multi-agent framework
**Reasoning:** Enable automated workflows, session management, and multi-AI coordination
**Impact:** Full framework available: 5 agents, 4 skills, 13 slash commands

## Next Steps

### Priority 1: Project Setup
1. 🔲 Define project structure
2. 🔲 Install dependencies
3. 🔲 Configure development environment

---

## Gemini CLI Specific Notes

### Capabilities:
- **1M token context window** (gemini-2.5-pro) - Analyze entire codebases
- **Fast responses** (gemini-1.5-flash) - Quick questions
- **Web search** - Latest 2025+ information
- **Multimodal** - Screenshots, diagrams, images

### Usage Patterns:
\`\`\`bash
# Quick query
gemini "your question"

# Deep analysis with 1M context
gemini --model gemini-2.5-pro "analyze entire codebase for X"

# Fast responses
gemini --model gemini-1.5-flash "quick question"

# Image analysis
gemini "what's in this screenshot?" --file screenshot.png
\`\`\`

### When to Route Back to Claude:
- Code editing (Claude has file operation tools)
- Git operations (Claude has native git integration)
- Multi-step orchestration (Claude's Task tool spawns agents)

---

*Last Updated: [TODAY] (Auto-updated by context management)*
*This file is synchronized with claude.md and gpt4.md by context-sync agent*
GEMINI_EOF

# Replace placeholders in gemini.md
sed -i "" "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" .claude/gemini.md
sed -i "" "s/\[PROJECT_DESC\]/$PROJECT_DESC/g" .claude/gemini.md
sed -i "" "s/\[PROJECT_TECH\]/$PROJECT_TECH/g" .claude/gemini.md
sed -i "" "s/\[TODAY\]/$(date +%Y-%m-%d)/g" .claude/gemini.md

echo -e "${GREEN}✓${NC} gemini.md created"

# Create gpt4.md
cat > .claude/gpt4.md << 'GPT4_EOF'
# [PROJECT_NAME] - Project Memory

## Project Overview
[PROJECT_DESC]

## Current Session
**Phase:** Initial setup
**Progress:** Project initialized with multi-agent framework
**Active Focus:** Setting up project structure
**Blocked By:** None
**Last Modified:** [TODAY]

## Tech Stack
- **Primary Language:** [PROJECT_TECH]
- **Framework:** [TODO: Add framework]
- **Multi-AI Framework:** Claude Code + Gemini CLI + GPT-4 (planned)

## Coding Standards
(Same as claude.md - see AI-agnostic content)

## Common Tasks
- \`/research [topic]\` - Deep research (Claude Code command)
- \`/ensemble-decide [question]\` - Multi-AI voting (Claude Code)

## AI Agent Strategy

### Claude Code:
- Code implementation and refactoring
- Multi-step workflows with orchestration
- Git operations

### Gemini CLI:
- Research on latest information
- Large context analysis
- Multimodal tasks

### GPT-4 (This AI - via MCP):
- Alternative perspectives for ensemble voting
- Specialized reasoning tasks
- Cross-validation of critical decisions

## Decision Log

### [TODAY]: Project Initialization
**Decision:** Initialize project with multi-agent framework
**Reasoning:** Enable automated workflows, session management, and multi-AI coordination
**Impact:** Full framework available: 5 agents, 4 skills, 13 slash commands

## Next Steps

### Priority 1: Project Setup
1. 🔲 Define project structure
2. 🔲 Install dependencies
3. 🔲 Configure development environment

---

## GPT-4 / Codex Specific Notes

### Integration Status:
**⚠️ MCP Setup Required**: GPT-4 integration via Model Context Protocol (MCP) is planned but not yet configured.

### Planned Capabilities:
- Alternative perspectives for ensemble voting
- Code review with GPT-4's reasoning style
- Architecture validation
- Multi-AI consensus building

### Setup Required:
1. Install MCP server for GPT-4 access
2. Configure external-ai-coordinator agent
3. Test ensemble voting workflow

### Collaboration Pattern (When Integrated):
1. **Claude**: Implementation and orchestration
2. **Gemini**: Research and large context analysis
3. **GPT-4**: Alternative perspective and validation
4. **Ensemble**: Vote on critical decisions

---

*Last Updated: [TODAY] (Auto-updated by context management)*
*This file is synchronized with claude.md and gemini.md by context-sync agent*
GPT4_EOF

# Replace placeholders in gpt4.md
sed -i "" "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" .claude/gpt4.md
sed -i "" "s/\[PROJECT_DESC\]/$PROJECT_DESC/g" .claude/gpt4.md
sed -i "" "s/\[PROJECT_TECH\]/$PROJECT_TECH/g" .claude/gpt4.md
sed -i "" "s/\[TODAY\]/$(date +%Y-%m-%d)/g" .claude/gpt4.md

echo -e "${GREEN}✓${NC} gpt4.md created"
echo -e "${GREEN}✓${NC} All AI context files created with agent-agnostic architecture"

# Create settings.json with secure hooks
echo -e "${YELLOW}[2/6]${NC} Creating settings.json with secure hooks..."

cat > .claude/settings.json << 'EOF'
{
  "$schema": "https://cdn.jsdelivr.net/gh/anthropics/claude-code/schema/settings.json",
  "hooks": {
    "SessionStart": [{
      "hooks": [{
        "type": "command",
        "command": "mkdir -p .agent-state/communication .agent-state/outputs .agent-state/iterations .agent-state/sessions && echo '{\"session_id\":\"'$(date +%s)'\",\"framework\":\"native-orchestration\",\"active\":true}' > .agent-state/session-manifest.json && echo '🤖 Multi-Agent Orchestration Framework Active' && echo '' && echo 'Available Agents:' && echo '  • code-validator - Security & quality review' && echo '  • test-implementer - Test generation' && echo '  • research-specialist - Technical research' && echo '  • external-ai-coordinator - Multi-AI ensemble' && echo '  • session-closer - Session automation' && echo '' && echo 'Use /session-close to properly close session'",
        "timeout": 5
      }]
    }],
    "SubagentStop": [{
      "hooks": [{
        "type": "command",
        "command": "echo '✅ Subagent completed. Reports: .agent-state/communication/' && ls -1 .agent-state/communication/*.json 2>/dev/null | tail -3 || true",
        "timeout": 5
      }]
    }]
  },
  "permissions": {
    "deny": [
      "Read(.env)",
      "Write(.env)",
      "Read(**/.env*)",
      "Write(**/.env*)",
      "Bash(rm -rf *)",
      "Bash(rm -rf /*)"
    ]
  }
}
EOF

echo -e "${GREEN}✓${NC} settings.json created with secure hooks"

# Create agent state infrastructure
echo -e "${YELLOW}[3/6]${NC} Creating agent state infrastructure..."

mkdir -p .agent-state/{communication,outputs,iterations,sessions}

cat > .agent-state/README.md << EOF
# Agent State Directory

This directory maintains state and communication for the multi-agent framework.

## Structure

- \`communication/\` - Agent status reports and findings (JSON, Markdown)
- \`outputs/\` - Generated artifacts (code, reports, analysis)
- \`iterations/\` - Multi-iteration workflow state
- \`sessions/\` - Session reports (created by session-closer agent)

## Usage

Agents write their status and outputs here. The main orchestrator reads these files to coordinate workflows.

## Files

- \`session-manifest.json\` - Current session metadata
- \`communication/*.json\` - Agent status reports
- \`sessions/session-*.md\` - Historical session reports

---

*This directory is managed automatically by the framework.*
EOF

echo -e "${GREEN}✓${NC} Agent state infrastructure created"

# Create README
echo -e "${YELLOW}[4/6]${NC} Creating project README..."

cat > .claude/README.md << EOF
# Claude Multi-Agent Framework

## Quick Start

### Available Commands

**Research:**
- \`/research [topic]\` - Deep comprehensive research
- \`/quick-research [topic]\` - Fast 5-min research
- \`/dev-research [library]\` - Technical library evaluation

**Development:**
- \`/hybrid-implement [feature]\` - Full workflow: research → implement → validate
- \`/test-validate-loop [class]\` - Automated test implementation with validation

**Multi-AI:**
- \`/ensemble-decide [question]\` - Multi-AI voting for high-confidence decisions
- \`/route-ai [task]\` - Intelligently route tasks to best AI

**Session Management:**
- \`/session-close [message]\` - Close session with git commit and context update

### Available Agents (Global)

All projects have access to these specialized agents:

- **code-validator** - Security & quality review specialist
- **test-implementer** - Test generation specialist
- **research-specialist** - Technical research & analysis
- **external-ai-coordinator** - Multi-AI ensemble coordination
- **session-closer** - Session finalization automation

### Available Skills (Global)

Skills auto-activate based on patterns:

- **multi-agent-orchestrator** - Complex multi-stage tasks
- **ensemble-decision** - Multi-AI voting for decisions
- **guided-learning** - Interactive learning system

### Guided Learning

New to the framework? Say: **"teach me about the framework"**

The guided-learning skill will provide interactive lessons covering:
- What is this framework?
- How agents work
- Using skills effectively
- Multi-AI coordination
- Best practices

## Workflow Examples

### Implement Feature with Full Validation
\`\`\`
/hybrid-implement "user authentication with JWT"
\`\`\`
Automatically orchestrates:
1. research-specialist: Find best practices
2. test-implementer: Create comprehensive tests
3. code-validator: Security & quality review

### Close Work Session
\`\`\`
/session-close "Implemented authentication feature"
\`\`\`
Automatically:
1. Analyzes session progress
2. Updates CLAUDE.md context
3. Generates git commit
4. Creates session report

### Get Multi-AI Decision
\`\`\`
/ensemble-decide "Which framework: Express or Fastify?"
\`\`\`
Coordinates Claude, Gemini, and GPT-4 for ensemble voting.

## Context Files

- \`.claude/CLAUDE.md\` - Project context (auto-loaded each session)
- \`.agent-state/\` - Agent communication and state

Update CLAUDE.md regularly or use \`/session-close\` to automate.

## File Structure

\`\`\`
project/
├── .claude/
│   ├── CLAUDE.md         # Project context
│   ├── settings.json     # Hooks & permissions
│   └── README.md         # This file
├── .agent-state/         # Agent communication
│   ├── communication/    # Status reports
│   ├── outputs/          # Generated files
│   └── sessions/         # Session reports
└── [your project files]
\`\`\`

## Global Config

Framework components are global (\`~/.claude/\`):
- Agents: \`~/.claude/agents/\`
- Skills: \`~/.claude/skills/\`
- Commands: \`~/.claude/commands/\`

## Best Practices

1. **Update context regularly** - Keep CLAUDE.md current
2. **Close sessions properly** - Use \`/session-close\` at end of work
3. **Use Decision Log** - Document major choices with reasoning
4. **Leverage multi-AI** - Use \`/ensemble-decide\` for important decisions
5. **Trust the agents** - Specialized agents know their domains

## Troubleshooting

**Agents not working?**
- Check global config: \`ls ~/.claude/agents/\`
- Verify settings.json syntax

**Context not loading?**
- Ensure CLAUDE.md exists in \`.claude/\`
- Check file permissions

**Need help?**
- Say: "teach me about the framework"
- Check documentation in \`.claude/\`

---

For more: See global \`~/.claude/\` configuration and documentation
EOF

echo -e "${GREEN}✓${NC} README created"

# Initialize git if not already done
echo -e "${YELLOW}[5/6]${NC} Initializing version control..."

if [ ! -d ".git" ]; then
    git init

    # Create .gitignore
    cat > .gitignore << EOF
# Environment
.env
.env.*
*.env

# IDE
.vscode/
.idea/
*.swp
*.swo

# Dependencies
node_modules/
vendor/
__pycache__/
*.pyc

# Agent State (optional - keep for audit trail)
# .agent-state/

# OS
.DS_Store
Thumbs.db
EOF

    echo -e "${GREEN}✓${NC} Git repository initialized"
else
    echo -e "${BLUE}ℹ${NC}  Git already initialized"
fi

# Create initial commit
echo -e "${YELLOW}[6/6]${NC} Creating initial commit..."

git add .claude/ .agent-state/ .gitignore 2>/dev/null || true

if git diff --cached --quiet; then
    echo -e "${BLUE}ℹ${NC}  No changes to commit"
else
    git commit -m "$(cat <<'COMMITMSG'
chore: Initialize project with multi-AI framework

- Added agent-agnostic context files (claude.md, gemini.md, gpt4.md)
- Configured secure hooks in settings.json
- Created agent state infrastructure
- Set up session management automation

Multi-AI Framework includes:
- 6 specialized agents: code-validator, test-implementer, research-specialist, external-ai-coordinator, session-closer, context-sync
- 4 auto-invoked skills: multi-agent-orchestrator, ensemble-decision, guided-learning, gemini-integration
- 13 slash commands for workflows
- Agent-agnostic architecture supporting Claude Code, Gemini CLI, GPT-4, and future AIs

🤖 Project initialized with multi-AI orchestration

Co-Authored-By: AI Assistant <noreply@ai-framework.dev>
COMMITMSG
)"
    echo -e "${GREEN}✓${NC} Initial commit created"
fi

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ Project Initialization Complete!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "📁 Created:"
echo -e "   ${BLUE}.claude/claude.md${NC}        - Claude Code context file"
echo -e "   ${BLUE}.claude/gemini.md${NC}        - Gemini CLI context file"
echo -e "   ${BLUE}.claude/gpt4.md${NC}          - GPT-4/Codex context file"
echo -e "   ${BLUE}.claude/settings.json${NC}    - Secure hooks configuration"
echo -e "   ${BLUE}.claude/README.md${NC}        - Quick reference"
echo -e "   ${BLUE}.agent-state/${NC}            - Agent communication infrastructure"
echo -e "   ${BLUE}.gitignore${NC}               - Version control exclusions"
echo ""
echo -e "🤖 Multi-AI Framework Available:"
echo -e "   ${BLUE}6 Agents${NC}        - code-validator, test-implementer, research-specialist, external-ai-coordinator, session-closer, context-sync"
echo -e "   ${BLUE}4 Skills${NC}        - multi-agent-orchestrator, ensemble-decision, guided-learning, gemini-integration"
echo -e "   ${BLUE}13 Commands${NC}     - /hybrid-implement, /ensemble-decide, /session-close, /research, and more"
echo ""
echo -e "🌐 Supported AI Providers:"
echo -e "   ${BLUE}Claude Code${NC}     - Code implementation, orchestration, git ops"
echo -e "   ${BLUE}Gemini CLI${NC}      - Research, large context (1M tokens), web search"
echo -e "   ${BLUE}GPT-4${NC}           - Alternative perspectives (MCP setup required)"
echo ""
echo -e "📝 Next Steps:"
echo -e "   1. Edit ${BLUE}.claude/claude.md${NC} with project details"
echo -e "   2. Start Claude Code: ${YELLOW}claude${NC} (loads claude.md)"
echo -e "   3. Or use Gemini: ${YELLOW}gemini${NC} (loads gemini.md)"
echo -e "   4. Use ${YELLOW}/session-close${NC} to sync all context files and commit"
echo ""
echo -e "🎓 New to the framework?"
echo -e "   Say: ${YELLOW}\"teach me about the framework\"${NC}"
echo -e "   The guided-learning skill provides interactive lessons."
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
echo ""
