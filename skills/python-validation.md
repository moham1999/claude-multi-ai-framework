---
name: python-validation
description: Python code validation adapter providing PEP-8 linting, security checks, and best practices validation
allowed-tools: Read, Bash, Grep, Glob
adapter_type: validation
language: python
version: 1.0
---

# Python Validation Adapter

## Purpose

This adapter provides Python-specific validation knowledge for the generic `code-validator` agent. It implements comprehensive linting, security scanning, standards checking, and best practices validation for Python codebases, with special support for Django and Django Ninja.

## Adapter Type

**Type**: `validation`
**Language**: `python`
**Version**: `1.0`

## Capabilities

### 1. Linting

**Primary Tools**: Black, Pylint, Ruff, mypy

```yaml
linter:
  formatter: black
  command: black --check --diff {file}
  config_file: pyproject.toml|setup.cfg|.black.toml

  style_checker: pylint
  command: pylint --output-format=json {file}
  config_file: .pylintrc|pylintrc|pyproject.toml

  fast_linter: ruff
  command: ruff check {file}
  config_file: ruff.toml|pyproject.toml

  type_checker: mypy
  command: mypy --strict {file}
  config_file: mypy.ini|setup.cfg|pyproject.toml

  fallback: python -m py_compile {file}  # Syntax check if tools unavailable
```

**Installation Check**:
```bash
command -v black >/dev/null 2>&1
command -v pylint >/dev/null 2>&1
command -v ruff >/dev/null 2>&1
command -v mypy >/dev/null 2>&1
# If not found: pip install black pylint ruff mypy
```

**Standards Supported**:
- PEP-8 (code style)
- PEP-484 (type hints)
- PEP-257 (docstrings)
- Black formatting
- Ruff rules

**Linting Procedure**:
1. Check for virtual environment: `venv/bin/python`
2. Try ruff (fastest): `ruff check {file}`
3. Try black formatter: `black --check {file}`
4. Try pylint: `pylint {file}`
5. Try mypy for type checking: `mypy {file}`
6. Fallback to syntax check: `python -m py_compile {file}`
7. Parse output and report violations

### 2. Security Scanning

**Tools**:

```yaml
security:
  tools:
    - name: bandit
      purpose: Security vulnerability scanner
      command: bandit -r {path} -f json
      install: pip install bandit

    - name: safety
      purpose: Check dependencies for known vulnerabilities
      command: safety check --json
      install: pip install safety

    - name: pip-audit
      purpose: Audit Python packages for known vulnerabilities
      command: pip-audit --format json
      install: pip install pip-audit

    - name: manual-patterns
      purpose: Pattern matching for common vulnerabilities
      patterns:
        - sql_injection
        - command_injection
        - path_traversal
        - pickle_deserialization
        - eval_usage
        - hardcoded_secrets
        - insecure_random
        - xxe_injection
```

**Security Vulnerability Patterns**:

#### SQL Injection (Raw SQL)
```python
# VULNERABLE patterns to detect:
cursor.execute("SELECT * FROM users WHERE id = " + user_id)
cursor.execute(f"SELECT * FROM users WHERE name = '{name}'")
cursor.execute("DELETE FROM table WHERE id = %s" % id)

# Django ORM - VULNERABLE:
User.objects.raw("SELECT * FROM users WHERE name = '%s'" % name)
User.objects.extra(where=["name = '%s'" % name])

# SAFE patterns to verify:
cursor.execute("SELECT * FROM users WHERE id = ?", (user_id,))
cursor.execute("SELECT * FROM users WHERE id = %s", (user_id,))
cursor.execute("SELECT * FROM users WHERE name = :name", {"name": name})

# Django ORM - SAFE:
User.objects.filter(name=name)
User.objects.raw("SELECT * FROM users WHERE name = %s", [name])
```

**Detection regex**:
```python
# Raw SQL with string formatting
r'\.execute\s*\(\s*["\'].*[%f].*["\']'
r'\.execute\s*\(\s*f["\']'
r'\.raw\s*\(\s*["\'].*%'
```

#### Command Injection
```python
# VULNERABLE:
os.system("ls -la " + user_dir)
os.popen("cat " + filename).read()
subprocess.call("grep " + pattern + " file.txt", shell=True)
subprocess.run(f"rm -rf {user_path}", shell=True)

# SAFE:
subprocess.run(["ls", "-la", user_dir], check=True)
subprocess.run(["grep", pattern, "file.txt"], check=True)
# Use shell=False (default) and pass command as list
```

**Detection regex**:
```python
r'os\.system\s*\('
r'os\.popen\s*\('
r'subprocess\.\w+\(.*shell\s*=\s*True'
r'subprocess\.\w+\(.*\+.*\)'  # String concatenation in subprocess
```

#### Path Traversal
```python
# VULNERABLE:
with open(user_input, 'r') as f:
    data = f.read()

file_path = os.path.join(base_dir, user_input)  # Can escape with ../

# Django - VULNERABLE:
with open(request.GET['file'], 'r') as f:
    content = f.read()

# SAFE:
from pathlib import Path

base_path = Path('/safe/directory')
requested_path = (base_path / user_input).resolve()
if not requested_path.is_relative_to(base_path):
    raise ValueError("Path traversal detected")

# Or validate input:
allowed_files = ['file1.txt', 'file2.txt']
if user_input not in allowed_files:
    raise ValueError("Invalid file")
```

**Detection regex**:
```python
r'open\s*\(\s*request\.'
r'open\s*\(\s*[^"\'].*\+'  # open() with concatenation
```

#### Pickle Deserialization
```python
# VULNERABLE (Remote Code Execution risk):
import pickle
data = pickle.loads(untrusted_data)
obj = pickle.load(untrusted_file)

# SAFE:
import json
data = json.loads(untrusted_data)

# If you must use pickle, validate source
if is_trusted_source(data_source):
    data = pickle.loads(trusted_data)
```

