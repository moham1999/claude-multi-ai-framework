# Claude Multi-AI Framework

A language-agnostic, multi-AI orchestration framework for software development automation with pluggable language adapters.

## 🎯 What Is This?

A production-ready framework that enables AI agents (Claude Code, Gemini CLI, GPT-4, etc.) to work together on software projects across any programming language through a plugin-based adapter system.

**Key Innovation**: Generic agents + language-specific skill adapters = Universal automation

## ✨ Features

- **🌐 Multi-AI Support**: Claude Code, Gemini CLI, GPT-4, and extensible to any AI
- **🔌 Language Adapters**: Plug-and-play skills for PHP, Python, Java, JavaScript, and more
- **🤖 Specialized Agents**: Code validation, testing, research, session management
- **📝 Context Management**: Auto-synced context files for all AI providers
- **⚡ Auto-Orchestration**: Skills activate based on task patterns
- **🎓 Guided Learning**: Interactive tutorials for framework mastery

## 🌍 Supported Languages

The framework uses a **language adapter pattern**, allowing it to work with any programming language. Simply create or use an existing adapter to enable language-specific validation, testing, and best practices.

| Language | Status | Adapter | Capabilities |
|----------|--------|---------|-------------|
| **PHP** | ✅ Complete | `php-validation` | PSR-12 linting, security checks (60+ patterns), Laravel/Symfony support |
| **Python** | 🔄 Framework Ready | *Adapter needed* | Architecture supports Python with custom adapter |
| **Java** | 🔄 Framework Ready | *Adapter needed* | Architecture supports Java with custom adapter |
| **TypeScript/JavaScript** | 🔄 Framework Ready | *Adapter needed* | Architecture supports TS/JS with custom adapter |
| **Go** | 🔄 Framework Ready | *Adapter needed* | Architecture supports Go with custom adapter |
| **Rust** | 🔄 Framework Ready | *Adapter needed* | Architecture supports Rust with custom adapter |
| **Other Languages** | 🔄 Extensible | *Custom adapter* | Create your own adapter following [ADAPTER_INTERFACE.md](adapters/ADAPTER_INTERFACE.md) |

