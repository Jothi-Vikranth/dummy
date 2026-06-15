# Flyweight Pattern

## Intent
Use sharing to support large numbers of fine-grained objects efficiently by sharing common parts of state between multiple objects.

## Structure
```
    Client
       │
       ▼
  FlyweightFactory ─────────► cache: Map<key, Flyweight>
  + getFlyweight(key) {
      if key not in cache:
          cache[key] = new Flyweight(intrinsicState)
      return cache[key]
    }
       │
       ▼
    Flyweight
    - intrinsicState (shared)
    + operation(extrinsicState)
```

## Key Concepts

**Intrinsic State** (shared):
- Stored in flyweight
- Independent of context
- Immutable
- Example: Character glyph, tree texture

**Extrinsic State** (unique):
- Stored/computed by client
- Depends on context
- Passed to flyweight methods
- Example: Character position, tree coordinates

## Participants
- **Flyweight**: Interface for receiving extrinsic state
- **ConcreteFlyweight**: Stores intrinsic state; must be shareable
- **FlyweightFactory**: Creates and manages flyweights; ensures sharing
- **Client**: Maintains extrinsic state; requests flyweights from factory

## When to Use
✅ Application uses large number of similar objects  
✅ Storage costs are high due to object quantity  
✅ Most object state can be made extrinsic  
✅ Many groups of objects can be replaced by few shared objects  

## Example: Forest Rendering

### Python
```python
from dataclasses import dataclass
from typing import Dict, Tuple

# Flyweight - shared intrinsic state
@dataclass(frozen=True)  # Immutable
class TreeType:
    name: str
    color: str
    texture: str
    
    def draw(self, x: int, y: int) -> str:
        """Operation receives extrinsic state (position)"""
        return f"Drawing {self.name} tree at ({x},{y}) with {self.color} color"

# Flyweight Factory
class TreeFactory:
    _tree_types: Dict[Tuple, TreeType] = {}
    
    @classmethod
    def get_tree_type(cls, name: str, color: str, texture: str) -> TreeType:
        key = (name, color, texture)
        if key not in cls._tree_types:
            cls._tree_types[key] = TreeType(name, color, texture)
            print(f"Created new TreeType: {name}")
        return cls._tree_types[key]
    
    @classmethod
    def get_type_count(cls) -> int:
        return len(cls._tree_types)

# Context - stores extrinsic state
class Tree:
    def __init__(self, x: int, y: int, tree_type: TreeType):
        self.x = x  # Extrinsic
        self.y = y  # Extrinsic
        self.tree_type = tree_type  # Reference to shared flyweight
    
    def draw(self) -> str:
        return self.tree_type.draw(self.x, self.y)

# Client
class Forest:
    def __init__(self):
        self.trees: list[Tree] = []
    
    def plant_tree(self, x: int, y: int, name: str, color: str, texture: str):
        tree_type = TreeFactory.get_tree_type(name, color, texture)
        tree = Tree(x, y, tree_type)
        self.trees.append(tree)
    
    def draw(self):
        for tree in self.trees:
            print(tree.draw())

# Usage
forest = Forest()

# Plant many trees - only 3 TreeType objects created
for i in range(100):
    forest.plant_tree(i * 10, i * 5, "Oak", "green", "oak_texture.png")
for i in range(50):
    forest.plant_tree(i * 15, i * 8, "Pine", "dark_green", "pine_texture.png")
for i in range(30):
    forest.plant_tree(i * 20, i * 10, "Birch", "white", "birch_texture.png")

print(f"\nTotal trees: {len(forest.trees)}")
print(f"Shared tree types: {TreeFactory.get_type_count()}")
# Total trees: 180
# Shared tree types: 3
```

### TypeScript
```typescript
// Flyweight
class TreeType {
    constructor(
        public readonly name: string,
        public readonly color: string,
        public readonly texture: string
    ) {}
    
    draw(x: number, y: number): string {
        return `Drawing ${this.name} at (${x},${y})`;
    }
}

// Factory
class TreeFactory {
    private static types = new Map<string, TreeType>();
    
    static getTreeType(name: string, color: string, texture: string): TreeType {
        const key = `${name}_${color}_${texture}`;
        if (!this.types.has(key)) {
            this.types.set(key, new TreeType(name, color, texture));
        }
        return this.types.get(key)!;
    }
    
    static getTypeCount(): number { return this.types.size; }
}

// Context
class Tree {
    constructor(
        private x: number,
        private y: number,
        private type: TreeType
    ) {}
    
    draw(): string { return this.type.draw(this.x, this.y); }
}

// Usage
const trees: Tree[] = [];
for (let i = 0; i < 1000; i++) {
    const type = TreeFactory.getTreeType("Oak", "green", "oak.png");
    trees.push(new Tree(i * 10, i * 5, type));
}
console.log(`Trees: ${trees.length}, Types: ${TreeFactory.getTypeCount()}`);
// Trees: 1000, Types: 1
```

## Memory Comparison

| Approach | 1000 Oak Trees |
|----------|---------------|
| Without Flyweight | 1000 objects × (position + name + color + texture) |
| With Flyweight | 1000 objects × (position + reference) + 1 shared TreeType |

## Pros and Cons
| Pros | Cons |
|------|------|
| Huge RAM savings with many similar objects | Code complexity increases |
| | May trade CPU for RAM (computing extrinsic state) |
| | Intrinsic state must be immutable |

## Related Patterns
- **Composite**: Often combined - Composite tree with Flyweight leaves
- **State/Strategy**: Can be Flyweights (no intrinsic state = shared)
- **Singleton**: Flyweight Factory is often a Singleton