**Detection regex**:
```python
r'pickle\.loads?\s*\('
r'pickle\.Unpickler'
```

#### Eval/Exec Usage
```python
# VULNERABLE:
result = eval(user_input)
exec(user_code)

# SAFE:
# Use ast.literal_eval for safe evaluation of literals
import ast
result = ast.literal_eval(user_input)  # Only safe literals

# Or use a parser/validator
from django.utils.safestring import mark_safe
# But never eval/exec user input
```

**Detection regex**:
```python
r'\beval\s*\('
r'\bexec\s*\('
r'__import__\s*\('
```

#### Hardcoded Secrets
```python
# VULNERABLE patterns to detect:
API_KEY = "sk_live_abc123xyz"
PASSWORD = "admin123"
SECRET_KEY = "django-insecure-hardcoded-key"
DB_PASSWORD = "p@ssw0rd"
AWS_SECRET = "AKIAIOSFODNN7EXAMPLE"

# SAFE:
import os
API_KEY = os.environ.get('API_KEY')
PASSWORD = os.getenv('DB_PASSWORD')

# Django settings:
from django.core.management.utils import get_random_secret_key
SECRET_KEY = os.environ.get('SECRET_KEY', get_random_secret_key())
```

**Detection regex**:
```python
r'(password|secret|key|token|api_key)\s*=\s*["\'][^"\']{8,}'
r'SECRET_KEY\s*=\s*["\']'
r'(AWS|GITHUB|STRIPE)_[A-Z_]+\s*=\s*["\']'
```

#### Insecure Randomness
```python
# VULNERABLE:
import random
token = random.randint(0, 1000000)  # Predictable
session_id = str(random.random())  # Not cryptographically secure

# SAFE:
import secrets
token = secrets.token_urlsafe(32)
session_id = secrets.token_hex(16)
random_number = secrets.randbelow(1000000)

# Django:
from django.utils.crypto import get_random_string
token = get_random_string(32)
```

**Detection regex**:
```python
r'random\.(randint|random|choice)\s*\('  # In security context
```

### 3. Django-Specific Security

#### ORM Safety
```python
# VULNERABLE:
User.objects.raw("SELECT * FROM users WHERE name = '%s'" % name)
User.objects.extra(where=["id = %s" % user_id])

# SAFE:
User.objects.filter(name=name)
User.objects.get(id=user_id)
User.objects.raw("SELECT * FROM users WHERE name = %s", [name])
```

#### CSRF Protection
```python
# CHECK: All POST views should have CSRF protection
from django.views.decorators.csrf import csrf_protect, csrf_exempt

# VULNERABLE:
@csrf_exempt  # Only use when absolutely necessary
def api_endpoint(request):
    pass

# SAFE:
@csrf_protect  # Or use Django's default middleware
def form_view(request):
    pass
```

#### Session Security
```python
# CHECK: Secure session settings in settings.py
SESSION_COOKIE_SECURE = True  # HTTPS only
SESSION_COOKIE_HTTPONLY = True  # No JavaScript access
SESSION_COOKIE_SAMESITE = 'Strict'
CSRF_COOKIE_SECURE = True
```

#### Template XSS Prevention
```python
# Django templates auto-escape by default

# VULNERABLE:
from django.utils.safestring import mark_safe
html = mark_safe(user_input)  # Dangerous!

# SAFE:
# Use default auto-escaping
{{ user_input }}  # Auto-escaped

# If HTML is needed, sanitize it:
import bleach
clean_html = bleach.clean(user_input, tags=['b', 'i', 'u'])
```

#### File Upload Security
```python
# VULNERABLE:
def upload_file(request):
    file = request.FILES['file']
    with open(f'uploads/{file.name}', 'wb') as f:
        f.write(file.read())

# SAFE:
import os
from django.core.files.storage import default_storage
from django.core.exceptions import ValidationError

def upload_file(request):
    file = request.FILES['file']

    # Validate file extension
    allowed_extensions = ['.jpg', '.png', '.pdf']
    ext = os.path.splitext(file.name)[1].lower()
    if ext not in allowed_extensions:
        raise ValidationError('Invalid file type')

    # Validate file size
    if file.size > 5 * 1024 * 1024:  # 5MB
        raise ValidationError('File too large')

    # Use Django storage
    filename = default_storage.save(file.name, file)
```

#### Django Settings Security
```python
# CHECK: Production settings should have:
DEBUG = False
ALLOWED_HOSTS = ['yourdomain.com']
SECRET_KEY = os.environ.get('SECRET_KEY')
SECURE_SSL_REDIRECT = True
SECURE_HSTS_SECONDS = 31536000
SECURE_HSTS_INCLUDE_SUBDOMAINS = True
SECURE_CONTENT_TYPE_NOSNIFF = True
X_FRAME_OPTIONS = 'DENY'
CSRF_COOKIE_SECURE = True
SESSION_COOKIE_SECURE = True

# VULNERABLE:
DEBUG = True  # In production
SECRET_KEY = 'hardcoded-key'
ALLOWED_HOSTS = ['*']
```

### 4. Django Ninja Specific

#### Pydantic Schema Validation
```python
# CHECK: All endpoints should use Pydantic schemas
from ninja import Schema
from pydantic import field_validator, EmailStr

# BAD:
@api.post("/user")
def create_user(request, name: str, email: str):
    # No validation!
    pass

# GOOD:
class UserIn(Schema):
    name: str
    email: EmailStr
    age: int

    @field_validator('age')
    def validate_age(cls, v):
        if v < 0 or v > 150:
            raise ValueError('Invalid age')
        return v

@api.post("/user")
def create_user(request, data: UserIn):
    # Fully validated!
    pass
```

