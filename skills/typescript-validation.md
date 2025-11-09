---
name: typescript-validation
description: TypeScript/React code validation adapter providing ESLint Airbnb rules, TypeScript strict mode, React hooks, and accessibility checks
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: typescript
version: 1.0
---

# TypeScript Validation Adapter

## Purpose

This adapter provides TypeScript and React-specific validation knowledge for the generic `code-validator` agent. It implements comprehensive linting, security scanning, TypeScript strict mode checking, React hooks pattern validation, and accessibility (a11y) best practices for TypeScript/React codebases.

## Adapter Type

**Type**: `validation`
**Language**: `typescript`
**Version**: `1.0`

## Capabilities

### 1. Linting

**Primary Tool**: ESLint with TypeScript and React plugins

```yaml
linter:
  tool: eslint
  config_file: .eslintrc.json|.eslintrc.js|.eslintrc.yml|eslint.config.js
  command: eslint --ext .ts,.tsx {file}
  plugins:
    - "@typescript-eslint/eslint-plugin"
    - "eslint-plugin-react"
    - "eslint-plugin-react-hooks"
    - "eslint-plugin-jsx-a11y"
  extends:
    - "airbnb"
    - "airbnb-typescript"
    - "plugin:@typescript-eslint/recommended"
    - "plugin:react/recommended"
    - "plugin:react-hooks/recommended"
  fallback: tsc --noEmit {file}  # Type check if eslint unavailable
```

**Installation Check**:
```bash
command -v eslint >/dev/null 2>&1
# If not found: npm install -D eslint @typescript-eslint/parser @typescript-eslint/eslint-plugin
```

**Standards Supported**:
- Airbnb TypeScript Style Guide (default)
- TypeScript strict mode compliance
- React best practices
- React Hooks rules
- Accessibility (a11y) standards

**Linting Procedure**:
1. Check for local eslint: `./node_modules/.bin/eslint`
2. Check for global eslint: `eslint`
3. Fallback to TypeScript compiler: `tsc --noEmit`
4. Parse output and report violations

### 2. TypeScript Strict Mode Compliance

**Strict Mode Checks**:

```yaml
typescript_strict:
  compiler_options:
    - strict: true
    - noImplicitAny: true
    - strictNullChecks: true
    - strictFunctionTypes: true
    - strictBindCallApply: true
    - strictPropertyInitialization: true
    - noImplicitThis: true
    - alwaysStrict: true
    - noUnusedLocals: true
    - noUnusedParameters: true
    - noImplicitReturns: true
    - noFallthroughCasesInSwitch: true
```

**Type Safety Patterns**:

```typescript
// BAD: Implicit any
function processData(data) {  // Error: Parameter 'data' implicitly has an 'any' type
  return data.value;
}

// GOOD: Explicit types
function processData(data: { value: string }): string {
  return data.value;
}

// BAD: Null/undefined not handled
function getLength(str: string | null) {
  return str.length;  // Error: Object is possibly 'null'
}

// GOOD: Null check
function getLength(str: string | null): number {
  return str?.length ?? 0;
}

// BAD: Type assertion without validation
const elem = document.getElementById('myId') as HTMLInputElement;
elem.value = 'test';  // Unsafe if element doesn't exist

// GOOD: Type guard
const elem = document.getElementById('myId');
if (elem instanceof HTMLInputElement) {
  elem.value = 'test';
}
```

### 3. React Hooks Patterns

**Hooks Rules**:

```yaml
react_hooks:
  rules:
    - rules-of-hooks: error  # Only call hooks at top level
    - exhaustive-deps: warn  # Include all dependencies in useEffect
  patterns:
    - no_conditional_hooks
    - no_hooks_in_loops
    - proper_dependency_arrays
    - custom_hooks_prefix_use
```

**React Hooks Validation**:

```typescript
// BAD: Conditional hook
function Component({ condition }: { condition: boolean }) {
  if (condition) {
    useState(0);  // Error: Hooks must be called unconditionally
  }
}

// GOOD: Unconditional hook
function Component({ condition }: { condition: boolean }) {
  const [value, setValue] = useState(0);
  if (condition) {
    setValue(1);
  }
}

// BAD: Missing dependencies
function Component({ userId }: { userId: string }) {
  useEffect(() => {
    fetchUser(userId);
  }, []);  // Warning: userId should be in dependency array
}

// GOOD: Complete dependencies
function Component({ userId }: { userId: string }) {
  useEffect(() => {
    fetchUser(userId);
  }, [userId]);
}

// BAD: Custom hook without 'use' prefix
function getData() {  // Should be 'useData'
  const [data, setData] = useState(null);
  return data;
}

// GOOD: Custom hook with 'use' prefix
function useData() {
  const [data, setData] = useState(null);
  return data;
}
```

### 4. Accessibility (a11y) Best Practices

**A11y Checks**:

```yaml
accessibility:
  rules:
    - alt-text: error  # Images must have alt text
    - anchor-is-valid: error  # Links must have valid href
    - aria-props: error  # Valid ARIA properties
    - aria-role: error  # Valid ARIA roles
    - click-events-have-key-events: warn  # Keyboard accessibility
    - interactive-supports-focus: warn  # Interactive elements focusable
    - label-has-associated-control: error  # Form labels
    - no-autofocus: warn  # Avoid autofocus
    - role-has-required-aria-props: error  # Complete ARIA
```

**A11y Patterns**:

```typescript
// BAD: Missing alt text
<img src="photo.jpg" />

// GOOD: Alt text provided
<img src="photo.jpg" alt="User profile photo" />

// BAD: onClick without keyboard support
<div onClick={handleClick}>Click me</div>

// GOOD: Proper button with implicit keyboard support
<button onClick={handleClick}>Click me</button>

// GOOD: If must use div, add keyboard handler
<div 
  role="button"
  tabIndex={0}
  onClick={handleClick}
  onKeyDown={(e) => e.key === 'Enter' && handleClick()}
>
  Click me
</div>

// BAD: Input without label
<input type="text" />

// GOOD: Input with associated label
<label htmlFor="name">Name</label>
<input type="text" id="name" />

// GOOD: Self-contained label
<label>
  Name
  <input type="text" />
</label>

// BAD: Button without accessible text
<button aria-label="">
  <Icon />
</button>

// GOOD: Button with aria-label
<button aria-label="Close dialog">
  <Icon />
</button>
```

### 5. Security Scanning

**Security Tools**:

```yaml
security:
  tools:
    - name: eslint-plugin-security
      purpose: Detect security vulnerabilities
      command: eslint --plugin security {file}

    - name: npm-audit
      purpose: Check dependencies for vulnerabilities
      command: npm audit

    - name: manual-patterns
      purpose: Pattern matching for common vulnerabilities
      patterns:
        - xss
        - injection
        - eval_usage
        - unsafe_html
        - hardcoded_secrets
```

**Security Vulnerability Patterns**:

#### XSS (Cross-Site Scripting)
```typescript
// VULNERABLE: dangerouslySetInnerHTML
<div dangerouslySetInnerHTML={{ __html: userInput }} />

// SAFE: Escaped by default
<div>{userInput}</div>

// SAFE: Sanitized HTML
import DOMPurify from 'dompurify';
<div dangerouslySetInnerHTML={{ __html: DOMPurify.sanitize(userInput) }} />
```

#### Code Injection
```typescript
// VULNERABLE: eval usage
eval(userInput);
new Function(userInput)();

// VULNERABLE: Dynamic script execution
const script = document.createElement('script');
script.src = userProvidedUrl;  // Dangerous

// SAFE: No eval, use proper parsing
const data = JSON.parse(userInput);  // Safe if input is JSON
```

#### Hardcoded Secrets
```typescript
// VULNERABLE:
const API_KEY = 'sk_live_abc123';
const password = 'admin123';

// SAFE: Use environment variables
const API_KEY = process.env.REACT_APP_API_KEY;
const API_URL = import.meta.env.VITE_API_URL;
```

#### Unsafe Refs
```typescript
// VULNERABLE: Direct DOM manipulation
const inputRef = useRef<HTMLInputElement>(null);
inputRef.current!.value = userInput;  // XSS if userInput is HTML

// SAFE: Use controlled components
const [value, setValue] = useState('');
<input value={value} onChange={e => setValue(e.target.value)} />
```

### 6. React Best Practices

