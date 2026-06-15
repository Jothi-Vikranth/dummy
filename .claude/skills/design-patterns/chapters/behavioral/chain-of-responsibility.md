# Chain of Responsibility Pattern

## Intent
Avoid coupling the sender of a request to its receiver by giving more than one object a chance to handle the request. Chain the receiving objects and pass the request along until an object handles it.

## Structure
```
    Client
       │
       ▼
    Handler (interface)
    - next: Handler
    + setNext(Handler)
    + handle(request)
           │
    ┌──────┴──────┐──────────────┐
    │             │              │
Handler1      Handler2       Handler3
+ handle() {   + handle() {   + handle() {
   if canHandle    if canHandle    process
      process        process     }
   else            else
      next.handle    next.handle
  }               }
```

## Participants
- **Handler**: Interface for handling requests; optional link to successor
- **ConcreteHandler**: Handles requests it's responsible for; forwards others to successor
- **Client**: Initiates request to a handler in the chain

## When to Use
✅ More than one object may handle a request  
✅ Handler isn't known a priori  
✅ Set of handlers should be specified dynamically  
✅ Event handling, middleware, support escalation  

## Example: Support Ticket System

### Python
```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from enum import Enum

class Priority(Enum):
    LOW = 1
    MEDIUM = 2
    HIGH = 3
    CRITICAL = 4

@dataclass
class Ticket:
    title: str
    priority: Priority
    description: str

# Handler interface
class SupportHandler(ABC):
    def __init__(self):
        self._next: SupportHandler = None
    
    def set_next(self, handler: "SupportHandler") -> "SupportHandler":
        self._next = handler
        return handler  # Enable chaining
    
    @abstractmethod
    def handle(self, ticket: Ticket) -> str:
        pass
    
    def pass_to_next(self, ticket: Ticket) -> str:
        if self._next:
            return self._next.handle(ticket)
        return f"No handler for: {ticket.title}"

# Concrete Handlers
class BotSupport(SupportHandler):
    def handle(self, ticket: Ticket) -> str:
        if ticket.priority == Priority.LOW:
            return f"[Bot] Auto-resolved: {ticket.title}"
        return self.pass_to_next(ticket)

class Level1Support(SupportHandler):
    def handle(self, ticket: Ticket) -> str:
        if ticket.priority == Priority.MEDIUM:
            return f"[L1 Agent] Handling: {ticket.title}"
        return self.pass_to_next(ticket)

class Level2Support(SupportHandler):
    def handle(self, ticket: Ticket) -> str:
        if ticket.priority == Priority.HIGH:
            return f"[L2 Specialist] Handling: {ticket.title}"
        return self.pass_to_next(ticket)

class ManagerSupport(SupportHandler):
    def handle(self, ticket: Ticket) -> str:
        if ticket.priority == Priority.CRITICAL:
            return f"[Manager] URGENT: {ticket.title}"
        return self.pass_to_next(ticket)

# Build chain
bot = BotSupport()
l1 = Level1Support()
l2 = Level2Support()
manager = ManagerSupport()

bot.set_next(l1).set_next(l2).set_next(manager)

# Usage
tickets = [
    Ticket("Password reset", Priority.LOW, "Can't login"),
    Ticket("Slow app", Priority.MEDIUM, "App is slow"),
    Ticket("Data loss", Priority.HIGH, "Lost my files"),
    Ticket("System down", Priority.CRITICAL, "Production down!"),
]

for ticket in tickets:
    print(bot.handle(ticket))
```

### Middleware Example (Common Use Case)

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass

@dataclass
class Request:
    path: str
    user: str = None
    authenticated: bool = False
    data: dict = None

class Middleware(ABC):
    def __init__(self):
        self._next: Middleware = None
    
    def set_next(self, middleware: "Middleware") -> "Middleware":
        self._next = middleware
        return middleware
    
    @abstractmethod
    def handle(self, request: Request) -> str:
        pass
    
    def next(self, request: Request) -> str:
        if self._next:
            return self._next.handle(request)
        return "OK"

class AuthMiddleware(Middleware):
    def handle(self, request: Request) -> str:
        if not request.authenticated:
            return "401 Unauthorized"
        print(f"Auth: User {request.user} authenticated")
        return self.next(request)

class LoggingMiddleware(Middleware):
    def handle(self, request: Request) -> str:
        print(f"Log: {request.user} -> {request.path}")
        return self.next(request)

class RateLimitMiddleware(Middleware):
    def __init__(self):
        super().__init__()
        self.requests = {}
    
    def handle(self, request: Request) -> str:
        count = self.requests.get(request.user, 0)
        if count > 5:
            return "429 Too Many Requests"
        self.requests[request.user] = count + 1
        return self.next(request)

# Build middleware chain
auth = AuthMiddleware()
log = LoggingMiddleware()
rate = RateLimitMiddleware()

auth.set_next(log).set_next(rate)

# Usage
req = Request("/api/data", "john", True, {"id": 1})
print(auth.handle(req))  # Passes through all middleware
```

### TypeScript
```typescript
interface Handler {
    setNext(handler: Handler): Handler;
    handle(request: string): string;
}

abstract class BaseHandler implements Handler {
    private next: Handler | null = null;
    
    setNext(handler: Handler): Handler {
        this.next = handler;
        return handler;
    }
    
    handle(request: string): string {
        if (this.next) {
            return this.next.handle(request);
        }
        return `Unhandled: ${request}`;
    }
}

class MonkeyHandler extends BaseHandler {
    handle(request: string): string {
        if (request === "Banana") {
            return "Monkey: I'll eat the Banana";
        }
        return super.handle(request);
    }
}

class SquirrelHandler extends BaseHandler {
    handle(request: string): string {
        if (request === "Nut") {
            return "Squirrel: I'll eat the Nut";
        }
        return super.handle(request);
    }
}

// Usage
const monkey = new MonkeyHandler();
const squirrel = new SquirrelHandler();
monkey.setNext(squirrel);

console.log(monkey.handle("Nut"));     // Squirrel handles
console.log(monkey.handle("Banana"));  // Monkey handles
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Decouple sender from receivers | Request may go unhandled |
| Single Responsibility: handlers focus on own logic | |
| Open/Closed: add handlers without changing existing | |
| Control order of handling | |

## Related Patterns
- **Composite**: Parent can act as successor in chain
- **Command**: Can be used as requests in chain
- **Decorator**: Similar structure but different intent