#### Authentication on Protected Routes
```python
# CHECK: Protected endpoints should use authentication
from ninja.security import HttpBearer
from ninja import NinjaAPI

# BAD:
@api.get("/admin/users")
def list_users(request):
    # No authentication!
    return User.objects.all()

# GOOD:
class AuthBearer(HttpBearer):
    def authenticate(self, request, token):
        # Validate token
        return validate_token(token)

api = NinjaAPI(auth=AuthBearer())

@api.get("/admin/users")
def list_users(request):
    # Authenticated!
    return User.objects.all()
```

#### Rate Limiting
```python
# CHECK: Public endpoints should have rate limiting
from django.core.cache import cache
from ninja import NinjaAPI

# GOOD:
def rate_limit(request, limit=100, window=3600):
    key = f"rate_limit:{request.META.get('REMOTE_ADDR')}"
    count = cache.get(key, 0)
    if count >= limit:
        raise Exception("Rate limit exceeded")
    cache.set(key, count + 1, window)

@api.post("/api/public")
def public_endpoint(request, data: Schema):
    rate_limit(request)
    # Process request
```

#### Input Sanitization
```python
# CHECK: All user input should be sanitized
from pydantic import field_validator
import bleach

class CommentSchema(Schema):
    content: str

    @field_validator('content')
    def sanitize_content(cls, v):
        # Strip HTML tags or allow only safe ones
        return bleach.clean(v, tags=['b', 'i', 'u'], strip=True)
```

### 5. Coding Standards

**Standard**: PEP-8 (Python Enhancement Proposal 8)

```yaml
standards:
  - name: PEP-8
    url: https://peps.python.org/pep-0008/
    checks:
      - indentation_4_spaces
      - max_line_length_79  # Or 88 for Black
      - imports_order
      - naming_conventions
      - whitespace_rules
      - blank_lines

  - name: PEP-484
    url: https://peps.python.org/pep-0484/
    checks:
      - type_hints
      - return_types
      - variable_annotations

  - name: PEP-257
    url: https://peps.python.org/pep-0257/
    checks:
      - docstring_presence
      - docstring_format
```

**Key PEP-8 Requirements**:
- Indentation: 4 spaces (no tabs)
- Line length: 79 characters (88 for Black)
- Imports: standard library, third-party, local (separated by blank lines)
- Naming: snake_case for functions/variables, PascalCase for classes, UPPER_CASE for constants
- Whitespace: 2 blank lines between top-level definitions, 1 between methods
- String quotes: Consistent (single or double, Black prefers double)

**Validation Checks**:
```python
# Check imports order
import os  # Standard library
import sys

import django  # Third-party
import requests

from myapp.models import User  # Local

# Check naming conventions
class UserService:  # PascalCase for classes
    MAX_RETRIES = 3  # UPPER_CASE for constants

    def get_user(self, user_id: int) -> User:  # snake_case for methods
        pass

# Check type hints (PEP-484)
def calculate_total(price: float, tax_rate: float) -> float:
    return price * (1 + tax_rate)

# Check docstrings (PEP-257)
def process_payment(amount: float, method: str) -> bool:
    """Process a payment transaction.

    Args:
        amount: The payment amount in dollars.
        method: The payment method ('card' or 'bank').

    Returns:
        True if payment succeeded, False otherwise.

    Raises:
        ValueError: If amount is negative or method is invalid.
    """
    pass
```

### 6. Best Practices

```yaml
best_practices:
  type_hints:
    description: Use type hints (PEP 484) for all function parameters and returns
    check: Look for functions without type annotations
    severity: medium

  docstrings:
    description: All public functions should have docstrings (PEP 257)
    check: Functions without triple-quoted docstrings
    severity: low

  context_managers:
    description: Use context managers (with statement) for resource management
    check: file operations, database connections without 'with'
    severity: medium

  list_comprehensions:
    description: Prefer list comprehensions over loops for simple transformations
    check: Simple for loops that build lists
    severity: low

  f_strings:
    description: Use f-strings over % formatting or .format()
    check: String concatenation with + or % formatting
    severity: low

  pathlib:
    description: Use pathlib.Path over os.path
    check: os.path usage
    severity: low

  dataclasses:
    description: Use dataclasses for simple data containers (Python 3.7+)
    check: Classes with only __init__ and attributes
    severity: low

  exception_handling:
    description: Catch specific exceptions, not generic Exception
    check: Bare except or except Exception
    severity: medium
```

**Best Practices Checks**:

#### Type Hints
```python
# BAD:
def calculate(a, b):
    return a + b

# GOOD:
def calculate(a: float, b: float) -> float:
    return a + b

# Even better with Union/Optional:
from typing import Optional

def find_user(user_id: int) -> Optional[User]:
    try:
        return User.objects.get(id=user_id)
    except User.DoesNotExist:
        return None
```

#### Docstrings
```python
# BAD:
def process_data(data):
    # Does something
    return result

# GOOD (Google style):
def process_data(data: list[dict]) -> dict:
    """Process raw data and return aggregated results.

    Args:
        data: List of dictionaries containing raw data points.

    Returns:
        Dictionary with aggregated statistics.

    Raises:
        ValueError: If data is empty or malformed.
    """
    if not data:
        raise ValueError("Data cannot be empty")
    # Process data
    return result
```

#### Context Managers
```python
# BAD:
f = open('file.txt')
data = f.read()
f.close()

# GOOD:
with open('file.txt') as f:
    data = f.read()

# Database connections:
# BAD:
conn = get_connection()
cursor = conn.cursor()
cursor.execute(query)
cursor.close()
conn.close()

# GOOD:
with get_connection() as conn:
    with conn.cursor() as cursor:
        cursor.execute(query)
```

#### List Comprehensions
```python
# BAD:
result = []
for item in items:
    result.append(item.name)

# GOOD:
result = [item.name for item in items]

# With filter:
# BAD:
result = []
for item in items:
    if item.active:
        result.append(item.name)

# GOOD:
result = [item.name for item in items if item.active]
```

#### F-Strings
```python
# BAD:
message = "Hello, " + name + "!"
message = "Hello, %s!" % name
message = "Hello, {}!".format(name)

# GOOD:
message = f"Hello, {name}!"
message = f"Total: ${amount:.2f}"
```