**Best Practices Checks**:

```yaml
react_best_practices:
  component_patterns:
    - prefer_function_components
    - use_typescript_props_interface
    - proper_key_props_in_lists
    - avoid_array_index_as_key
    - memo_expensive_components
    
  state_management:
    - no_direct_state_mutation
    - prefer_reducer_for_complex_state
    - proper_context_usage
    
  performance:
    - avoid_inline_functions_in_jsx
    - use_callback_for_event_handlers
    - use_memo_for_expensive_calculations
    
  props:
    - destructure_props
    - default_props_or_optional
    - proper_prop_types
```

**React Patterns**:

```typescript
// BAD: Class component without types
class MyComponent extends React.Component {
  render() {
    return <div>{this.props.name}</div>;
  }
}

// GOOD: Function component with TypeScript
interface MyComponentProps {
  name: string;
  age?: number;
}

const MyComponent: React.FC<MyComponentProps> = ({ name, age = 0 }) => {
  return <div>{name} is {age} years old</div>;
};

// BAD: Array index as key
{items.map((item, index) => <Item key={index} data={item} />)}

// GOOD: Unique ID as key
{items.map(item => <Item key={item.id} data={item} />)}

// BAD: Direct state mutation
const [items, setItems] = useState([1, 2, 3]);
items.push(4);  // Mutation!
setItems(items);

// GOOD: Immutable update
setItems([...items, 4]);

// BAD: Inline function creation
<button onClick={() => handleClick(id)}>Click</button>

// GOOD: useCallback
const handleClickMemo = useCallback(() => handleClick(id), [id]);
<button onClick={handleClickMemo}>Click</button>

// BAD: Missing React.memo for expensive component
const ExpensiveComponent = ({ data }) => {
  // Expensive computation
  const result = complexCalculation(data);
  return <div>{result}</div>;
};

// GOOD: Memoized component
const ExpensiveComponent = React.memo(({ data }: { data: Data }) => {
  const result = useMemo(() => complexCalculation(data), [data]);
  return <div>{result}</div>;
});
```

### 7. TypeScript Interface/Type Best Practices

```typescript
// BAD: Using 'any'
function process(data: any) {
  return data.value;
}

// GOOD: Proper types
interface Data {
  value: string;
}
function process(data: Data): string {
  return data.value;
}

// BAD: Type assertion without validation
const result = apiResponse as User;

// GOOD: Type guard
function isUser(obj: unknown): obj is User {
  return typeof obj === 'object' && obj !== null && 'id' in obj;
}
if (isUser(apiResponse)) {
  const result = apiResponse;
}

// GOOD: Use generics for reusable types
interface ApiResponse<T> {
  data: T;
  error?: string;
}

// GOOD: Use utility types
type PartialUser = Partial<User>;
type ReadonlyUser = Readonly<User>;
type UserKeys = keyof User;
type UserName = Pick<User, 'firstName' | 'lastName'>;
```

## Detection Strategy

### 1. Explicit Configuration
```yaml
# .claude/adapter-config.yml
language: typescript
validation_adapter: typescript-validation
```

### 2. Context File Detection
```markdown
## Tech Stack
- **Language**: TypeScript
- **Framework**: React|Next.js|Vue
```

### 3. Project File Detection
Check for:
- `package.json` with TypeScript dependencies
- `tsconfig.json`
- `*.ts`, `*.tsx` files
- React: `react` in package.json

### 4. Auto-Detection Code
```bash
# Check for TypeScript project
if [ -f "tsconfig.json" ]; then
    echo "TypeScript project detected via tsconfig.json"
    exit 0
fi

# Check for package.json with TypeScript
if [ -f "package.json" ] && grep -q "typescript" package.json; then
    echo "TypeScript project detected via package.json"
    exit 0
fi

# Check for TypeScript files
if ls *.ts >/dev/null 2>&1 || ls src/*.tsx >/dev/null 2>&1; then
    echo "TypeScript project detected via .ts/.tsx files"
    exit 0
fi
```

## Tool Requirements

### Required Tools

1. **Node.js** (required)
   - Check: `node -v`
   - Install: https://nodejs.org/

2. **npm/yarn/pnpm** (required)
   - Check: `npm -v`