**Note**: The PHP adapter is the **first implementation**, not the only one. The framework architecture is designed to support **any programming language** through the adapter pattern. See [Creating Language Adapters](#-creating-language-adapters) below.

## 📦 What's Included

### Agents (4 Generic + 2 TODO)
- ✅ **code-validator** - Generic validation with language adapter loading
- ✅ **context-sync** - Synchronizes multi-AI context files  
- ✅ **session-closer** - Automated session finalization with git
- ✅ **external-ai-coordinator** - Multi-AI ensemble coordination
- 🔲 **test-implementer** - TODO: Refactor to use adapters
- 🔲 **research-specialist** - TODO: Refactor to use adapters

### Skills (5 Total)
- **php-validation** - PHP/PSR-12/security validation (proof of concept)
- **multi-agent-orchestrator** - Auto-coordinates complex workflows
- **ensemble-decision** - Multi-AI voting for decisions
- **guided-learning** - Interactive learning system
- **gemini-integration** - Gemini CLI integration helper

### Commands (13 Slash Commands)
- `/research`, `/quick-research`, `/dev-research`
- `/hybrid-implement`, `/test-validate-loop`
- `/ensemble-decide`, `/route-ai`
- `/gemini`, `/use-gemini`
- `/session-close`
- And more...

## 🚀 Quick Start

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/claude-multi-ai-framework.git
cd claude-multi-ai-framework

# Install globally
./install.sh

# Or manually:
cp -r agents ~/.claude/
cp -r skills ~/.claude/
cp -r commands ~/.claude/
cp config/ai-registry.json ~/.claude/
```

### Initialize a New Project

```bash
cd your-project
~/.claude/init-project.sh "My Project" "PHP" "Project description"
```

This creates:
- `.claude/claude.md` - Claude Code context
- `.claude/gemini.md` - Gemini CLI context  
- `.claude/gpt4.md` - GPT-4 context
- `.claude/settings.json` - Hooks and permissions
- `.agent-state/` - Agent communication infrastructure

### Use in Your Project

```bash
# Start Claude Code (auto-loads claude.md)
claude

# Or use Gemini CLI (auto-loads gemini.md)
gemini

# Framework provides all agents and skills automatically
```

### Syncing Configuration Changes

If you make changes to the framework repository (updating skills, commands, or agents), you can sync them to your global Claude configuration:

```bash
# From the framework directory
./sync-claude-config.sh

# Or if you created the symlink
sync-claude-config

# Preview changes without applying (dry-run)
./sync-claude-config.sh --dry-run

# Skip confirmation prompts
./sync-claude-config.sh --yes

# Sync only specific components
./sync-claude-config.sh --skills-only
./sync-claude-config.sh --commands-only
./sync-claude-config.sh --agents-only
```

**What it does:**
- ✅ Creates timestamped backups before syncing
- ✅ Syncs only files that are newer in the framework
- ✅ Detects and skips conflicts (e.g., if global version is more comprehensive)
- ✅ Preserves global-only files (like testing skills)
- ✅ Keeps last 10 backups automatically
- ✅ Logs all operations to `~/.claude/sync.log`

**Setup symlink for easy access:**
```bash
# Add ~/bin to your PATH (if not already)
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc  # or ~/.bashrc
source ~/.zshrc

# The sync script will be available as 'sync-claude-config'
```

**Note:** The script uses one-way sync (framework → global). Files that exist only in your global config (like project-specific testing skills) are never touched.

## 🎬 Demo Examples

Real-world scenarios demonstrating the framework's capabilities across different languages and use cases:

### Available Demos

1. **[PHP/Laravel - Secure Payment Integration](examples/DEMO_PHP_LARAVEL.md)**
   - **Scenario**: Adding Stripe payment processing to an e-commerce application
   - **Demonstrates**: Security validation, PCI-DSS compliance, multi-agent orchestration
   - **Agents Used**: Guardian Val (code-validator), Dr. Test (test-implementer), Professor Research
   - **Key Features**: Pre-commit hooks blocking insecure code, ensemble decision-making, 60+ security patterns
   - **Duration**: ~15 minutes
   - **Outcome**: Prevented 3 critical vulnerabilities, generated comprehensive test suite

### Coming Soon

The following language-specific demos are planned to showcase the framework's multi-language capabilities:

- **Java/Spring Boot - RESTful API with Security** (Coming Soon)
  - Demonstrates Spring Security integration, JWT authentication, and automated security testing

- **Python/FastAPI - Async API Development** (Coming Soon)
  - Shows async validation, type checking with mypy, and performance testing

- **TypeScript/React - Next.js with API Routes** (Coming Soon)
  - Illustrates TypeScript validation, React component testing, and API endpoint security

**Want to contribute a demo?** See our [Contributing Guidelines](CONTRIBUTING.md) for demo templates and submission process.

## 🏗️ Architecture

### The Adapter Pattern (Language-Agnostic Architecture)

The framework is built on a **generic agent + adapter** architecture, making it completely language-agnostic:

```
Generic Agent (e.g., code-validator)
    ↓
Detects Language (from context or project files)
    ↓
Loads Appropriate Adapter (e.g., php-validation)
    ↓
Executes with Language-Specific Knowledge
```

**Why This Matters**:
- ✅ **One agent works with ALL languages** - No need to create separate validation agents for PHP, Python, Java, etc.
- ✅ **Easy language support** - Add a new language by creating a single skill adapter (no framework changes needed)
- ✅ **No code duplication** - Language-specific knowledge lives in adapters, not in agent code
- ✅ **Industry best practices** - Pattern validated by Gemini 2.5 Pro, inspired by ESLint, Docker, and Terraform

**Example**: The `code-validator` agent is generic. When you run it on a PHP project, it loads the `php-validation` skill. Run it on a Python project (once the adapter exists), it loads the `python-validation` skill. Same agent, different language expertise.

**Current Status**: PHP adapter is the **proof of concept**, demonstrating the pattern works. The framework is ready for adapters in any language.

### Multi-AI Context System

```
Project Context Files:
├── claude.md  (auto-loaded by Claude Code)
├── gemini.md  (auto-loaded by Gemini CLI)
└── gpt4.md    (auto-loaded by GPT-4)

AI-agnostic content synchronized automatically via context-sync agent
```

## 📖 Documentation

- **[Adapter Interface](adapters/ADAPTER_INTERFACE.md)** - Specification for creating language adapters
- **[Agent-Agnostic Analysis](docs/agent-agnostic-analysis.md)** - Multi-AI architecture details
- **[Refactoring Plan](docs/framework-refactoring-plan.md)** - Implementation roadmap
- **[Research Validation](docs/research-validation.md)** - Gemini's architectural review

## 🔧 Creating Language Adapters

The framework is designed to support **any programming language** through adapters. Adding a new language is straightforward:

### Quick Start: Add a New Language in 4 Steps

1. **Copy the adapter template**:
   ```bash
   cp -r skills/php-validation skills/rust-validation
   ```

2. **Update `SKILL.md` with language-specific knowledge**:
   - Linter configuration (e.g., `cargo clippy` for Rust)
   - Test framework (e.g., `cargo test` for Rust)
   - Security patterns specific to the language
   - Best practices and coding standards
   - Common vulnerabilities and how to detect them

3. **Register the adapter** in `~/.claude/ai-registry.json`:
   ```json
   {
     "rust": {
       "validation_skill": "rust-validation",
       "testing_skill": "rust-testing"
     }
   }
   ```

4. **Test it**:
   ```bash
   cd your-rust-project
   claude "validate all Rust files"
   ```

   The framework automatically detects the language and loads your adapter!

### Adapter Capabilities

Each adapter can provide:
- **Validation**: Linting rules, coding standards (e.g., PSR-12 for PHP, PEP 8 for Python)
- **Security**: Language-specific vulnerability patterns (e.g., SQL injection, XSS, buffer overflows)
- **Testing**: Test framework integration (e.g., PHPUnit, pytest, JUnit)
- **Best Practices**: Idiomatic code patterns for the language
- **Framework Support**: Specific knowledge for popular frameworks (e.g., Laravel for PHP, Django for Python)

### Full Specification

See **[adapters/ADAPTER_INTERFACE.md](adapters/ADAPTER_INTERFACE.md)** for:
- Complete adapter specification
- Template structure
- Integration guidelines
- Testing requirements
- Contribution process

**The PHP adapter serves as a reference implementation** - it's a complete, production-ready example you can learn from when creating adapters for other languages.

## 🧪 Testing

The framework can be tested with any language once an adapter exists:

```bash
# Test with PHP (adapter available)
cd your-php-project
claude "validate all PHP files"

# Test with Python (requires python-validation adapter)
cd your-python-project
claude "validate all Python files"

# Test with Java (requires java-validation adapter)
cd your-java-project
claude "validate all Java files"

# Multi-language project (requires adapters for each language)
cd your-fullstack-project
claude "validate backend (Java) and frontend (TypeScript)"
```

**Demo Examples**: See the [Demo Examples](#-demo-examples) section for real-world scenarios you can run to see the framework in action.

## 🤝 Contributing

Contributions welcome! Priority areas:

1. **Language Adapters**: Python, Java, JavaScript, TypeScript, Go, Rust
2. **Refactor Agents**: test-implementer, research-specialist
3. **Documentation**: Tutorials, examples, best practices
4. **Testing**: Unit tests, integration tests, example projects

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## 📊 Project Status

- ✅ Multi-AI architecture (claude.md, gemini.md, gpt4.md)
- ✅ Adapter interface specification
- ✅ PHP validation adapter (proof of concept)
- ✅ Generic code-validator agent
- ✅ Context synchronization
- ✅ Session management automation
- ⏳ Python/Java/JavaScript adapters (planned)
- ⏳ Refactor test-implementer (planned)
- ⏳ Refactor research-specialist (planned)

## 🙏 Credits

Built on research validating industry best practices from:
- ESLint (plugin architecture)
- Docker (adapter pattern)
- Terraform (provider system)
- VS Code (extension model)

Architectural approach validated by:
- Gemini 2.5 Pro (independent research)
- Claude Sonnet 4.5 (implementation)
- Multi-agent collaboration testing

## 📄 License

MIT License - see [LICENSE](LICENSE) for details

## 🔗 Links

- **Documentation**: [docs/](docs/) - Architecture details, analysis, and planning
- **Demo Examples**: [examples/](examples/) - Real-world scenarios (PHP/Laravel demo available, more coming soon)
- **Adapter Interface**: [adapters/ADAPTER_INTERFACE.md](adapters/ADAPTER_INTERFACE.md) - Specification for creating language adapters
- **Issues**: [GitHub Issues](https://github.com/YOUR_USERNAME/claude-multi-ai-framework/issues) - Bug reports and feature requests
- **Discussions**: [GitHub Discussions](https://github.com/YOUR_USERNAME/claude-multi-ai-framework/discussions) - Community questions and ideas

---

## 📚 Quick Reference

| I want to... | Go to... |
|-------------|----------|
| See the framework in action | [Demo Examples](#-demo-examples) - Start with PHP/Laravel payment demo |
| Add support for a new language | [Creating Language Adapters](#-creating-language-adapters) |
| Understand the architecture | [Architecture](#-architecture) - Adapter pattern explained |
| Check language support status | [Supported Languages](#-supported-languages) |
| Learn the adapter specification | [adapters/ADAPTER_INTERFACE.md](adapters/ADAPTER_INTERFACE.md) |
| Contribute to the project | [Contributing](#-contributing) |
| Report a bug or request a feature | [GitHub Issues](https://github.com/YOUR_USERNAME/claude-multi-ai-framework/issues) |

---

**Built with ❤️ by the multi-AI community**