#### Pathlib
```python
# BAD:
import os
path = os.path.join(base_dir, 'files', filename)
exists = os.path.exists(path)

# GOOD:
from pathlib import Path
path = Path(base_dir) / 'files' / filename
exists = path.exists()
```

### 7. Django Channels & WebSocket Security

**Purpose**: Validate Django Channels WebSocket consumers for security vulnerabilities and best practices.

**Key Security Concerns**:
- Unauthenticated WebSocket connections
- Unvalidated WebSocket messages
- Channel layer injection
- Async consumer security

#### WebSocket Consumer Authentication

```python
# VULNERABLE - No authentication check
from channels.generic.websocket import AsyncWebsocketConsumer

class ChatConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        await self.accept()  # Accepts all connections!

# SAFE - Authentication required
class ChatConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        # Check authentication
        if not self.scope["user"].is_authenticated:
            await self.close(code=4001)
            return

        # Additional permission checks
        room_id = self.scope['url_route']['kwargs']['room_id']
        if not await self.has_room_access(room_id):
            await self.close(code=4003)
            return

        await self.accept()

    @database_sync_to_async
    def has_room_access(self, room_id):
        return ChatRoom.objects.filter(
            id=room_id,
            members=self.scope["user"]
        ).exists()
```

**Detection pattern**:
```python
r'AsyncWebsocketConsumer.*\n.*async def connect.*\n.*await self\.accept\(\)'
# If accept() appears without preceding authentication check
```

#### Message Input Validation

```python
# VULNERABLE - No input validation
class ChatConsumer(AsyncWebsocketConsumer):
    async def receive(self, text_data):
        data = json.loads(text_data)
        message = data['message']  # Direct access, no validation!

        # Broadcast without sanitization
        await self.channel_layer.group_send(
            self.room_name,
            {"type": "chat_message", "message": message}
        )

# SAFE - Pydantic validation
from pydantic import BaseModel, field_validator
import bleach

class MessageSchema(BaseModel):
    message: str
    message_type: str = 'text'

    @field_validator('message')
    def validate_message(cls, v):
        if len(v) > 1000:
            raise ValueError('Message too long (max 1000 chars)')
        # Sanitize HTML
        return bleach.clean(v, tags=[], strip=True)

    @field_validator('message_type')
    def validate_type(cls, v):
        allowed_types = ['text', 'image', 'file']
        if v not in allowed_types:
            raise ValueError(f'Invalid message type: {v}')
        return v

class ChatConsumer(AsyncWebsocketConsumer):
    async def receive(self, text_data):
        try:
            data = json.loads(text_data)
            validated = MessageSchema(**data)

            await self.channel_layer.group_send(
                self.room_name,
                {
                    "type": "chat_message",
                    "message": validated.message,
                    "message_type": validated.message_type
                }
            )
        except (json.JSONDecodeError, ValueError) as e:
            await self.send(text_data=json.dumps({
                'error': 'Invalid message format'
            }))
```

**Detection patterns**:
```python
r'json\.loads\(text_data\)(?!.*BaseModel)'  # JSON parsing without schema
r'data\[["\'][^"\']+["\']\](?!.*validate)'  # Direct dict access without validation
```

#### Channel Layer Security

```python
# VULNERABLE - Channel injection
class ChatConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        # User controls group name!
        room_name = self.scope['url_route']['kwargs']['room_name']
        self.room_group_name = f'chat_{room_name}'  # No validation!

        await self.channel_layer.group_add(
            self.room_group_name,
            self.channel_name
        )

# SAFE - Validated group names
class ChatConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        room_id = self.scope['url_route']['kwargs']['room_id']

        # Validate room exists and user has access
        room = await self.get_room(room_id)
        if not room or not await self.has_access(room):
            await self.close(code=4003)
            return

        # Use validated, predictable group name
        self.room_group_name = f'chat_room_{room.id}'

        await self.channel_layer.group_add(
            self.room_group_name,
            self.channel_name
        )

    @database_sync_to_async
    def get_room(self, room_id):
        try:
            return ChatRoom.objects.get(id=int(room_id))
        except (ChatRoom.DoesNotExist, ValueError):
            return None
```

#### Rate Limiting for WebSockets

```python
# GOOD - Rate limiting
from django.core.cache import cache
from datetime import datetime

class ChatConsumer(AsyncWebsocketConsumer):
    async def receive(self, text_data):
        # Rate limiting: 10 messages per minute
        user_id = self.scope['user'].id
        cache_key = f'ws_rate_limit:{user_id}'

        current_count = cache.get(cache_key, 0)
        if current_count >= 10:
            await self.send(text_data=json.dumps({
                'error': 'Rate limit exceeded. Wait 60 seconds.'
            }))
            return

        cache.set(cache_key, current_count + 1, 60)

        # Process message
        ...
```

**Validation Checklist**:
- ✅ All consumers check authentication in `connect()`
- ✅ All messages validated with Pydantic schemas
- ✅ Group names are validated and not user-controlled
- ✅ Rate limiting implemented
- ✅ Input sanitized before broadcasting
- ✅ Error handling doesn't leak sensitive info

### 8. Celery Task Security & Best Practices

**Purpose**: Validate Celery tasks for security vulnerabilities and idempotency.

**Key Security Concerns**:
- Unsafe task parameters
- Non-idempotent tasks
- Task injection
- Privilege escalation

#### Task Input Validation