3. **TypeScript** (required)
   - Check: `tsc -v`
   - Install: `npm install -D typescript`

### Recommended Tools

4. **ESLint** (recommended)
   - Check: `eslint -v`
   - Install: `npm install -D eslint`

5. **TypeScript ESLint** (recommended)
   - Install: `npm install -D @typescript-eslint/parser @typescript-eslint/eslint-plugin`

6. **React ESLint plugins** (for React projects)
   - Install: `npm install -D eslint-plugin-react eslint-plugin-react-hooks eslint-plugin-jsx-a11y`

7. **Airbnb config** (optional)
   - Install: `npm install -D eslint-config-airbnb-typescript`

## Configuration

### ESLint Configuration Example

```json
{
  "extends": [
    "airbnb",
    "airbnb-typescript",
    "plugin:@typescript-eslint/recommended",
    "plugin:react/recommended",
    "plugin:react-hooks/recommended",
    "plugin:jsx-a11y/recommended"
  ],
  "parser": "@typescript-eslint/parser",
  "parserOptions": {
    "project": "./tsconfig.json"
  },
  "plugins": [
    "@typescript-eslint",
    "react",
    "react-hooks",
    "jsx-a11y"
  ],
  "rules": {
    "@typescript-eslint/explicit-module-boundary-types": "error",
    "@typescript-eslint/no-explicit-any": "error",
    "@typescript-eslint/no-unused-vars": "error",
    "react-hooks/rules-of-hooks": "error",
    "react-hooks/exhaustive-deps": "warn",
    "jsx-a11y/alt-text": "error"
  }
}
```

### TypeScript Configuration

```json
{
  "compilerOptions": {
    "strict": true,
    "noImplicitAny": true,
    "strictNullChecks": true,
    "strictFunctionTypes": true,
    "strictBindCallApply": true,
    "strictPropertyInitialization": true,
    "noImplicitThis": true,
    "alwaysStrict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noImplicitReturns": true,
    "noFallthroughCasesInSwitch": true
  }
}
```

## Validation Workflow

```
1. Pre-flight Checks
   ├─> Detect TypeScript/React
   ├─> Check tool availability
   └─> Load tsconfig.json

2. Type Checking
   ├─> Run: tsc --noEmit
   └─> Report type errors

3. Linting
   ├─> Run: eslint --ext .ts,.tsx {file}
   ├─> Check Airbnb rules
   ├─> Check TypeScript rules
   ├─> Check React rules
   ├─> Check React Hooks rules
   ├─> Check a11y rules
   └─> Report violations

4. Security Scanning
   ├─> Pattern match vulnerabilities
   ├─> Check for eval usage
   ├─> Check for XSS risks
   └─> Check for hardcoded secrets

5. Best Practices
   ├─> Verify strict mode compliance
   ├─> Check React patterns
   ├─> Validate hooks usage
   ├─> Check accessibility
   └─> Report recommendations

6. Generate Report
   ├─> Aggregate findings
   ├─> Calculate severity
   ├─> Provide fixes
   └─> Output JSON
```

## Output Format

```json
{
  "adapter": "typescript-validation",
  "version": "1.0",
  "language": "typescript",
  "framework": "react",
  "timestamp": "2025-11-09T00:00:00Z",
  "files_validated": ["src/components/Button.tsx"],
  "status": "passed",
  
  "type_checking": {
    "status": "passed",
    "errors": [],
    "strict_mode": true
  },
  
  "linting": {
    "tool": "eslint",
    "config": "airbnb-typescript",
    "violations": []
  },
  
  "react_hooks": {
    "status": "passed",
    "violations": []
  },
  
  "accessibility": {
    "status": "passed",
    "violations": []
  },
  
  "security": {
    "status": "passed",
    "vulnerabilities": []
  },
  
  "summary": {
    "total_issues": 0,
    "errors": 0,
    "warnings": 0,
    "passed": true,
    "validation_score": 100
  }
}
```

## Testing the Adapter

```bash
# Validate single file
eslint src/components/Button.tsx

# Type check
tsc --noEmit src/components/Button.tsx

# Full validation
npm run lint && npm run type-check
```

---

**This adapter transforms the generic code-validator into a TypeScript/React-aware validation expert.**
