# Composite Pattern

## Intent
Compose objects into tree structures to represent part-whole hierarchies. Composite lets clients treat individual objects and compositions uniformly.

## Structure
```
           Component (interface)
           + operation()
           + add(Component)
           + remove(Component)
           + getChild(i)
                  │
       ┌──────────┴──────────┐
       │                     │
     Leaf               Composite
  + operation()        - children: Component[]
                       + operation() {
                           for child in children:
                               child.operation()
                         }
                       + add(Component)
                       + remove(Component)
```

## Participants
- **Component**: Common interface for all objects in composition
- **Leaf**: Represents end objects (no children)
- **Composite**: Stores children and implements child-related operations
- **Client**: Manipulates objects through Component interface

## When to Use
✅ Represent part-whole hierarchies (trees)  
✅ Clients should treat individual and composite objects uniformly  
✅ File systems, UI components, organization charts  

## Example: File System

### Python
```python
from abc import ABC, abstractmethod
from typing import List

class FileSystemComponent(ABC):
    def __init__(self, name: str):
        self.name = name
    
    @abstractmethod
    def get_size(self) -> int:
        pass
    
    @abstractmethod
    def display(self, indent: int = 0) -> str:
        pass

# Leaf
class File(FileSystemComponent):
    def __init__(self, name: str, size: int):
        super().__init__(name)
        self._size = size
    
    def get_size(self) -> int:
        return self._size
    
    def display(self, indent: int = 0) -> str:
        return "  " * indent + f"📄 {self.name} ({self._size}KB)"

# Composite
class Folder(FileSystemComponent):
    def __init__(self, name: str):
        super().__init__(name)
        self._children: List[FileSystemComponent] = []
    
    def add(self, component: FileSystemComponent):
        self._children.append(component)
    
    def remove(self, component: FileSystemComponent):
        self._children.remove(component)
    
    def get_size(self) -> int:
        return sum(child.get_size() for child in self._children)
    
    def display(self, indent: int = 0) -> str:
        lines = ["  " * indent + f"📁 {self.name}/"]
        for child in self._children:
            lines.append(child.display(indent + 1))
        return "\n".join(lines)

# Usage
root = Folder("root")
docs = Folder("documents")
docs.add(File("resume.pdf", 150))
docs.add(File("report.docx", 80))

pics = Folder("pictures")
pics.add(File("photo.jpg", 2000))

root.add(docs)
root.add(pics)
root.add(File("readme.txt", 5))

print(root.display())
print(f"\nTotal size: {root.get_size()}KB")
```

### TypeScript
```typescript
interface FileSystemComponent {
    name: string;
    getSize(): number;
    display(indent?: number): string;
}

class File implements FileSystemComponent {
    constructor(public name: string, private size: number) {}
    
    getSize(): number { return this.size; }
    
    display(indent: number = 0): string {
        return "  ".repeat(indent) + `📄 ${this.name} (${this.size}KB)`;
    }
}

class Folder implements FileSystemComponent {
    private children: FileSystemComponent[] = [];
    
    constructor(public name: string) {}
    
    add(component: FileSystemComponent): void {
        this.children.push(component);
    }
    
    getSize(): number {
        return this.children.reduce((sum, c) => sum + c.getSize(), 0);
    }
    
    display(indent: number = 0): string {
        const lines = ["  ".repeat(indent) + `📁 ${this.name}/`];
        this.children.forEach(c => lines.push(c.display(indent + 1)));
        return lines.join("\n");
    }
}
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Work with complex trees uniformly | Hard to restrict component types |
| Open/Closed: add new types easily | Design can become overly general |
| Simplifies client code | |

## Related Patterns
- **Chain of Responsibility**: Often used with Composite (child-parent links)
- **Iterator**: Traverse Composite trees
- **Visitor**: Apply operations across Composite tree
- **Decorator**: Similar recursive structure but different intent