```python
# VULNERABLE - No input validation
from celery import shared_task

@shared_task
def process_user_action(user_id, action_code):
    user = User.objects.get(id=user_id)
    # Dangerous! action_code could be malicious
    eval(f"user.{action_code}()")

# SAFE - Validated inputs with Pydantic
from celery import shared_task
from pydantic import BaseModel, field_validator

class TaskInput(BaseModel):
    user_id: int
    action: str

    @field_validator('user_id')
    def validate_user_id(cls, v):
        if v <= 0:
            raise ValueError('Invalid user ID')
        return v

    @field_validator('action')
    def validate_action(cls, v):
        allowed_actions = ['update_profile', 'send_notification', 'reset_password']
        if v not in allowed_actions:
            raise ValueError(f'Invalid action: {v}')
        return v

@shared_task
def process_user_action(user_id: int, action: str):
    # Validate inputs
    validated = TaskInput(user_id=user_id, action=action)

    user = User.objects.get(id=validated.user_id)

    # Safe action dispatch
    action_map = {
        'update_profile': user.update_profile,
        'send_notification': user.send_notification,
        'reset_password': user.reset_password
    }

    action_map[validated.action]()
```

**Detection patterns**:
```python
r'@shared_task.*\n.*def.*\(.*\):.*\n.*eval\('  # eval() in tasks
r'@shared_task.*\n.*def.*\(.*\):.*\n.*exec\('  # exec() in tasks
```

#### Idempotent Tasks

```python
# BAD - Not idempotent
@shared_task
def increment_user_counter(user_id):
    user = User.objects.get(id=user_id)
    user.counter += 1  # If task runs twice, counter incremented twice!
    user.save()

# GOOD - Idempotent with task ID tracking
from celery import shared_task
from django.core.cache import cache

@shared_task(bind=True)
def increment_user_counter(self, user_id):
    # Check if task already executed
    task_id = self.request.id
    cache_key = f'task_executed:{task_id}'

    if cache.get(cache_key):
        return {'status': 'already_executed'}

    # Execute task
    user = User.objects.get(id=user_id)
    user.counter += 1
    user.save()

    # Mark as executed (24 hour TTL)
    cache.set(cache_key, True, timeout=86400)

    return {'status': 'success', 'counter': user.counter}

# BETTER - Idempotent by design
@shared_task
def set_user_counter(user_id, new_value):
    # Setting a value is naturally idempotent
    user = User.objects.get(id=user_id)
    user.counter = new_value
    user.save()
```

**Best Practice**: Design tasks to be idempotent by nature (SET operations instead of INCREMENT)

#### Task Retry Security

```python
# VULNERABLE - Infinite retries with sensitive operations
@shared_task(autoretry_for=(Exception,), max_retries=None)
def charge_credit_card(user_id, amount):
    # Could charge user multiple times!
    payment_gateway.charge(user_id, amount)

# SAFE - Limited retries with idempotency
@shared_task(
    bind=True,
    autoretry_for=(NetworkError,),  # Only retry on network errors
    max_retries=3,
    retry_backoff=True
)
def charge_credit_card(self, user_id, amount, idempotency_key):
    # Use idempotency key to prevent duplicate charges
    if PaymentLog.objects.filter(idempotency_key=idempotency_key).exists():
        return {'status': 'already_processed'}

    try:
        result = payment_gateway.charge(
            user_id,
            amount,
            idempotency_key=idempotency_key
        )

        PaymentLog.objects.create(
            idempotency_key=idempotency_key,
            user_id=user_id,
            amount=amount,
            status='success'
        )

        return result
    except PaymentError as e:
        # Don't retry payment errors
        raise self.retry(exc=e, countdown=60) from e
```

#### Background Task Privilege Escalation

```python
# VULNERABLE - Task runs with elevated privileges
@shared_task
def delete_user_account(user_id):
    # No permission check! Anyone who can trigger this task can delete accounts
    User.objects.get(id=user_id).delete()

# SAFE - Permission checks in tasks
@shared_task
def delete_user_account(user_id, requesting_user_id):
    requesting_user = User.objects.get(id=requesting_user_id)
    target_user = User.objects.get(id=user_id)

    # Verify permissions
    if not requesting_user.is_staff and requesting_user.id != target_user.id:
        raise PermissionError('User cannot delete this account')

    # Verify account can be deleted
    if target_user.is_superuser:
        raise PermissionError('Cannot delete superuser account')

    target_user.delete()
```

**Validation Checklist**:
- ✅ All task inputs validated with schemas
- ✅ Tasks designed to be idempotent
- ✅ Retry limits set appropriately
- ✅ Permission checks within tasks
- ✅ No `eval()` or `exec()` in tasks
- ✅ Sensitive operations use idempotency keys

### 9. Async Python Best Practices

**Purpose**: Validate async/await patterns and asyncio usage.

#### Blocking Operations in Async Functions

```python
# BAD - Blocking database call in async function
async def get_user_data(user_id):
    user = User.objects.get(id=user_id)  # BLOCKING! Defeats async purpose
    return user

# GOOD - Async-wrapped database operations
from channels.db import database_sync_to_async

@database_sync_to_async
def get_user(user_id):
    return User.objects.get(id=user_id)

async def get_user_data(user_id):
    user = await get_user(user_id)
    return user

# BETTER - Batch queries when possible
@database_sync_to_async
def get_users(user_ids):
    return list(User.objects.filter(id__in=user_ids))

async def get_multiple_users_data(user_ids):
    users = await get_users(user_ids)
    return users
```

**Detection patterns**:
```python
r'async def.*\.objects\.(get|filter|create|update|delete)'  # Sync ORM in async
r'async def.*open\('  # Sync file I/O in async
```

#### Async Context Managers

```python
# BAD - No resource cleanup guarantee
async def fetch_data():
    conn = await get_database_connection()
    data = await conn.fetch()
    await conn.close()  # Might not execute if exception occurs!
    return data

# GOOD - Async context manager
async def fetch_data():
    async with get_database_connection() as conn:
        data = await conn.fetch()
    # Connection automatically closed
    return data

# Define async context managers
class AsyncDatabaseConnection:
    async def __aenter__(self):
        self.conn = await create_connection()
        return self.conn

    async def __aexit__(self, exc_type, exc_val, exc_tb):
        await self.conn.close()
```

