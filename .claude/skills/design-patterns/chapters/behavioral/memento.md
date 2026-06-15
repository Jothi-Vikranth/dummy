# Memento Pattern

## Intent
Without violating encapsulation, capture and externalize an object's internal state so that the object can be restored to this state later.

## Structure
```
    Caretaker                    Originator
    - mementos[]                 - state
    + backup() {                 + save(): Memento {
        mementos.push(               return new Memento(state)
          originator.save()        }
        )                        + restore(m: Memento) {
      }                              state = m.getState()
    + undo() {                     }
        m = mementos.pop()
        originator.restore(m)              │
      }                                    │
         │                                 ▼
         │                           Memento
         └──────────────────────►    - state
                                     + getState()
```

## Participants
- **Originator**: Object whose state needs to be saved; creates and restores from Memento
- **Memento**: Stores internal state of Originator; protects against access by others
- **Caretaker**: Keeps mementos but doesn't examine or operate on contents

## When to Use
✅ Save and restore object state (undo/redo)  
✅ Direct interface to obtain state would expose implementation  
✅ Checkpoints/snapshots in games, editors, transactions  

## Example: Text Editor with Snapshots

### Python
```python
from dataclasses import dataclass
from typing import List
from datetime import datetime

# Memento - immutable snapshot
@dataclass(frozen=True)
class EditorSnapshot:
    content: str
    cursor_position: int
    timestamp: datetime
    
    def get_state(self) -> tuple:
        return (self.content, self.cursor_position)

# Originator
class TextEditor:
    def __init__(self):
        self._content = ""
        self._cursor = 0
    
    def type(self, text: str):
        self._content = (
            self._content[:self._cursor] + 
            text + 
            self._content[self._cursor:]
        )
        self._cursor += len(text)
    
    def delete(self, count: int = 1):
        if self._cursor > 0:
            start = max(0, self._cursor - count)
            self._content = self._content[:start] + self._content[self._cursor:]
            self._cursor = start
    
    def move_cursor(self, position: int):
        self._cursor = max(0, min(position, len(self._content)))
    
    def save(self) -> EditorSnapshot:
        return EditorSnapshot(
            self._content,
            self._cursor,
            datetime.now()
        )
    
    def restore(self, snapshot: EditorSnapshot):
        self._content, self._cursor = snapshot.get_state()
    
    def __str__(self):
        # Show cursor position with |
        return f"'{self._content[:self._cursor]}|{self._content[self._cursor:]}'"

# Caretaker
class History:
    def __init__(self, editor: TextEditor):
        self._editor = editor
        self._snapshots: List[EditorSnapshot] = []
    
    def backup(self):
        self._snapshots.append(self._editor.save())
    
    def undo(self):
        if not self._snapshots:
            return
        
        snapshot = self._snapshots.pop()
        self._editor.restore(snapshot)
    
    def show_history(self):
        print("History:")
        for i, snap in enumerate(self._snapshots):
            print(f"  {i}: '{snap.content}' at {snap.timestamp.strftime('%H:%M:%S')}")

# Usage
editor = TextEditor()
history = History(editor)

# Type and save
history.backup()
editor.type("Hello")
print(f"After 'Hello': {editor}")

history.backup()
editor.type(" World")
print(f"After ' World': {editor}")

history.backup()
editor.type("!")
print(f"After '!': {editor}")

# Undo
print("\nUndo:")
history.undo()
print(f"After undo: {editor}")

history.undo()
print(f"After undo: {editor}")

history.undo()
print(f"After undo: {editor}")
```

### Game Save Example

```python
from dataclasses import dataclass
from typing import Dict, List
import json

@dataclass
class GameState:
    """Memento for game state"""
    level: int
    health: int
    position: tuple
    inventory: List[str]
    
    def to_json(self) -> str:
        return json.dumps({
            "level": self.level,
            "health": self.health,
            "position": self.position,
            "inventory": self.inventory
        })
    
    @classmethod
    def from_json(cls, data: str) -> "GameState":
        d = json.loads(data)
        return cls(d["level"], d["health"], tuple(d["position"]), d["inventory"])

class Game:
    """Originator"""
    def __init__(self):
        self.level = 1
        self.health = 100
        self.position = (0, 0)
        self.inventory = []
    
    def play(self, action: str):
        if action == "move":
            self.position = (self.position[0] + 1, self.position[1])
        elif action == "damage":
            self.health -= 20
        elif action == "pickup":
            self.inventory.append("item")
        elif action == "levelup":
            self.level += 1
    
    def save(self) -> GameState:
        return GameState(
            self.level,
            self.health,
            self.position,
            self.inventory.copy()
        )
    
    def load(self, state: GameState):
        self.level = state.level
        self.health = state.health
        self.position = state.position
        self.inventory = state.inventory.copy()
    
    def __str__(self):
        return f"Level {self.level} | HP: {self.health} | Pos: {self.position} | Items: {self.inventory}"

class SaveManager:
    """Caretaker"""
    def __init__(self):
        self.saves: Dict[str, GameState] = {}
    
    def quick_save(self, game: Game, slot: str = "quicksave"):
        self.saves[slot] = game.save()
        print(f"Saved to slot '{slot}'")
    
    def quick_load(self, game: Game, slot: str = "quicksave"):
        if slot in self.saves:
            game.load(self.saves[slot])
            print(f"Loaded from slot '{slot}'")
        else:
            print(f"No save in slot '{slot}'")

# Usage
game = Game()
saves = SaveManager()

game.play("move")
game.play("pickup")
print(f"Before save: {game}")

saves.quick_save(game)

game.play("damage")
game.play("damage")
game.play("damage")
print(f"After damage: {game}")

saves.quick_load(game)
print(f"After load: {game}")
```

### TypeScript
```typescript
// Memento
class EditorMemento {
    constructor(
        private readonly content: string,
        private readonly cursor: number
    ) {}
    
    getContent(): string { return this.content; }
    getCursor(): number { return this.cursor; }
}

// Originator
class Editor {
    private content = "";
    private cursor = 0;
    
    type(text: string): void {
        this.content = this.content.slice(0, this.cursor) + text + this.content.slice(this.cursor);
        this.cursor += text.length;
    }
    
    save(): EditorMemento {
        return new EditorMemento(this.content, this.cursor);
    }
    
    restore(memento: EditorMemento): void {
        this.content = memento.getContent();
        this.cursor = memento.getCursor();
    }
    
    toString(): string {
        return `'${this.content}' cursor@${this.cursor}`;
    }
}

// Caretaker
class UndoManager {
    private history: EditorMemento[] = [];
    
    constructor(private editor: Editor) {}
    
    backup(): void {
        this.history.push(this.editor.save());
    }
    
    undo(): void {
        const memento = this.history.pop();
        if (memento) this.editor.restore(memento);
    }
}
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Preserve encapsulation | RAM cost if frequent snapshots |
| Simplify originator (caretaker handles history) | Caretaker must track originator lifecycle |
| Easy undo/restore | Some languages make truly private mementos hard |

## Related Patterns
- **Command**: Can use Memento to store state for undo
- **Iterator**: Memento can store iteration state
- **Prototype**: Sometimes simpler alternative for storing state
