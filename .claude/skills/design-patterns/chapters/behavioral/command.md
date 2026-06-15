# Command Pattern

## Intent
Encapsulate a request as an object, thereby letting you parameterize clients with different requests, queue or log requests, and support undoable operations.

## Structure
```
   Client ───creates───► ConcreteCommand
                         - receiver
                         - params
                         + execute() {
                             receiver.action(params)
                           }
                         + undo()
                              │
   Invoker ──────────────────►│ Command (interface)
   - command                  │ + execute()
   + setCommand()             │ + undo()
   + executeCommand()         │
                              ▼
                          Receiver
                          + action()
```

## Participants
- **Command**: Interface declaring execute (and optionally undo)
- **ConcreteCommand**: Binds Receiver with action; implements execute
- **Receiver**: Knows how to perform the operation
- **Invoker**: Asks command to execute request
- **Client**: Creates ConcreteCommand and sets Receiver

## When to Use
✅ Parameterize objects with operations  
✅ Queue, schedule, or execute requests at different times  
✅ Support undo/redo functionality  
✅ Support transaction rollback  
✅ Structure system around high-level operations built on primitives  

## Example: Text Editor with Undo

### Python
```python
from abc import ABC, abstractmethod
from dataclasses import dataclass, field
from typing import List

# Receiver
class TextDocument:
    def __init__(self):
        self.content = ""
    
    def insert(self, text: str, position: int):
        self.content = self.content[:position] + text + self.content[position:]
    
    def delete(self, start: int, length: int) -> str:
        deleted = self.content[start:start + length]
        self.content = self.content[:start] + self.content[start + length:]
        return deleted
    
    def __str__(self):
        return self.content or "(empty)"

# Command interface
class Command(ABC):
    @abstractmethod
    def execute(self) -> None:
        pass
    
    @abstractmethod
    def undo(self) -> None:
        pass

# Concrete Commands
class InsertCommand(Command):
    def __init__(self, doc: TextDocument, text: str, position: int):
        self.doc = doc
        self.text = text
        self.position = position
    
    def execute(self):
        self.doc.insert(self.text, self.position)
    
    def undo(self):
        self.doc.delete(self.position, len(self.text))

class DeleteCommand(Command):
    def __init__(self, doc: TextDocument, start: int, length: int):
        self.doc = doc
        self.start = start
        self.length = length
        self.deleted_text = ""
    
    def execute(self):
        self.deleted_text = self.doc.delete(self.start, self.length)
    
    def undo(self):
        self.doc.insert(self.deleted_text, self.start)

# Invoker with history
class Editor:
    def __init__(self, doc: TextDocument):
        self.doc = doc
        self.history: List[Command] = []
        self.redo_stack: List[Command] = []
    
    def execute(self, command: Command):
        command.execute()
        self.history.append(command)
        self.redo_stack.clear()  # Clear redo on new action
    
    def undo(self):
        if self.history:
            command = self.history.pop()
            command.undo()
            self.redo_stack.append(command)
    
    def redo(self):
        if self.redo_stack:
            command = self.redo_stack.pop()
            command.execute()
            self.history.append(command)
    
    # Convenience methods
    def insert(self, text: str, position: int = None):
        pos = position if position is not None else len(self.doc.content)
        self.execute(InsertCommand(self.doc, text, pos))
    
    def delete(self, start: int, length: int):
        self.execute(DeleteCommand(self.doc, start, length))

# Usage
doc = TextDocument()
editor = Editor(doc)

editor.insert("Hello")
print(f"After insert: '{doc}'")  # Hello

editor.insert(" World", 5)
print(f"After insert: '{doc}'")  # Hello World

editor.delete(5, 6)
print(f"After delete: '{doc}'")  # Hello

editor.undo()
print(f"After undo: '{doc}'")    # Hello World

editor.undo()
print(f"After undo: '{doc}'")    # Hello

editor.redo()
print(f"After redo: '{doc}'")    # Hello World
```

### Macro Command (Composite Command)

```python
class MacroCommand(Command):
    def __init__(self):
        self.commands: List[Command] = []
    
    def add(self, command: Command):
        self.commands.append(command)
    
    def execute(self):
        for cmd in self.commands:
            cmd.execute()
    
    def undo(self):
        for cmd in reversed(self.commands):
            cmd.undo()

# Create macro
macro = MacroCommand()
macro.add(InsertCommand(doc, "Hello ", 0))
macro.add(InsertCommand(doc, "World", 6))

macro.execute()  # Executes both
macro.undo()     # Undoes both in reverse
```

### TypeScript
```typescript
interface Command {
    execute(): void;
    undo(): void;
}

class Light {
    on(): void { console.log("Light ON"); }
    off(): void { console.log("Light OFF"); }
}

class LightOnCommand implements Command {
    constructor(private light: Light) {}
    execute(): void { this.light.on(); }
    undo(): void { this.light.off(); }
}

class LightOffCommand implements Command {
    constructor(private light: Light) {}
    execute(): void { this.light.off(); }
    undo(): void { this.light.on(); }
}

class RemoteControl {
    private history: Command[] = [];
    
    executeCommand(cmd: Command): void {
        cmd.execute();
        this.history.push(cmd);
    }
    
    undo(): void {
        const cmd = this.history.pop();
        cmd?.undo();
    }
}

// Usage
const light = new Light();
const remote = new RemoteControl();
remote.executeCommand(new LightOnCommand(light));  // Light ON
remote.undo();  // Light OFF
```

## Task Queue Example

```python
import time
from queue import Queue
from threading import Thread

class TaskQueue:
    def __init__(self):
        self.queue = Queue()
        self.running = True
    
    def add_task(self, command: Command):
        self.queue.put(command)
    
    def process(self):
        while self.running:
            if not self.queue.empty():
                command = self.queue.get()
                command.execute()
            time.sleep(0.1)
    
    def stop(self):
        self.running = False

# Usage
queue = TaskQueue()
worker = Thread(target=queue.process)
worker.start()

queue.add_task(SomeCommand())  # Added to queue, executed async
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Decouple invoker from receiver | Code complexity increases |
| Single Responsibility: separate concerns | |
| Open/Closed: add new commands easily | |
| Implement undo/redo | |
| Assemble complex commands from simple | |
| Deferred/queued execution | |

## Related Patterns
- **Chain of Responsibility**: Commands as requests in chain
- **Memento**: Can be used together (memento stores state for undo)
- **Prototype**: Clone command for history
- **Strategy**: Both encapsulate algorithms; Command has receiver