#### Concurrent Task Management

```python
# BAD - Sequential async calls (no performance benefit)
async def process_users(user_ids):
    results = []
    for user_id in user_ids:
        result = await process_user(user_id)  # Waiting for each!
        results.append(result)
    return results

# GOOD - Concurrent execution with asyncio.gather
import asyncio

async def process_users(user_ids):
    tasks = [process_user(user_id) for user_id in user_ids]
    results = await asyncio.gather(*tasks, return_exceptions=True)
    return results

# BETTER - Limit concurrency
from asyncio import Semaphore

async def process_users(user_ids, max_concurrent=10):
    semaphore = Semaphore(max_concurrent)

    async def process_with_limit(user_id):
        async with semaphore:
            return await process_user(user_id)

    tasks = [process_with_limit(user_id) for user_id in user_ids]
    results = await asyncio.gather(*tasks, return_exceptions=True)
    return results
```

#### Exception Handling in Async

```python
# BAD - Unhandled exceptions in background tasks
async def background_task():
    asyncio.create_task(risky_operation())  # Exception might be lost!

# GOOD - Proper exception handling
async def background_task():
    task = asyncio.create_task(risky_operation())

    try:
        result = await task
    except Exception as e:
        logger.error(f"Background task failed: {e}")
        # Handle or re-raise

# BETTER - Task exception callback
def handle_task_exception(task):
    try:
        task.result()
    except Exception as e:
        logger.error(f"Task exception: {e}")

async def background_task():
    task = asyncio.create_task(risky_operation())
    task.add_done_callback(handle_task_exception)
```

**Validation Checklist**:
- ✅ No blocking I/O in async functions
- ✅ Async context managers used for resources
- ✅ Concurrent tasks use `asyncio.gather()` or similar
- ✅ Exception handling for background tasks
- ✅ Proper use of `await` (not missing or misplaced)

### 10. Project-Specific mypy Configuration

**Purpose**: Validate mypy configuration for Django projects.

#### Recommended mypy.ini for Django

```ini
[mypy]
# Django plugin for better type checking
plugins = mypy_django_plugin.main

# Project settings
python_version = 3.12
mypy_path = backend
namespace_packages = true

# Enable warnings
warn_return_any = True
warn_unused_configs = True
warn_redundant_casts = True
warn_unused_ignores = True
warn_unreachable = True
warn_no_return = True

# Type checking strictness
check_untyped_defs = True
disallow_untyped_defs = False  # Too strict for Django views
disallow_untyped_calls = False  # Too strict for Django APIs
strict_equality = True
strict_concatenate = True

# Django-friendly settings
allow_untyped_decorators = True  # For @api.get, @csrf_exempt, etc.
implicit_reexport = True  # Django models often re-export
no_implicit_optional = True

# Import handling
ignore_missing_imports = False
follow_imports = normal

# Django stubs configuration
[mypy.plugins.django-stubs]
django_settings_module = config.settings

# Per-module overrides
[mypy-*.migrations.*]
ignore_errors = True

[mypy-*.tests.*]
disallow_untyped_defs = False
```

#### Common mypy Issues in Django

```python
# Issue 1: Untyped decorators
# mypy error: Untyped decorator makes function untyped
@csrf_exempt  # Type checkers don't understand this decorator
def api_endpoint(request):
    pass

# Fix: Add type hints
from django.http import HttpRequest, HttpResponse

@csrf_exempt
def api_endpoint(request: HttpRequest) -> HttpResponse:
    pass

# Or configure mypy
# allow_untyped_decorators = True

# Issue 2: QuerySet types
# mypy error: Incompatible return type
def get_active_users():
    return User.objects.filter(is_active=True)  # Type is QuerySet[User]

# Fix: Explicit type annotation
from django.db.models import QuerySet

def get_active_users() -> QuerySet[User]:
    return User.objects.filter(is_active=True)

# Issue 3: Model instance types
# mypy error: Item "None" has no attribute
user = User.objects.filter(id=1).first()  # Returns User | None
print(user.name)  # Error: user might be None

# Fix: Type narrowing
user = User.objects.filter(id=1).first()
if user is not None:
    print(user.name)  # OK

# Or use get() with exception handling
try:
    user = User.objects.get(id=1)
    print(user.name)
except User.DoesNotExist:
    pass
```

**Validation Checks**:
- ✅ `plugins = mypy_django_plugin.main` present
- ✅ `python_version` matches project Python version
- ✅ `allow_untyped_decorators = True` for Django decorators
- ⚠️ Warn if `disallow_untyped_defs = True` (too strict for Django)
- ✅ Django settings module configured in plugin section
- ✅ Migrations and tests have relaxed rules

### 11. Import Ordering with isort

**Purpose**: Validate and enforce Django-aware import ordering.

#### Recommended isort Configuration

```toml
# pyproject.toml
[tool.isort]
profile = "django"
multi_line_output = 3
include_trailing_comma = true
force_grid_wrap = 0
use_parentheses = true
ensure_newline_before_comments = true
line_length = 88
skip_gitignore = true
skip = ["migrations", "venv", ".venv"]

# Section order
known_django = "django"
known_first_party = ["config", "marketplace", "users", "core"]
sections = ["FUTURE", "STDLIB", "DJANGO", "THIRDPARTY", "FIRSTPARTY", "LOCALFOLDER"]
default_section = "THIRDPARTY"

# Styling
force_single_line = false
force_sort_within_sections = true
```

#### Expected Import Order

```python
# Section 1: Future imports
from __future__ import annotations

# Section 2: Standard library
import json
import os
import sys
from datetime import datetime
from pathlib import Path
from typing import Any, Optional

# Section 3: Django
from django.conf import settings
from django.contrib.auth.models import User
from django.core.cache import cache
from django.db import models
from django.http import HttpRequest, HttpResponse

# Section 4: Third-party
import bleach
import redis
from celery import shared_task
from ninja import NinjaAPI, Schema
from pydantic import BaseModel, field_validator

# Section 5: First-party (your app)
from config.settings import REDIS_URL
from marketplace.models import Project, Skill
from users.services import UserService

# Section 6: Local folder (relative imports)
from .models import ChatRoom, Message
from .schemas import MessageSchema
from .utils import validate_room_access
```

