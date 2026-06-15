# State Pattern

## Intent
Allow an object to alter its behavior when its internal state changes.

## Structure
```
Context ──────► State (interface)
- state          + handle(context)
+ request() {          │
    state.handle(this) ├── StateA
  }                    ├── StateB
                       └── StateC
```

## When to Use
✅ Object behavior depends on state and changes at runtime  
✅ Large conditionals based on object state  
✅ Document workflows, connections, game characters  

## Example: Document Workflow

### Python
```python
from abc import ABC, abstractmethod

class DocumentState(ABC):
    @abstractmethod
    def publish(self, doc): pass
    @abstractmethod
    def edit(self, doc, content): pass

class DraftState(DocumentState):
    def publish(self, doc):
        doc.state = ModerationState()
        return "Submitted for review"
    def edit(self, doc, content):
        doc.content = content
        return "Draft updated"

class ModerationState(DocumentState):
    def publish(self, doc):
        doc.state = PublishedState()
        return "Published!"
    def edit(self, doc, content):
        return "Cannot edit during review"

class PublishedState(DocumentState):
    def publish(self, doc):
        return "Already published"
    def edit(self, doc, content):
        doc.state = DraftState()
        return "Unpublished for editing"

class Document:
    def __init__(self):
        self.state = DraftState()
        self.content = ""
    
    def publish(self): return self.state.publish(self)
    def edit(self, content): return self.state.edit(self, content)

# Usage
doc = Document()
print(doc.edit("Hello"))   # Draft updated
print(doc.publish())       # Submitted for review
print(doc.publish())       # Published!
print(doc.edit("Change"))  # Unpublished for editing
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Single Responsibility: state-specific code isolated | Overkill for few states |
| Open/Closed: add states without changing context | |
| Eliminate state conditionals | |

## Related Patterns
- **Strategy**: Similar but Strategy is about algorithms; State about object lifecycle
- **Flyweight**: State objects can be shared as Flyweights
