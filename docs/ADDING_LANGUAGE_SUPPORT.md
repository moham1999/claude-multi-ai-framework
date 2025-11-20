# Adding Language Support

**Version**: 1.0
**Date**: 2025-11-08
**Purpose**: Comprehensive step-by-step guide to adding support for a new programming language

---

## Table of Contents

1. [Introduction](#introduction)
2. [Prerequisites](#prerequisites)
3. [Understanding the Adapter Pattern](#understanding-the-adapter-pattern)
4. [Step-by-Step Walkthrough: Adding Ruby Support](#step-by-step-walkthrough-adding-ruby-support)
5. [Adapter Types Deep Dive](#adapter-types-deep-dive)
6. [Testing Your Adapters](#testing-your-adapters)
7. [Integration with Agents](#integration-with-agents)
8. [Best Practices](#best-practices)
9. [Common Mistakes](#common-mistakes)
10. [Submission Checklist](#submission-checklist)
11. [Advanced Topics](#advanced-topics)

---

## Introduction

### What You'll Learn

This guide teaches you how to add comprehensive support for a new programming language to the Multi-AI Framework through the adapter pattern. By the end, you'll be able to:

- Create validation, testing, and research adapters
- Integrate language-specific linters and security tools
- Enable generic agents to work expertly with your language
- Write language-agnostic examples that showcase your adapters

### Why Add Language Support?

**Benefits**:
- Enable the framework for your language's ecosystem
- Contribute to open-source AI automation
- Help your community automate security, testing, and best practices
- Learn framework internals deeply

**Impact**:
- Thousands of developers benefit from your work
- Your language gains AI-powered automation
- Generic agents become language experts
- Community builds on your foundation

### Time Estimate

**Per adapter**:
- Validation adapter: 4-8 hours
- Testing adapter: 3-6 hours
- Research adapter: 2-4 hours

**Total**: 1-2 days for complete language support (all three adapters)

---

## Prerequisites

### Required Knowledge

**You should be familiar with**:
1. **Your target language** (Ruby, Python, Go, etc.)
   - Syntax and idioms
   - Popular frameworks
   - Ecosystem tools (linters, test frameworks)
2. **Framework basics**
   - Read main README.md
   - Understand agent vs adapter vs skill concept
   - Review existing PHP adapter
3. **Markdown**
   - YAML frontmatter
   - Code blocks with syntax highlighting

### Required Reading

**Before starting, read these docs**:
1. `adapters/ADAPTER_INTERFACE.md` - Complete adapter specification
2. `adapters/ADAPTER_EXAMPLES.md` - Multi-language comparison
3. `skills/php-validation.md` - Reference implementation
4. `docs/PLACEHOLDER_SYSTEM.md` - Language-agnostic placeholders

### Tools You'll Need

**Development environment**:
- Text editor (VS Code, Sublime, etc.)
- Your language's runtime (e.g., Ruby 3.x)
- Linting tools for your language (e.g., RuboCop)
- Testing framework (e.g., RSpec)
- Git (for version control)

**Testing environment**:
- Sample project in your language
- Claude Code CLI installed
- Framework installed (`~/.claude/` directory)

---

## Understanding the Adapter Pattern

### Architecture Overview

```
┌─────────────────────────────────┐
│   Generic Agent                 │
│   (code-validator)              │
│   "I validate code, but need    │
│   language-specific knowledge"  │
└────────────┬────────────────────┘
             │
             │ Detects: Ruby project (Gemfile found)
             │
             ▼
┌─────────────────────────────────┐
│   Language Adapter              │
│   (ruby-validation)             │
│   "Here's how to validate Ruby" │
│   • Linter: RuboCop             │
│   • Security: Brakeman          │
│   • Standards: Ruby Style Guide │
└─────────────────────────────────┘
```

### Key Concepts

**1. Separation of Concerns**
- **Agents**: Generic workflows (validate code, run tests, research topics)
- **Adapters**: Language-specific knowledge (how to validate Ruby specifically)

**2. Pluggable Architecture**
- Agents load adapters dynamically via `Skill` tool
- Same agent works with PHP, Python, Ruby, etc.
- New languages = new adapters, not new agents

**3. Adapter Lifecycle**
```
1. Agent starts task
2. Detects project language (via Gemfile, *.rb files, etc.)
3. Loads adapter: Skill("ruby-validation")
4. Adapter provides commands, patterns, best practices
5. Agent executes using adapter knowledge
6. Results formatted per adapter spec
```

### What Adapters Provide

**Validation adapters** (`{language}-validation`):
- Linter commands (RuboCop, pylint, checkstyle, etc.)
- Security patterns (SQL injection, XSS, etc.)
- Coding standards (Ruby Style Guide, PEP-8, etc.)
- Best practices (idiomatic code, performance)

**Testing adapters** (`{language}-testing`):
- Test framework commands (RSpec, pytest, JUnit)
- Test file templates (structure, naming)
- Mocking strategies (RSpec doubles, Mockito)
- Coverage tools (SimpleCov, coverage.py, JaCoCo)

**Research adapters** (`{language}-research`):
- Official documentation links
- Popular frameworks (Rails, Django, Spring Boot)
- Design patterns (ActiveRecord, Repository, etc.)
- Package evaluation criteria

---

## Step-by-Step Walkthrough: Adding Ruby Support

Let's add complete Ruby support with validation, testing, and research adapters.

### Step 1: Research Ruby Ecosystem (30-60 minutes)

Before writing adapters, gather information about Ruby tooling.

**Questions to answer**:

1. **What's the standard linter?**
   - Answer: RuboCop (most popular)
   - Alternatives: Reek, RubyCritic

2. **How do developers check security?**
   - Answer: Brakeman (Rails security scanner), bundler-audit (dependency scanning)

3. **What's the coding standard?**
   - Answer: Ruby Style Guide (community-driven)
   - Reference: https://rubystyle.guide/

4. **What testing frameworks exist?**
   - Answer: RSpec (BDD), Minitest (built-in), Test::Unit (older)

5. **How are mocks created?**
   - Answer: RSpec mocks/stubs, Mocha gem

6. **What's the package manager?**
   - Answer: Bundler (uses Gemfile, Gemfile.lock)

7. **Popular frameworks?**
   - Answer: Ruby on Rails (full-stack), Sinatra (micro), Hanami (full-stack), Grape (REST API)

**Document your findings** in a research doc (we'll use this for the research adapter).

### Step 2: Create Directory Structure (5 minutes)

```bash
# Navigate to skills directory
cd ~/.claude/skills/

# Create validation adapter file
touch ruby-validation.md

# Create testing adapter file
touch ruby-testing.md

# Create research adapter file
touch ruby-research.md
```

### Step 3: Create Validation Adapter (2-4 hours)

Open `ruby-validation.md` and follow this structure:

#### 3.1: Frontmatter

```yaml
---
name: ruby-validation
description: Ruby code validation adapter providing RuboCop linting, Brakeman security checks, and Ruby Style Guide compliance
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: ruby
version: 1.0
author: Your Name <your.email@example.com>
---
```

**Key fields explained**:
- `name`: Must match file name (without .md)
- `description`: One-sentence summary
- `allowed-tools`: Which Claude Code tools this adapter uses
- `adapter_type`: Always "validation" for validation adapters
- `language`: Target language (lowercase)
- `version`: Start with 1.0
- `author`: Your attribution

#### 3.2: Introduction Section

```markdown
# Ruby Validation Adapter

**Purpose**: Provides Ruby-specific code validation, security scanning, and best practices checking for the Multi-AI Framework.

**Capabilities**:
- RuboCop linting (Ruby Style Guide compliance)
- Brakeman security scanning (Rails apps)
- bundler-audit dependency vulnerability checking
- Manual security pattern detection (SQL injection, XSS, etc.)
- Ruby idiom validation

**Target Projects**:
- Ruby on Rails applications
- Sinatra applications
- Ruby gems/libraries
- Any Ruby codebase

**Detection Strategy**: This adapter is automatically loaded when:
1. `Gemfile` or `Gemfile.lock` detected
2. `.ruby-version` file present
3. `*.rb` files found in project root or `app/`, `lib/` directories
4. Explicit configuration in `.claude/adapter-config.yml`
```

#### 3.3: Linting Configuration

```markdown
## Linting Configuration

### Primary Linter: RuboCop

**Tool**: RuboCop
**Purpose**: Style and best practices linting
**Install**: `gem install rubocop` or add to Gemfile
**Config**: `.rubocop.yml` (project root)

**Command**:
```bash
# Basic linting
rubocop {file}

# With auto-correct
rubocop -a {file}

# JSON output for parsing
rubocop --format json {file}

# Check specific directories
rubocop app/ lib/ spec/
```

**Configuration priority**:
1. `.rubocop.yml` (project root)
2. `.rubocop_todo.yml` (generated exclusions)
3. RuboCop defaults (Ruby Style Guide)

**Common RuboCop cops** (rules):
- Style: Code formatting, naming conventions
- Layout: Indentation, line length, whitespace
- Metrics: Complexity, method length
- Lint: Potential errors and gotchas
- Security: Basic security issues (see Brakeman for comprehensive scanning)

### Fallback: Ruby Syntax Check

If RuboCop is not installed, fallback to basic syntax checking:

```bash
# Syntax check without executing
ruby -c {file}

# Returns 0 if syntax is valid
```

**Example output**:
```
Syntax OK
```

### Code Formatter: RuboCop Auto-Correct

RuboCop can auto-fix many style violations:

```bash
# Safe auto-correct (only style issues)
rubocop -a {file}

# Unsafe auto-correct (includes behavior changes)
rubocop -A {file}
```
```

#### 3.4: Security Patterns

```markdown
## Security Patterns

### Automated Security Scanning

#### Brakeman (Rails Security Scanner)

**Purpose**: Static analysis for Rails security vulnerabilities
**Install**: `gem install brakeman`
**When**: Automatically run if Rails detected (app/controllers/, config/routes.rb, etc.)

**Command**:
```bash
# Scan entire Rails app
brakeman

# JSON output
brakeman -f json -o brakeman_report.json

# Quiet mode (only show warnings)
brakeman -q

# Exit with error code if warnings found
brakeman --exit-on-warn
```

**Detects**:
- SQL injection
- Cross-site scripting (XSS)
- Command injection
- Mass assignment vulnerabilities
- Session manipulation
- Unsafe redirects
- File access
- Dangerous eval usage

**Example Brakeman output**:
```
== Brakeman Report ==

Application Path: /path/to/rails/app
Rails Version: 7.0.4
Brakeman Version: 5.4.0

== Warnings ==

SQL Injection:
  Confidence: High
  Class: User
  Method: search
  File: app/models/user.rb
  Line: 15
  Message: Possible SQL injection
  Code: User.where("name = '#{params[:name]}'")
```

#### bundler-audit (Dependency Vulnerability Scanner)

**Purpose**: Check gems for known security vulnerabilities
**Install**: `gem install bundler-audit`

**Command**:
```bash
# Update vulnerability database
bundler-audit update

# Scan dependencies
bundler-audit check

# JSON output
bundler-audit check --format json
```

**Detects**:
- Known CVEs in gem dependencies
- Insecure gem sources
- Outdated gems with security patches

### Manual Security Patterns

Below are security patterns checked via regex/grep when automated tools are unavailable:

#### 1. SQL Injection

**Vulnerable patterns**:
```ruby
# String interpolation in SQL
User.where("name = '#{params[:name]}'")
User.find_by_sql("SELECT * FROM users WHERE id = #{params[:id]}")

# Direct concatenation
query = "SELECT * FROM users WHERE email = '" + params[:email] + "'"
```

**Safe patterns**:
```ruby
# Parameterized queries (ActiveRecord)
User.where("name = ?", params[:name])
User.where(name: params[:name])

# Using bind parameters
User.find_by_sql(["SELECT * FROM users WHERE id = ?", params[:id]])
```

**Detection regex**:
```ruby
# Look for #{...} inside SQL strings
/(?:where|find_by_sql|execute)\s*\(\s*["'].*#\{[^}]+\}/i
```

#### 2. Cross-Site Scripting (XSS)

**Vulnerable patterns**:
```ruby
# Rendering raw HTML from user input
raw(params[:content])
html_safe(params[:html])

# Unescaped ERB
<%== @user_input %>
<%= raw(@user_content) %>
```

**Safe patterns**:
```ruby
# Auto-escaped ERB (default in Rails)
<%= @user_input %>

# Sanitized HTML
<%= sanitize(@user_html) %>

# Strip tags
<%= strip_tags(@user_input) %>
```

**Detection regex**:
```ruby
# raw() or html_safe on user input
/(?:raw|html_safe)\s*\(\s*params\[/i
```

#### 3. Command Injection

**Vulnerable patterns**:
```ruby
# Directly passing user input to shell commands
system("ls #{params[:dir]}")
`cat #{params[:file]}`
exec("rm #{params[:path]}")

# Open with pipe (shell execution)
file = open("|sort #{params[:file]}")
```

**Safe patterns**:
```ruby
# Use array syntax (no shell interpretation)
system("ls", params[:dir])

# Validate and sanitize input
safe_dir = Shellwords.escape(params[:dir])
system("ls #{safe_dir}")

# Use Ruby libraries instead of shell commands
Dir.entries(params[:dir])
```

**Detection regex**:
```ruby
# system/exec/backticks with interpolation
/(?:system|exec|`)\s*\(?\s*["'].*#\{[^}]+\}/
```

#### 4. Mass Assignment

**Vulnerable patterns**:
```ruby
# Directly using params without permit
User.create(params[:user])
@user.update_attributes(params[:user])

# No strong parameters
def user_params
  params[:user]  # Danger: all attributes permitted
end
```

**Safe patterns**:
```ruby
# Strong parameters (Rails 4+)
def user_params
  params.require(:user).permit(:name, :email)
end

User.create(user_params)
```

**Detection**:
- Check for params usage in model create/update without `.permit`
- Verify presence of strong_parameters usage

#### 5. Unsafe Deserialization

**Vulnerable patterns**:
```ruby
# Marshal with untrusted data (remote code execution!)
data = Marshal.load(params[:data])

# YAML with untrusted data
config = YAML.load(params[:config])
```

**Safe patterns**:
```ruby
# Use JSON instead
data = JSON.parse(params[:json])

# Safe YAML (if you must)
config = YAML.safe_load(params[:config], permitted_classes: [Symbol])
```

**Detection regex**:
```ruby
/Marshal\.load\s*\(\s*params\[/
/YAML\.load\s*\(\s*params\[/
```

#### 6. Hardcoded Secrets

**Vulnerable patterns**:
```ruby
# Secrets in code
DATABASE_PASSWORD = "my_secret_password"
API_KEY = "sk_live_abc123xyz"

# Credentials in version control
config.database_url = "postgres://user:password@localhost/db"
```

**Safe patterns**:
```ruby
# Use environment variables
DATABASE_PASSWORD = ENV['DATABASE_PASSWORD']
API_KEY = ENV['API_KEY']

# Rails encrypted credentials (Rails 5.2+)
database_password = Rails.application.credentials.database[:password]
```

**Detection regex**:
```ruby
# Common secret patterns
/(password|secret|key|token)\s*=\s*["'][^"']{8,}/i
```

### Security Checklist

When validating Ruby code, check for:

- [ ] No SQL injection (use parameterized queries)
- [ ] No XSS (use auto-escaping, sanitize user HTML)
- [ ] No command injection (use array syntax or sanitize)
- [ ] Strong parameters for mass assignment
- [ ] No Marshal/YAML deserialization of untrusted data
- [ ] No hardcoded secrets (use ENV or Rails credentials)
- [ ] Dependencies scanned with bundler-audit
- [ ] Brakeman scan passed (if Rails)
- [ ] Authentication and authorization in place
- [ ] CSRF protection enabled (default in Rails)
- [ ] Secure session configuration
- [ ] HTTPS enforced in production
```

#### 3.5: Coding Standards

```markdown
## Coding Standards

### Ruby Style Guide

**Reference**: https://rubystyle.guide/

**Key Rules**:

1. **Indentation**: 2 spaces (no tabs)
2. **Line Length**: 80-120 characters (configurable)
3. **Naming**:
   - Classes/Modules: PascalCase (`UserController`)
   - Methods/Variables: snake_case (`user_name`)
   - Constants: SCREAMING_SNAKE_CASE (`MAX_USERS`)
   - Predicates: end with `?` (`admin?`, `valid?`)
   - Dangerous methods: end with `!` (`save!`, `destroy!`)
4. **String Literals**: Prefer single quotes unless interpolation needed
5. **Blocks**: `do...end` for multi-line, `{...}` for single-line
6. **Methods**: Prefer implicit returns

**Example**:
```ruby
# Good
class UserController < ApplicationController
  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to @user
    else
      render :new
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email)
  end
end
```

### RuboCop Configuration

Create `.rubocop.yml` in project root:

```yaml
AllCops:
  TargetRubyVersion: 3.0
  NewCops: enable
  Exclude:
    - 'db/schema.rb'
    - 'vendor/**/*'
    - 'bin/**/*'

Style/StringLiterals:
  EnforcedStyle: single_quotes

Layout/LineLength:
  Max: 120

Metrics/MethodLength:
  Max: 15

Metrics/AbcSize:
  Max: 20
```
```

#### 3.6: Best Practices

```markdown
## Best Practices

### 1. Ruby Idioms

**Use Ruby's expressive syntax**:

```ruby
# Bad
if user.admin == true
  # ...
end

# Good
if user.admin?
  # ...
end

# Bad
array.each do |item|
  result << item.name
end

# Good
result = array.map(&:name)
```

### 2. Avoid Mutable Constants

```ruby
# Bad
USERS = []
USERS << User.new  # Mutating a constant

# Good
USERS = [].freeze
```

### 3. Use Keyword Arguments for Complex Methods

```ruby
# Bad
def create_user(name, email, role, department, active)
  # ...
end

create_user("John", "john@example.com", "admin", "IT", true)

# Good
def create_user(name:, email:, role:, department:, active: true)
  # ...
end

create_user(name: "John", email: "john@example.com", role: "admin", department: "IT")
```

### 4. Prefer Safe Navigation

```ruby
# Bad
user && user.address && user.address.city

# Good
user&.address&.city
```

### 5. Use Symbols for Hash Keys

```ruby
# Bad
user = { "name" => "John", "email" => "john@example.com" }

# Good
user = { name: "John", email: "john@example.com" }
```

### 6. Avoid Rescue in Method Definitions

```ruby
# Bad
def parse_json(json)
  JSON.parse(json)
rescue
  {}
end

# Good
def parse_json(json)
  JSON.parse(json)
rescue JSON::ParserError => e
  Rails.logger.error("JSON parsing failed: #{e.message}")
  {}
end
```
```

#### 3.7: Detection Logic

```markdown
## Detection Logic

This adapter is loaded when the code-validator agent detects a Ruby project.

### Detection Methods (in priority order)

1. **Gemfile detection**:
```bash
if [ -f "Gemfile" ] || [ -f "Gemfile.lock" ]; then
    echo "Ruby project detected via Gemfile"
    exit 0
fi
```

2. **Ruby version file**:
```bash
if [ -f ".ruby-version" ]; then
    echo "Ruby project detected via .ruby-version"
    exit 0
fi
```

3. **Ruby files in standard locations**:
```bash
if ls app/**/*.rb >/dev/null 2>&1 || ls lib/**/*.rb >/dev/null 2>&1; then
    echo "Ruby files found in app/ or lib/"
    exit 0
fi
```

4. **Rails detection** (specific framework):
```bash
if [ -f "config/application.rb" ] && grep -q "Rails::Application" config/application.rb; then
    echo "Ruby on Rails project detected"
    exit 0
fi
```

5. **Ruby files in project root**:
```bash
if ls *.rb >/dev/null 2>&1; then
    echo "Ruby files found"
    exit 0
fi
```

### Framework-Specific Detection

**Rails**:
- `config/application.rb` with `Rails::Application`
- `bin/rails` executable
- `app/`, `config/`, `db/` directory structure

**Sinatra**:
- Gem dependency on `sinatra` in Gemfile
- File containing `Sinatra::Base`

**Hanami**:
- Gem dependency on `hanami`
- `config/environment.rb`
```

#### 3.8: Output Format

```markdown
## Output Format

Validation results must be formatted as JSON:

```json
{
  "adapter": "ruby-validation",
  "version": "1.0",
  "language": "ruby",
  "framework": "Rails",
  "timestamp": "2025-11-08T12:34:56Z",
  "files_validated": ["app/models/user.rb", "app/controllers/users_controller.rb"],
  "status": "passed_with_warnings",

  "syntax": {
    "status": "passed",
    "errors": []
  },

  "linting": {
    "tool": "RuboCop",
    "version": "1.52.0",
    "config": ".rubocop.yml",
    "violations": [
      {
        "file": "app/models/user.rb",
        "line": 15,
        "column": 5,
        "severity": "warning",
        "rule": "Style/StringLiterals",
        "message": "Prefer single-quoted strings when you don't need interpolation"
      }
    ]
  },

  "security": {
    "status": "passed",
    "tools": ["Brakeman", "bundler-audit", "manual-patterns"],
    "vulnerabilities": []
  },

  "standards": {
    "compliance": "Ruby Style Guide",
    "violations": []
  },

  "best_practices": {
    "recommendations": [
      {
        "file": "app/models/user.rb",
        "line": 20,
        "message": "Consider using keyword arguments for methods with multiple parameters"
      }
    ]
  },

  "summary": {
    "total_issues": 1,
    "errors": 0,
    "warnings": 1,
    "security_score": 98,
    "passed": true
  }
}
```
```

**Save `ruby-validation.md`** - Your validation adapter is complete!

---

### Step 4: Create Testing Adapter (2-3 hours)

Open `ruby-testing.md`:

#### 4.1: Frontmatter

```yaml
---
name: ruby-testing
description: Ruby testing adapter providing RSpec/Minitest integration, test generation, and coverage analysis
allowed-tools: Read, Write, Bash, Grep, Glob
adapter_type: testing
language: ruby
version: 1.0
author: Your Name <your.email@example.com>
---
```

#### 4.2: Test Framework Integration

```markdown
# Ruby Testing Adapter

## Test Frameworks

### RSpec (Recommended)

**Purpose**: Behavior-driven development (BDD) framework
**Install**: `gem install rspec` or add to Gemfile
**Config**: `spec/spec_helper.rb`, `.rspec`

**Directory structure**:
```
spec/
├── spec_helper.rb
├── rails_helper.rb (if Rails)
├── models/
│   └── user_spec.rb
├── controllers/
│   └── users_controller_spec.rb
├── requests/
└── support/
```

**Running tests**:
```bash
# All tests
rspec

# Specific file
rspec spec/models/user_spec.rb

# Specific line
rspec spec/models/user_spec.rb:15

# With documentation format
rspec --format documentation

# With coverage
rspec --require spec_helper
```

**Test structure**:
```ruby
# spec/models/user_spec.rb
require 'rails_helper'

RSpec.describe User, type: :model do
  describe '#admin?' do
    context 'when user is an admin' do
      it 'returns true' do
        user = User.new(role: 'admin')
        expect(user.admin?).to be true
      end
    end

    context 'when user is not an admin' do
      it 'returns false' do
        user = User.new(role: 'user')
        expect(user.admin?).to be false
      end
    end
  end

  describe 'validations' do
    it { should validate_presence_of(:email) }
    it { should validate_uniqueness_of(:email) }
  end
end
```

### Minitest (Built-in)

**Purpose**: Default Ruby testing framework
**Install**: Built into Ruby (no gem needed)
**Config**: `test/test_helper.rb`

**Directory structure**:
```
test/
├── test_helper.rb
├── models/
│   └── user_test.rb
├── controllers/
└── integration/
```

**Running tests**:
```bash
# All tests
rake test

# Specific file
ruby test/models/user_test.rb

# With verbose output
rake test TESTOPTS="-v"
```

**Test structure**:
```ruby
# test/models/user_test.rb
require 'test_helper'

class UserTest < ActiveSupport::TestCase
  def test_admin_returns_true_for_admin_users
    user = User.new(role: 'admin')
    assert user.admin?
  end

  def test_admin_returns_false_for_regular_users
    user = User.new(role: 'user')
    refute user.admin?
  end

  test "email must be present" do
    user = User.new(email: nil)
    assert_not user.valid?
  end
end
```

## Test Generation Templates

### RSpec Model Test Template

```ruby
# spec/models/{model_name}_spec.rb
require 'rails_helper'

RSpec.describe {ModelName}, type: :model do
  describe 'validations' do
    # TODO: Add validation tests
  end

  describe 'associations' do
    # TODO: Add association tests
  end

  describe 'instance methods' do
    describe '#{method_name}' do
      it 'returns expected value' do
        # TODO: Add test
      end
    end
  end

  describe 'class methods' do
    describe '.{class_method_name}' do
      it 'returns expected value' do
        # TODO: Add test
      end
    end
  end
end
```

### RSpec Controller Test Template

```ruby
# spec/controllers/{controller_name}_controller_spec.rb
require 'rails_helper'

RSpec.describe {ControllerName}Controller, type: :controller do
  describe 'GET #index' do
    it 'returns a success response' do
      get :index
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new {ModelName}' do
        expect {
          post :create, params: { {model_name}: valid_attributes }
        }.to change({ModelName}, :count).by(1)
      end
    end

    context 'with invalid parameters' do
      it 'does not create a new {ModelName}' do
        expect {
          post :create, params: { {model_name}: invalid_attributes }
        }.not_to change({ModelName}, :count)
      end
    end
  end
end
```

## Mocking Strategies

### RSpec Mocks

**Double (mock object)**:
```ruby
user_double = double('User', name: 'John', admin?: true)
expect(user_double.name).to eq('John')
```

**Stub method**:
```ruby
allow(User).to receive(:find).and_return(user)
```

**Verify method call**:
```ruby
expect(User).to receive(:create).with(name: 'John')
User.create(name: 'John')
```

**Partial double** (real object with stubbed method):
```ruby
user = User.new
allow(user).to receive(:admin?).and_return(true)
```

## Coverage Tools

### SimpleCov

**Install**: Add to Gemfile: `gem 'simplecov', require: false, group: :test`

**Configuration** (`spec/spec_helper.rb` or `test/test_helper.rb`):
```ruby
require 'simplecov'
SimpleCov.start 'rails' do
  add_filter '/spec/'
  add_filter '/test/'
  add_group 'Controllers', 'app/controllers'
  add_group 'Models', 'app/models'
  add_group 'Services', 'app/services'

  minimum_coverage 90
end
```

**Output**: HTML report in `coverage/index.html`

**Command**:
```bash
# Run with coverage
COVERAGE=true rspec

# View coverage
open coverage/index.html
```
```

**Save `ruby-testing.md`** - Your testing adapter is complete!

---

### Step 5: Create Research Adapter (1-2 hours)

Open `ruby-research.md`:

```yaml
---
name: ruby-research
description: Ruby research adapter providing best practices, framework evaluation, and design patterns
allowed-tools: Read, WebFetch, Bash
adapter_type: research
language: ruby
version: 1.0
author: Your Name <your.email@example.com>
---
```

```markdown
# Ruby Research Adapter

## Official Documentation

**Ruby Language**:
- Official site: https://www.ruby-lang.org/
- Documentation: https://ruby-doc.org/
- Ruby Style Guide: https://rubystyle.guide/
- Ruby Core API: https://ruby-doc.org/core/
- Ruby Standard Library: https://ruby-doc.org/stdlib/

**Package Management**:
- RubyGems: https://rubygems.org/
- Bundler: https://bundler.io/

## Popular Frameworks

### Web Frameworks

#### Ruby on Rails
**Purpose**: Full-stack web application framework
**Homepage**: https://rubyonrails.org/
**When to use**:
- Building full-stack web applications
- Rapid prototyping (convention over configuration)
- Applications with standard CRUD operations
- MVPs and startups

**Pros**:
- Mature ecosystem with tons of gems
- Convention over configuration
- Built-in ORM (ActiveRecord), mailer, asset pipeline
- Strong community support

**Cons**:
- Can be heavyweight for small apps
- "Magic" can obscure what's happening
- Performance overhead compared to micro-frameworks

#### Sinatra
**Purpose**: Lightweight micro-framework
**Homepage**: http://sinatrarb.com/
**When to use**:
- Simple APIs
- Microservices
- Small applications
- Learning web development basics

**Pros**:
- Minimal and flexible
- Easy to learn
- Fast performance

**Cons**:
- No built-in ORM or mailer
- Manual configuration for everything
- Less structure for large apps

#### Hanami
**Purpose**: Modern full-stack framework
**Homepage**: https://hanamirb.org/
**When to use**:
- Clean architecture applications
- Microservices
- Applications requiring modularity

**Pros**:
- Clean architecture by design
- Thread-safe
- Smaller memory footprint than Rails

**Cons**:
- Smaller community
- Fewer plugins/gems
- Steeper learning curve

### API Frameworks

#### Grape
**Purpose**: REST API framework
**Homepage**: https://github.com/ruby-grape/grape
**When to use**: Building versioned REST APIs

#### JSON:API
**Purpose**: JSON API implementation
**Homepage**: https://jsonapi.org/
**When to use**: Building JSON APIs following JSON:API spec

## Design Patterns

### ActiveRecord Pattern (Rails ORM)

```ruby
class User < ApplicationRecord
  has_many :posts
  validates :email, presence: true, uniqueness: true

  def full_name
    "#{first_name} #{last_name}"
  end
end

# Usage
user = User.create(email: 'john@example.com', first_name: 'John', last_name: 'Doe')
user.posts.create(title: 'My First Post')
```

### Service Objects

```ruby
# app/services/user_registration_service.rb
class UserRegistrationService
  def initialize(params)
    @params = params
  end

  def call
    user = User.new(@params)

    if user.save
      UserMailer.welcome_email(user).deliver_later
      SlackNotifier.notify_new_user(user)
      { success: true, user: user }
    else
      { success: false, errors: user.errors }
    end
  end
end

# Usage
result = UserRegistrationService.new(params).call
```

### Repository Pattern

```ruby
class UserRepository
  def find_by_email(email)
    User.find_by(email: email)
  end

  def create(attributes)
    User.create(attributes)
  end

  def all_active
    User.where(active: true)
  end
end

# Usage
repo = UserRepository.new
user = repo.find_by_email('john@example.com')
```

## Best Practices

### 1. Ruby Idioms

- Use `map`, `select`, `reduce` instead of loops
- Prefer `&&` and `||` over `and` and `or`
- Use symbols for hash keys
- Prefer string interpolation over concatenation

### 2. Rails Conventions

- Fat models, skinny controllers
- Use concerns for shared behavior
- Background jobs for long-running tasks
- Database indexes on foreign keys and frequently queried columns

### 3. Security Best Practices

- Always use strong parameters (mass assignment protection)
- Sanitize user HTML input
- Use parameterized queries (avoid SQL injection)
- Keep dependencies up to date (bundler-audit)
- HTTPS in production
- CSRF protection enabled (default in Rails)

### 4. Performance

- Use database indexes
- Avoid N+1 queries (use `includes`, `eager_load`)
- Cache expensive operations
- Use background jobs (Sidekiq, Resque)
- Database connection pooling

### 5. Testing

- Test behavior, not implementation
- Use factories (FactoryBot) over fixtures
- Mock external dependencies
- Aim for >90% coverage
- Test edge cases and error conditions

## Package Evaluation Criteria

When evaluating Ruby gems:

1. **Maintenance**: Last commit, release frequency
2. **Community**: GitHub stars, downloads, contributors
3. **Documentation**: README, wiki, examples
4. **Tests**: Test coverage, CI setup
5. **Dependencies**: Number and quality of dependencies
6. **License**: Compatible with your project
7. **Security**: Known vulnerabilities (bundler-audit)

**Where to search**:
- RubyGems.org (official gem repository)
- The Ruby Toolbox (categorized gem directory)
- Awesome Ruby (curated list on GitHub)
```

**Save `ruby-research.md`** - Your research adapter is complete!

---

### Step 6: Test Your Adapters (1-2 hours)

Now test that your adapters work correctly.

#### 6.1: Create Test Project

```bash
# Create a simple Rails app for testing
rails new test_ruby_adapter --minimal --skip-test
cd test_ruby_adapter

# Create a simple model with intentional issues
cat > app/models/user.rb << 'EOF'
class User < ApplicationRecord
  def admin?
    # Intentional SQL injection for testing
    User.where("role = '#{self.role}'").exists?
  end

  def display_name
    # Intentional XSS vulnerability
    raw(name)
  end
end
EOF

# Add Gemfile dependencies
echo "gem 'rubocop'" >> Gemfile
echo "gem 'brakeman'" >> Gemfile
bundle install
```

#### 6.2: Initialize Framework

```bash
# Initialize Claude framework for this project
~/.claude/init-project.sh "Test Ruby Adapter" "Ruby" "Testing Ruby validation adapter"
```

#### 6.3: Test Validation Adapter

```bash
# Start Claude Code
claude-code

# In Claude, try validation:
> "Validate the User model for security issues"
```

**Expected behavior**:
1. Agent detects Ruby project (Gemfile found)
2. Loads `ruby-validation` adapter
3. Runs RuboCop (if installed)
4. Runs Brakeman (if installed)
5. Checks manual security patterns
6. Reports SQL injection and XSS vulnerabilities

**Example output**:
```
🛡️ Guardian Val: "Not on my watch!"

Loading adapter: ruby-validation

🔍 Security Analysis: app/models/user.rb

CRITICAL ISSUES FOUND:

❌ SEVERITY: CRITICAL - SQL Injection
   Line 3: User.where("role = '#{self.role}'").exists?
   Risk: SQL injection via string interpolation in query
   Fix: Use parameterized query:
     User.where("role = ?", self.role).exists?
     # Or better:
     User.where(role: self.role).exists?

❌ SEVERITY: HIGH - Cross-Site Scripting (XSS)
   Line 8: raw(name)
   Risk: Rendering unescaped user input allows XSS
   Fix: Remove raw() and use default escaping:
     name  # Auto-escaped in ERB

Security Score: 42/100 ❌ MUST FIX BEFORE COMMIT
```

#### 6.4: Test Testing Adapter

Create a test spec:

```bash
# Generate RSpec structure
rails generate rspec:install

# In Claude:
> "Generate tests for the User model using RSpec"
```

**Expected behavior**:
1. Agent detects Ruby project
2. Loads `ruby-testing` adapter
3. Detects RSpec (via `spec/spec_helper.rb`)
4. Generates test file `spec/models/user_spec.rb`
5. Includes tests for `admin?` and `display_name` methods

#### 6.5: Test Research Adapter

```bash
# In Claude:
> "Research best practices for building a REST API in Ruby"
```

**Expected behavior**:
1. Agent loads `ruby-research` adapter
2. References official Ruby/Rails docs
3. Compares frameworks (Rails API mode, Sinatra, Grape)
4. Provides design patterns (service objects, serializers)
5. Recommends security best practices

---

### Step 7: Create Demo Example (2-3 hours)

Create `examples/DEMO_RUBY_RAILS.md` showcasing your adapters.

**Structure**:
```markdown
# 🎬 Real-World Framework Demo: [Feature]

**Scenario**: [Problem description]
**Challenge**: [Why it's difficult]
**Solution**: [How framework helps]
**Duration**: ~15 minutes
**Tech Stack**: Ruby on Rails

## 🎭 Meet the Agents
[Agent personalities]

## 📋 Demo Script: The Journey
### Act 1: Discovery
[Show detection and adapter loading]

### Act 2: Research & Planning
[Professor Research uses ruby-research adapter]

### Act 3: Implementation
[Developer writes vulnerable code]

### Act 4: Fixing Issues
[Guardian Val catches issues using ruby-validation]

### Act 5: Comprehensive Testing
[Dr. Test generates tests using ruby-testing]

### Act 6: Final Review & Commit
[All agents approve]

## 🎯 Demo Highlights
[Summarize value demonstrated]

## 💡 Audience Takeaway
[Before/after comparison]
```

**See `docs/CREATING_EXAMPLES.md` for comprehensive example-writing guide.**

---

### Step 8: Submit Your Work (30 minutes)

#### 8.1: Checklist

Before submitting:

- [ ] All 3 adapters created (validation, testing, research)
- [ ] Adapters follow `ADAPTER_INTERFACE.md` spec
- [ ] Frontmatter complete with author attribution
- [ ] Detection logic tested and working
- [ ] Security patterns comprehensive (10+ vulnerabilities)
- [ ] Test framework integration verified
- [ ] Demo example created
- [ ] All adapters tested with real Ruby project
- [ ] Documentation clear and complete

#### 8.2: Create Pull Request

```bash
# Fork the repository on GitHub first

# Clone your fork
git clone https://github.com/YOUR_USERNAME/claude-multi-ai-framework.git
cd claude-multi-ai-framework

# Create feature branch
git checkout -b add-ruby-support

# Copy your adapters
cp ~/.claude/skills/ruby-*.md skills/

# Copy demo example
cp your-demo.md examples/DEMO_RUBY_RAILS.md

# Add and commit
git add skills/ruby-*.md examples/DEMO_RUBY_RAILS.md
git commit -m "feat: Add comprehensive Ruby language support

- Add ruby-validation adapter (RuboCop, Brakeman, security patterns)
- Add ruby-testing adapter (RSpec, Minitest, SimpleCov)
- Add ruby-research adapter (Rails, Sinatra, best practices)
- Add DEMO_RUBY_RAILS.md example
- Tested with Rails 7.x project"

# Push to your fork
git push origin add-ruby-support

# Create pull request on GitHub
```

**PR Description Template**:
```markdown
## Summary
Add comprehensive Ruby language support with validation, testing, and research adapters.

## What's Included
- ✅ `ruby-validation` adapter (500+ lines)
  - RuboCop linting
  - Brakeman security scanning
  - 15 manual security patterns
  - Rails/Sinatra framework detection
- ✅ `ruby-testing` adapter (400+ lines)
  - RSpec and Minitest integration
  - Test generation templates
  - SimpleCov coverage analysis
- ✅ `ruby-research` adapter (300+ lines)
  - Framework comparison (Rails, Sinatra, Hanami)
  - Design patterns (ActiveRecord, Service Objects)
  - Best practices documentation
- ✅ Demo example: DEMO_RUBY_RAILS.md

## Testing
Tested with:
- Ruby 3.2.0
- Rails 7.0.4
- RuboCop 1.52.0
- Brakeman 5.4.0
- RSpec 3.12.0

## Checklist
- [x] All adapters follow ADAPTER_INTERFACE.md spec
- [x] Detection logic tested
- [x] Security patterns comprehensive
- [x] Demo example included
- [x] Tested with real Rails project
```

---

## Adapter Types Deep Dive

### Validation Adapter Architecture

**Purpose**: Catch bugs, vulnerabilities, and style violations before they ship

**Components**:
1. **Linter integration**: Run language-specific linters (RuboCop, pylint, etc.)
2. **Security scanning**: Automated tools (Brakeman, Bandit, etc.) + manual patterns
3. **Standards compliance**: Check coding standards (Ruby Style Guide, PEP-8, etc.)
4. **Best practices**: Language idioms, performance anti-patterns
5. **Detection**: Identify project language and framework
6. **Output formatting**: Structured JSON for agent consumption

**Flow**:
```
1. code-validator agent invoked
2. Detect language (Gemfile → Ruby)
3. Load Skill("ruby-validation")
4. Run linter (RuboCop)
5. Run security scanner (Brakeman)
6. Check manual patterns (regex for SQL injection, etc.)
7. Format results as JSON
8. Return to agent
9. Agent blocks commit if critical issues found
```

### Testing Adapter Architecture

**Purpose**: Generate comprehensive test suites and ensure code quality

**Components**:
1. **Framework detection**: Identify test framework (RSpec, pytest, JUnit)
2. **Test templates**: Provide structure for test files
3. **Mocking patterns**: Language-specific mocking strategies
4. **Coverage integration**: Measure test coverage
5. **Test execution**: Run tests and parse results
6. **Generation logic**: Create tests from source code

**Flow**:
```
1. test-implementer agent invoked
2. Detect language and test framework
3. Load Skill("ruby-testing")
4. Analyze source code (User model)
5. Generate test file (user_spec.rb)
6. Use templates from adapter
7. Run tests (rspec)
8. Check coverage (SimpleCov)
9. Report results
```

### Research Adapter Architecture

**Purpose**: Provide context, best practices, and framework recommendations

**Components**:
1. **Official docs**: Links to language/framework documentation
2. **Framework catalog**: Popular frameworks with use cases
3. **Design patterns**: Language-specific patterns (ActiveRecord, Service Objects, etc.)
4. **Best practices**: Community-accepted practices
5. **Package evaluation**: How to assess gems/packages
6. **Comparison matrix**: Framework A vs B vs C

**Flow**:
```
1. research-specialist agent invoked
2. Detect language
3. Load Skill("ruby-research")
4. Parse user query ("best API framework")
5. Reference adapter's framework catalog
6. Compare options (Rails API mode vs Grape vs Sinatra)
7. Provide recommendation with rationale
8. Link to official docs
```

---

## Testing Your Adapters

### Unit Testing Adapters

**What to test**:
1. Detection logic (does it detect Ruby projects?)
2. Linter execution (does RuboCop run correctly?)
3. Security pattern matching (does it catch SQL injection?)
4. Output formatting (is JSON valid?)
5. Fallback behavior (what if RuboCop is missing?)

**Example test script**:

```bash
#!/bin/bash
# test-ruby-adapter.sh

echo "Testing Ruby adapter..."

# Test 1: Detection
echo "Test 1: Detection"
cd test_rails_app
if claude-code-detect | grep -q "ruby-validation"; then
    echo "✅ Detection passed"
else
    echo "❌ Detection failed"
    exit 1
fi

# Test 2: Linting
echo "Test 2: Linting"
if rubocop --version >/dev/null 2>&1; then
    echo "✅ RuboCop installed"
else
    echo "⚠️ RuboCop not found (using fallback)"
fi

# Test 3: Security pattern detection
echo "Test 3: Security patterns"
# Create file with SQL injection
cat > temp_vuln.rb << 'EOF'
class User
  def find_user
    User.where("name = '#{params[:name]}'")
  end
end
EOF

# Run validation
if claude-code validate temp_vuln.rb | grep -q "SQL injection"; then
    echo "✅ SQL injection detected"
else
    echo "❌ SQL injection missed"
    exit 1
fi

rm temp_vuln.rb

echo "All tests passed!"
```

### Integration Testing

**Test with real projects**:
1. Clone popular Ruby projects (e.g., Discourse, GitLab)
2. Run validation adapter
3. Verify it catches known issues
4. Check that it doesn't false positive

**Test scenarios**:
- Rails app with security vulnerabilities
- Sinatra microservice
- Ruby gem library (no framework)
- Mixed Rails app (API + frontend)

### Regression Testing

**Maintain test suite**:
```
tests/
├── fixtures/
│   ├── ruby/
│   │   ├── valid_code.rb
│   │   ├── sql_injection.rb
│   │   ├── xss_vulnerability.rb
│   │   └── style_violations.rb
├── expected_outputs/
│   └── ruby_validation_output.json
└── run_tests.sh
```

**Automated testing**:
```bash
# run_tests.sh
for fixture in tests/fixtures/ruby/*.rb; do
    output=$(claude-code validate "$fixture")
    expected=$(cat "tests/expected_outputs/$(basename "$fixture" .rb).json")

    if [ "$output" == "$expected" ]; then
        echo "✅ $(basename "$fixture") passed"
    else
        echo "❌ $(basename "$fixture") failed"
        echo "Expected: $expected"
        echo "Got: $output"
        exit 1
    fi
done
```

---

## Integration with Agents

### How Agents Load Adapters

**Example: code-validator agent**

```markdown
# agents/code-validator.md

## Step 1: Detect Project Language

Use hybrid detection:

1. Check `.claude/adapter-config.yml` for explicit language
2. Parse `claude.md` for "Tech Stack: Ruby" line
3. Look for language markers:
   - Ruby: Gemfile, .ruby-version, *.rb files
   - Python: requirements.txt, setup.py, *.py files
   - Java: pom.xml, build.gradle, *.java files

## Step 2: Load Language Adapter

Once language detected, load validation adapter:

```bash
# If Ruby detected
Skill("ruby-validation")
```

This loads `~/.claude/skills/ruby-validation.md` content into agent context.

## Step 3: Execute Using Adapter Knowledge

Agent now knows:
- Linter: RuboCop
- Command: `rubocop --format json {file}`
- Security patterns: SQL injection, XSS, etc.
- Standards: Ruby Style Guide

Execute validation:

```bash
# Run RuboCop
rubocop --format json app/models/user.rb > rubocop_output.json

# Run Brakeman (if Rails)
brakeman -f json -o brakeman_output.json

# Check manual patterns
grep -E "(where|find_by_sql).*#\{" app/**/*.rb
```

## Step 4: Format Results

Parse linter/scanner output and format per adapter spec (JSON).

## Step 5: Report to User

Show security score, vulnerabilities, and recommended fixes.
```

### Agent Configuration

**Specify minimum adapter version**:

```yaml
# agents/code-validator.md frontmatter
required-adapters:
  validation: "1.0"  # Minimum version
```

**Graceful fallback**:
```markdown
If adapter not found:
1. Warn user: "No validation adapter for [language]. Using generic validation."
2. Run basic checks (syntax only)
3. Suggest: "Create adapter following docs/ADDING_LANGUAGE_SUPPORT.md"
```

---

## Best Practices

### 1. Comprehensive Security Patterns

**Minimum**: 10-15 security patterns
**Recommended**: 20-30 patterns
**Ideal**: 50+ patterns

**Categories to cover**:
- Injection (SQL, command, LDAP, XXE)
- XSS (reflected, stored, DOM)
- Authentication (weak passwords, session fixation)
- Authorization (missing checks, IDOR)
- Cryptography (weak algorithms, hardcoded secrets)
- Deserialization (unsafe YAML/Marshal)
- File upload (unrestricted file upload)
- SSRF (server-side request forgery)

### 2. Detection Logic Priority

**Order** (highest to lowest priority):
1. Explicit config (`.claude/adapter-config.yml`)
2. Context file (`claude.md` Tech Stack section)
3. Package manager files (Gemfile, requirements.txt, package.json)
4. Source files (*.rb, *.py, *.js)
5. Framework markers (config/application.rb for Rails)

**Rationale**: User intent > project structure > file existence

### 3. Fallback Strategies

**Always provide fallback**:
- Primary: RuboCop (advanced linting)
- Fallback: `ruby -c` (basic syntax check)

**Why**: Not all users have all tools installed. Graceful degradation ensures adapters always provide some value.

### 4. Framework Detection

**Detect frameworks to provide specialized validation**:

```ruby
# Ruby example
if File.exist?('config/application.rb') && File.read('config/application.rb').include?('Rails::Application')
  framework = 'Rails'
  # Use Rails-specific security patterns (mass assignment, etc.)
elsif File.exist?('Gemfile') && File.read('Gemfile').include?('sinatra')
  framework = 'Sinatra'
  # Use Sinatra-specific patterns
end
```

**Benefits**:
- More targeted security checks
- Framework-specific best practices
- Better error messages

### 5. Output Consistency

**Always use JSON for structured output**:
```json
{
  "adapter": "...",
  "version": "...",
  "language": "...",
  "status": "passed|passed_with_warnings|failed",
  "summary": { "total_issues": 0, "errors": 0, "warnings": 0 }
}
```

**Why**: Agents parse JSON programmatically. Human-readable text can be in `message` fields.

### 6. Documentation

**Every adapter must document**:
- Purpose and capabilities
- Tool requirements (with installation instructions)
- Detection logic
- Security patterns (with examples)
- Output format
- Usage examples

**Rationale**: Users need to understand what adapter does and how to use it.

### 7. Versioning

**Use semantic versioning**:
- **1.0**: Initial release
- **1.1**: Add new security patterns (backward compatible)
- **2.0**: Change output format (breaking change)

**Document breaking changes** in adapter frontmatter.

---

## Common Mistakes

### Mistake 1: Language-Specific Code in Generic Agents

**Wrong**:
```markdown
# agents/code-validator.md
Run phpcs --standard=PSR12 {file}
```

**Right**:
```markdown
# agents/code-validator.md
Load adapter: Skill("{language}-validation")
Run {linter-command} {file}  # Provided by adapter
```

**Why**: Generic agents should work with all languages. Language-specific commands belong in adapters.

### Mistake 2: Hardcoding Tool Paths

**Wrong**:
```bash
/usr/local/bin/rubocop {file}
```

**Right**:
```bash
rubocop {file}  # Use system PATH
```

**Why**: Tool locations vary across systems. Rely on PATH.

### Mistake 3: Insufficient Security Patterns

**Wrong**: Only 3-5 security patterns

**Right**: 15+ patterns covering OWASP Top 10

**Why**: Security is a primary value proposition. Comprehensive patterns catch more vulnerabilities.

### Mistake 4: No Fallback Behavior

**Wrong**:
```bash
rubocop {file}
# Fails if RuboCop not installed
```

**Right**:
```bash
if command -v rubocop >/dev/null 2>&1; then
    rubocop {file}
else
    echo "RuboCop not found. Install: gem install rubocop"
    echo "Using fallback: ruby -c {file}"
    ruby -c {file}
fi
```

**Why**: Graceful degradation ensures adapter always provides value.

### Mistake 5: Vague Error Messages

**Wrong**:
```
Error: Validation failed
```

**Right**:
```
❌ SEVERITY: CRITICAL - SQL Injection
   Line 15: User.where("name = '#{params[:name]}'")
   Risk: SQL injection via string interpolation
   Fix: Use parameterized query: User.where("name = ?", params[:name])
```

**Why**: Specific, actionable error messages help developers fix issues quickly.

### Mistake 6: Forgetting Detection Logic

**Wrong**: Adapter has no detection section

**Right**: Adapter documents how it's detected:
```markdown
## Detection Logic
This adapter loads when:
- Gemfile present
- .ruby-version file exists
- *.rb files found
```

**Why**: Users need to know when adapter will be used.

### Mistake 7: No Examples

**Wrong**: Adapter describes patterns abstractly

**Right**: Adapter shows vulnerable code + secure code side-by-side

**Why**: Examples are educational and demonstrate value.

---

## Submission Checklist

### Pre-Submission

- [ ] **Read all documentation**
  - [ ] ADAPTER_INTERFACE.md
  - [ ] ADAPTER_EXAMPLES.md
  - [ ] This guide (ADDING_LANGUAGE_SUPPORT.md)
  - [ ] CREATING_EXAMPLES.md

- [ ] **Create all adapters**
  - [ ] Validation adapter (`{language}-validation.md`)
  - [ ] Testing adapter (`{language}-testing.md`)
  - [ ] Research adapter (`{language}-research.md`)

- [ ] **Implement required sections**
  - [ ] Frontmatter (name, version, author, etc.)
  - [ ] Introduction
  - [ ] Linting/testing configuration
  - [ ] Security patterns (validation) or test templates (testing)
  - [ ] Detection logic
  - [ ] Best practices
  - [ ] Output format

- [ ] **Test thoroughly**
  - [ ] Detection works (adapter loads for language)
  - [ ] Linter runs successfully
  - [ ] Security patterns catch vulnerabilities
  - [ ] Test generation works (testing adapter)
  - [ ] Research provides accurate info (research adapter)
  - [ ] Tested with real project (Rails, Django, etc.)

- [ ] **Create demo example**
  - [ ] Follow CREATING_EXAMPLES.md guide
  - [ ] Show agent orchestration
  - [ ] Demonstrate security value
  - [ ] Include before/after code
  - [ ] Quantify improvements

- [ ] **Documentation complete**
  - [ ] All sections filled in
  - [ ] No TODOs or placeholders
  - [ ] Examples are concrete
  - [ ] Links work
  - [ ] Markdown formatting correct

### Submission

- [ ] **Fork repository**
- [ ] **Create feature branch** (`add-{language}-support`)
- [ ] **Copy adapters** to `skills/` directory
- [ ] **Copy demo** to `examples/` directory
- [ ] **Update SUPPORTED_LANGUAGES.md** (mark language as complete)
- [ ] **Commit with descriptive message**
- [ ] **Push to your fork**
- [ ] **Create pull request** with template
- [ ] **Respond to review feedback**

### Post-Submission

- [ ] **Monitor PR** for questions/feedback
- [ ] **Make requested changes** promptly
- [ ] **Update adapters** based on review
- [ ] **Celebrate** when merged! 🎉

---

## Advanced Topics

### Multi-Framework Detection

**Problem**: Language has multiple popular frameworks (Rails, Sinatra, Hanami)

**Solution**: Detect framework and adjust patterns

```bash
# ruby-validation.md

## Framework Detection

if [ -f "config/application.rb" ]; then
    if grep -q "Rails::Application" config/application.rb; then
        export FRAMEWORK="Rails"
        # Use Rails-specific security patterns
        # Run Brakeman
    fi
elif grep -q "sinatra" Gemfile; then
    export FRAMEWORK="Sinatra"
    # Use Sinatra-specific patterns
    # Skip Brakeman (Rails-only)
elif grep -q "hanami" Gemfile; then
    export FRAMEWORK="Hanami"
    # Use Hanami-specific patterns
fi

echo "Framework detected: $FRAMEWORK"
```

### Custom Adapter Configuration

**Allow users to override adapter defaults**:

```yaml
# .claude/adapter-config.yml
ruby:
  linter:
    tool: standard  # Override default (RuboCop)
    command: standardrb {file}

  security:
    skip_brakeman: false
    additional_patterns:
      - name: custom_vulnerability
        pattern: 'MyDangerousMethod\('
        severity: high
```

**Adapter reads config**:
```bash
# Check for custom linter
if [ -f ".claude/adapter-config.yml" ]; then
    LINTER=$(yq eval '.ruby.linter.tool' .claude/adapter-config.yml)
else
    LINTER="rubocop"  # Default
fi

# Run linter
$LINTER {file}
```

### Polyglot Projects

**Problem**: Project uses multiple languages (Ruby backend, JavaScript frontend)

**Solution**: Multi-adapter loading

```markdown
# code-validator detects:
- Ruby files in app/ → Load ruby-validation
- JavaScript files in assets/ → Load javascript-validation

# Validate both:
ruby-validation: app/models/user.rb
javascript-validation: assets/javascripts/app.js

# Aggregate results
```

### Performance Optimization

**Cache linter results**:

```bash
# Check file modification time
FILE_MTIME=$(stat -f "%m" {file})
CACHE_FILE=".cache/validation/$(md5 {file}).json"

if [ -f "$CACHE_FILE" ]; then
    CACHE_MTIME=$(stat -f "%m" "$CACHE_FILE")

    if [ $FILE_MTIME -le $CACHE_MTIME ]; then
        # File unchanged, use cache
        cat "$CACHE_FILE"
        exit 0
    fi
fi

# Run validation
rubocop --format json {file} > "$CACHE_FILE"
cat "$CACHE_FILE"
```

**Parallel validation**:

```bash
# Validate multiple files in parallel
for file in app/models/*.rb; do
    rubocop --format json "$file" > "rubocop_$(basename "$file").json" &
done

wait  # Wait for all background jobs

# Aggregate results
jq -s 'add' rubocop_*.json > rubocop_combined.json
```

### Incremental Adoption

**Support gradual rollout**:

```yaml
# .claude/adapter-config.yml
ruby:
  validation:
    strict_mode: false  # Warn only, don't block commits
    ignored_patterns:
      - Style/StringLiterals  # Ignore during migration
```

**Adapter behavior**:
```bash
if [ "$STRICT_MODE" == "false" ]; then
    # Show warnings but don't exit with error
    rubocop {file} || true
else
    # Block on any violations
    rubocop {file}
fi
```

---

## Summary

**You've learned**:
1. How the adapter pattern works
2. Step-by-step walkthrough adding Ruby support
3. Validation, testing, and research adapter creation
4. Testing and integration strategies
5. Best practices and common mistakes
6. Submission checklist

**Next steps**:
1. Choose your language (Python, Java, TypeScript, Go, Rust, etc.)
2. Follow the walkthrough, substituting your language's tools
3. Test thoroughly with real projects
4. Create demo example
5. Submit PR and contribute to the framework!

**Resources**:
- Adapter interface: `adapters/ADAPTER_INTERFACE.md`
- Multi-language examples: `adapters/ADAPTER_EXAMPLES.md`
- PHP reference: `skills/php-validation.md`
- Example creation: `docs/CREATING_EXAMPLES.md`
- Supported languages: `docs/SUPPORTED_LANGUAGES.md`

---

**Thank you for contributing to the Multi-AI Framework! Your work enables thousands of developers to automate security, testing, and best practices in their language of choice.**