#### Common isort Issues

```python
# BAD - Wrong order
from myapp.models import User  # First-party
import os  # Should be first!
from django.db import models  # Django section

# GOOD - Correct order
import os
from django.db import models
from myapp.models import User

# BAD - No blank lines between sections
import os
from django.db import models
from myapp.models import User

# GOOD - Blank lines between sections
import os

from django.db import models

from myapp.models import User
```

#### Validation Commands

```bash
# Check import order
isort --check-only --diff {file}

# Fix import order automatically
isort {file}

# Check entire project
isort --check-only backend/

# Verify config
isort --version
isort --show-settings
```

**Validation Checklist**:
- ✅ isort profile set to "django"
- ✅ `known_first_party` lists project apps
- ✅ Sections include DJANGO between STDLIB and THIRDPARTY
- ✅ `line_length` matches Black (88)
- ✅ Migrations skipped in config
- ✅ All files follow section order

**Detection patterns**:
```bash
# Check if imports are sorted
isort --check-only --quiet {file}
echo $?  # 0 = sorted, 1 = needs sorting
```

## Detection Strategy

This adapter is selected when any of the following conditions are met:

### 1. Explicit Configuration (Highest Priority)

```yaml
# .claude/adapter-config.yml
language: python
validation_adapter: python-validation
```

### 2. Context File Detection

Look for Tech Stack in `.claude/CLAUDE.md`:
```markdown
## Tech Stack
- **Language**: Python 3.x
- **Framework**: Django|FastAPI|Flask
```

### 3. Project File Detection

Check for presence of:
- `requirements.txt` (Python project)
- `setup.py` or `setup.cfg` (Python package)
- `pyproject.toml` (Modern Python project)
- `Pipfile` (Pipenv project)
- `poetry.lock` (Poetry project)
- `*.py` files in root or src/
- `venv/` or `.venv/` (virtual environment)
- `manage.py` (Django project)

### 4. Framework Detection

- **Django**: `manage.py`, `settings.py`, Django imports
- **Django Ninja**: `ninja` imports in code
- **FastAPI**: `fastapi` imports
- **Flask**: `flask` imports

**Detection Priority Order**:
1. Explicit config file
2. Context file tech stack
3. pyproject.toml or setup.py presence
4. requirements.txt presence
5. Python files in project
6. Virtual environment directory
7. Framework indicators

**Auto-Detection Code**:
```bash
# Check for Python project files
if [ -f "pyproject.toml" ] || [ -f "setup.py" ] || [ -f "requirements.txt" ]; then
    echo "Python project detected via project files"
    exit 0
fi

# Check for Python files
if ls *.py >/dev/null 2>&1 || ls src/*.py >/dev/null 2>&1; then
    echo "Python project detected via .py files"
    exit 0
fi

# Check for virtual environment
if [ -d "venv" ] || [ -d ".venv" ] || [ -d "env" ]; then
    echo "Python virtual environment found"
    exit 0
fi

# Check for Django
if [ -f "manage.py" ]; then
    echo "Django project detected"
    exit 0
fi

# Check context file
if grep -q "Python\|python\|Django\|django" .claude/CLAUDE.md 2>/dev/null; then
    echo "Python detected in context file"
    exit 0
fi

echo "Not a Python project"
exit 1
```

## Tool Requirements

### Required Tools

1. **Python** (required)
   - Purpose: Syntax validation
   - Check: `python --version` or `python3 --version`
   - Install: System package manager or python.org

2. **pip** (required)
   - Purpose: Package management
   - Check: `pip --version`
   - Install: Usually included with Python

### Recommended Tools

3. **Black** (recommended)
   - Purpose: Code formatting
   - Check: `black --version`
   - Install: `pip install black`
   - Fallback: Skip formatting check

4. **Pylint** (recommended)
   - Purpose: Linting and code quality
   - Check: `pylint --version`
   - Install: `pip install pylint`
   - Fallback: Skip detailed linting

5. **Ruff** (recommended)
   - Purpose: Fast linting
   - Check: `ruff --version`
   - Install: `pip install ruff`
   - Fallback: Use pylint or skip

6. **mypy** (optional)
   - Purpose: Static type checking
   - Check: `mypy --version`
   - Install: `pip install mypy`
   - Fallback: Skip type checking

7. **Bandit** (optional)
   - Purpose: Security scanning
   - Check: `bandit --version`
   - Install: `pip install bandit`
   - Fallback: Manual pattern matching only

### Installation Instructions

If tools are missing, provide these instructions:

```bash
# Install all recommended tools
pip install black pylint ruff mypy bandit safety

# Or install with development dependencies
pip install -r requirements-dev.txt

# In virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install black pylint ruff mypy bandit
```

## Validation Workflow

### Full Validation Process

```
1. Pre-flight Checks
   ├─> Detect Python version
   ├─> Check virtual environment
   ├─> Check tool availability
   └─> Load configuration

2. Syntax Validation
   ├─> Run: python -m py_compile {file}
   └─> Report syntax errors

3. Linting (if tools available)
   ├─> Run: ruff check {file}
   ├─> Run: black --check {file}
   ├─> Run: pylint {file}
   ├─> Parse violations
   └─> Report with line numbers

4. Type Checking (if mypy available)
   ├─> Run: mypy --strict {file}
   └─> Report type errors

5. Security Scanning
   ├─> Run: bandit -r {path}
   ├─> Pattern match vulnerabilities
   ├─> Check for unsafe functions
   ├─> Scan for secrets
   └─> Report security issues

6. Standards Compliance
   ├─> Verify PEP-8 compliance
   ├─> Check imports order
   ├─> Validate naming conventions
   └─> Report violations

7. Best Practices
   ├─> Check type hints
   ├─> Verify docstrings
   ├─> Check context managers
   ├─> Validate exception handling
   └─> Report recommendations

8. Django-Specific Checks (if Django detected)
   ├─> ORM usage validation
   ├─> CSRF protection
   ├─> Session security
   ├─> Template safety
   └─> Settings security

9. Generate Report
   ├─> Aggregate findings
   ├─> Calculate severity
   ├─> Provide fixes
   └─> Output JSON/Markdown
```

### Example Validation Commands

```bash
# Full validation of a Python file
ruff check src/services/user_service.py
black --check src/services/user_service.py
pylint src/services/user_service.py
mypy src/services/user_service.py

# Syntax check fallback
python -m py_compile src/services/user_service.py

# Security scan
bandit -r src/
grep -rn "eval\|exec\|pickle.loads" src/

# Type checking
mypy --strict src/
```

## Output Format

### Validation Report Structure

```json
{
  "adapter": "python-validation",
  "version": "1.0",
  "language": "python",
  "python_version": "3.11.0",
  "framework": "Django",
  "timestamp": "2025-11-08T12:00:00Z",
  "files_validated": ["src/services/user_service.py"],
  "status": "passed_with_warnings",

  "syntax": {
    "status": "passed",
    "errors": []
  },

  "linting": {
    "tools": ["ruff", "black", "pylint"],
    "violations": [
      {
        "file": "src/services/user_service.py",
        "line": 25,
        "column": 80,
        "severity": "warning",
        "rule": "E501",
        "message": "Line too long (95 > 88 characters)",
        "tool": "ruff"
      }
    ],
    "total_violations": 1
  },

  "type_checking": {
    "tool": "mypy",
    "status": "passed",
    "errors": []
  },

  "security": {
    "status": "failed",
    "tools": ["bandit", "manual-patterns"],
    "vulnerabilities": [
      {
        "file": "src/services/user_service.py",
        "line": 42,
        "severity": "high",
        "category": "sql_injection",
        "message": "Possible SQL injection via string formatting",
        "code": "cursor.execute(f\"SELECT * FROM users WHERE id = {user_id}\")",
        "fix": "Use parameterized query: cursor.execute(\"SELECT * FROM users WHERE id = %s\", (user_id,))"
      }
    ],
    "checks_performed": [
      "sql_injection",
      "command_injection",
      "path_traversal",
      "pickle_deserialization",
      "eval_usage",
      "hardcoded_secrets",
      "insecure_random"
    ]
  },

  "standards": {
    "pep8_compliance": "passed_with_warnings",
    "violations": [
      {
        "standard": "PEP-8",
        "rule": "E302",
        "message": "Expected 2 blank lines, found 1"
      }
    ]
  },

  "best_practices": {
    "type_hints": "warning",
    "docstrings": "passed",
    "context_managers": "passed",
    "recommendations": [
      {
        "severity": "medium",
        "message": "Function 'process_data' missing type hints",
        "file": "src/services/user_service.py",
        "line": 58,
        "fix": "Add type hints: def process_data(data: list[dict]) -> dict:"
      }
    ]
  },

  "django_checks": {
    "orm_safety": "passed",
    "csrf_protection": "passed",
    "session_security": "passed",
    "settings_security": "warning",
    "recommendations": [
      {
        "severity": "high",
        "message": "DEBUG = True in settings.py should be False in production",
        "file": "config/settings.py",
        "line": 25
      }
    ]
  },

  "summary": {
    "total_issues": 3,
    "errors": 0,
    "warnings": 2,
    "security_critical": 1,
    "security_score": 75,
    "passed": false
  }
}
```

## Performance Considerations

- **Syntax check**: ~20ms per file
- **Ruff linting**: ~50ms per file (very fast)
- **Black check**: ~100ms per file
- **Pylint**: ~300ms per file
- **mypy**: ~500ms per file
- **Bandit scan**: ~200ms per file
- **Full validation**: ~1000ms per file

**Optimization**:
- Use ruff as primary linter (fastest)
- Cache results for unchanged files
- Parallel validation of multiple files
- Skip virtual environment directories
- Use incremental mypy cache

## Version Compatibility

- **Python Version**: 3.8+ (3.10+ recommended)
- **Django**: 4.0+ (5.0+ recommended)
- **Django Ninja**: 1.0+
- **Black**: 22.0+
- **Pylint**: 2.15+
- **Ruff**: 0.1+
- **mypy**: 1.0+

## Extension Points

To add custom rules:

```yaml
# .claude/adapter-config.yml
python:
  custom_rules:
    - name: no_print_statements
      pattern: "\\bprint\\("
      severity: warning
      message: "Use logging instead of print statements"
      fix: "Replace with: logger.info(...)"

    - name: require_type_hints
      check: missing_type_hints
      severity: error
      message: "All functions must have type hints"

  django:
    enforce_orm_only: true
    no_raw_sql: true
    csrf_required: true
```

## Django Ninja Integration

### Validation Checks for Django Ninja APIs

```python
# CHECK: Schema validation on all endpoints
from ninja import NinjaAPI, Schema
from pydantic import field_validator

# GOOD:
class UserCreateSchema(Schema):
    email: str
    name: str

    @field_validator('email')
    def validate_email(cls, v):
        if '@' not in v:
            raise ValueError('Invalid email')
        return v

@api.post("/users", response=UserSchema)
def create_user(request, data: UserCreateSchema):
    # Input is validated automatically
    return User.objects.create(**data.dict())

# BAD:
@api.post("/users")
def create_user(request, email: str, name: str):
    # No schema validation!
    return User.objects.create(email=email, name=name)
```

---

**This adapter transforms the generic code-validator into a Python-aware validation expert with comprehensive Django and Django Ninja support. It provides all the language-specific knowledge needed for secure, well-formatted Python code.**
