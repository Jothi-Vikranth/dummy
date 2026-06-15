# Prototype Pattern

## Intent

Specify the kinds of objects to create using a prototypical instance, and create new objects by copying this prototype.

## Structure

```
┌─────────────────────────────────────────────────────────┐
│                  <<interface>> Prototype                 │
│  ───────────────────────────────────────────────────────│
│  + clone(): Prototype                                    │
└───────────────────────────────┬─────────────────────────┘
                                │
              ┌─────────────────┴─────────────────┐
              │                                   │
┌─────────────▼───────────────┐   ┌──────────────▼──────────────┐
│    ConcretePrototype1       │   │    ConcretePrototype2       │
│  ───────────────────────────│   │  ───────────────────────────│
│  - field1                   │   │  - field1                   │
│  - field2                   │   │  - fieldX                   │
│  + clone(): Prototype       │   │  + clone(): Prototype       │
└─────────────────────────────┘   └─────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│               PrototypeRegistry (optional)               │
│  ───────────────────────────────────────────────────────│
│  - prototypes: Map<string, Prototype>                    │
│  + addPrototype(key, prototype)                          │
│  + getPrototype(key): Prototype                          │
└─────────────────────────────────────────────────────────┘
```

## Participants

- **Prototype**: Declares interface for cloning itself
- **ConcretePrototype**: Implements cloning operation
- **Client**: Creates new object by asking prototype to clone itself
- **PrototypeRegistry** (optional): Provides easy access to frequently-used prototypes

## When to Use

✅ When code shouldn't depend on concrete classes of objects to copy  
✅ When you want to reduce subclasses that only differ in initialization  
✅ When creating an object is expensive (database, network) and you have a similar object  
✅ When objects have many configurations—prototypes provide pre-configured instances  

## Shallow vs Deep Copy

**Shallow copy:** Creates new object but nested objects share references
**Deep copy:** Creates new object with completely independent copies of all nested objects

```python
# Shallow copy issue
original = Shape(nested=NestedObject())
shallow = original.clone()  # shallow copy
shallow.nested.value = "changed"
print(original.nested.value)  # Also "changed"!

# Deep copy solution
deep = original.deep_clone()
deep.nested.value = "changed"
print(original.nested.value)  # Unchanged
```

## Example: Shape Cloning

### Python Implementation

```python
from abc import ABC, abstractmethod
from copy import deepcopy
from dataclasses import dataclass
from typing import Dict

# Prototype interface
class Shape(ABC):
    def __init__(self, x: int = 0, y: int = 0, color: str = "black"):
        self.x = x
        self.y = y
        self.color = color
    
    @abstractmethod
    def clone(self) -> "Shape":
        pass
    
    @abstractmethod
    def describe(self) -> str:
        pass

# Concrete Prototypes
class Rectangle(Shape):
    def __init__(self, x=0, y=0, color="black", width=0, height=0):
        super().__init__(x, y, color)
        self.width = width
        self.height = height
    
    def clone(self) -> "Rectangle":
        return deepcopy(self)
    
    def describe(self) -> str:
        return f"Rectangle({self.width}x{self.height}) at ({self.x},{self.y}), color={self.color}"

class Circle(Shape):
    def __init__(self, x=0, y=0, color="black", radius=0):
        super().__init__(x, y, color)
        self.radius = radius
    
    def clone(self) -> "Circle":
        return deepcopy(self)
    
    def describe(self) -> str:
        return f"Circle(r={self.radius}) at ({self.x},{self.y}), color={self.color}"

# Prototype Registry
class ShapeRegistry:
    def __init__(self):
        self._prototypes: Dict[str, Shape] = {}
    
    def register(self, key: str, prototype: Shape):
        self._prototypes[key] = prototype
    
    def unregister(self, key: str):
        del self._prototypes[key]
    
    def clone(self, key: str) -> Shape:
        prototype = self._prototypes.get(key)
        if prototype is None:
            raise KeyError(f"Prototype '{key}' not found")
        return prototype.clone()

# Usage
# Create prototypes
registry = ShapeRegistry()
registry.register("small-red-circle", Circle(0, 0, "red", 5))
registry.register("big-blue-rectangle", Rectangle(0, 0, "blue", 100, 50))
registry.register("green-square", Rectangle(0, 0, "green", 20, 20))

# Clone and customize
circle1 = registry.clone("small-red-circle")
circle1.x, circle1.y = 10, 20
print(circle1.describe())  # Circle(r=5) at (10,20), color=red

circle2 = registry.clone("small-red-circle")
circle2.x, circle2.y = 30, 40
circle2.radius = 10
print(circle2.describe())  # Circle(r=10) at (30,40), color=red

rect = registry.clone("big-blue-rectangle")
rect.x, rect.y = 50, 50
print(rect.describe())  # Rectangle(100x50) at (50,50), color=blue

# Direct cloning without registry
original = Circle(100, 100, "purple", 25)
cloned = original.clone()
cloned.color = "orange"
print(original.describe())  # Circle(r=25) at (100,100), color=purple
print(cloned.describe())    # Circle(r=25) at (100,100), color=orange
```

### TypeScript Implementation

```typescript
// Prototype interface
interface Prototype {
    clone(): Prototype;
}

// Concrete Prototypes
class Rectangle implements Prototype {
    constructor(
        public x: number = 0,
        public y: number = 0,
        public color: string = "black",
        public width: number = 0,
        public height: number = 0
    ) {}
    
    clone(): Rectangle {
        return new Rectangle(this.x, this.y, this.color, this.width, this.height);
    }
    
    describe(): string {
        return `Rectangle(${this.width}x${this.height}) at (${this.x},${this.y}), color=${this.color}`;
    }
}

class Circle implements Prototype {
    constructor(
        public x: number = 0,
        public y: number = 0,
        public color: string = "black",
        public radius: number = 0
    ) {}
    
    clone(): Circle {
        return new Circle(this.x, this.y, this.color, this.radius);
    }
    
    describe(): string {
        return `Circle(r=${this.radius}) at (${this.x},${this.y}), color=${this.color}`;
    }
}

// Prototype Registry
class ShapeRegistry {
    private prototypes: Map<string, Prototype> = new Map();
    
    register(key: string, prototype: Prototype): void {
        this.prototypes.set(key, prototype);
    }
    
    clone(key: string): Prototype {
        const prototype = this.prototypes.get(key);
        if (!prototype) {
            throw new Error(`Prototype '${key}' not found`);
        }
        return prototype.clone();
    }
}

// Usage
const registry = new ShapeRegistry();
registry.register("red-circle", new Circle(0, 0, "red", 5));
registry.register("blue-rect", new Rectangle(0, 0, "blue", 100, 50));

const circle = registry.clone("red-circle") as Circle;
circle.x = 10;
circle.y = 20;
console.log(circle.describe());
```

### Java Implementation

```java
// Prototype interface
public interface Shape extends Cloneable {
    Shape clone();
    String describe();
}

// Concrete Prototypes
public class Circle implements Shape {
    private int x, y, radius;
    private String color;
    
    public Circle(int x, int y, String color, int radius) {
        this.x = x;
        this.y = y;
        this.color = color;
        this.radius = radius;
    }
    
    // Copy constructor
    public Circle(Circle source) {
        this.x = source.x;
        this.y = source.y;
        this.color = source.color;
        this.radius = source.radius;
    }
    
    @Override
    public Shape clone() {
        return new Circle(this);
    }
    
    @Override
    public String describe() {
        return String.format("Circle(r=%d) at (%d,%d), color=%s", 
                            radius, x, y, color);
    }
    
    // Setters for customization
    public void setPosition(int x, int y) { this.x = x; this.y = y; }
    public void setColor(String color) { this.color = color; }
}

// Registry
public class ShapeRegistry {
    private Map<String, Shape> prototypes = new HashMap<>();
    
    public void register(String key, Shape prototype) {
        prototypes.put(key, prototype);
    }
    
    public Shape clone(String key) {
        Shape prototype = prototypes.get(key);
        if (prototype == null) {
            throw new IllegalArgumentException("Unknown prototype: " + key);
        }
        return prototype.clone();
    }
}
```

## Pros and Cons

| Pros | Cons |
|------|------|
| Clone objects without coupling to concrete classes | Cloning complex objects with circular references is tricky |
| Remove repeated initialization code | Deep cloning requires careful implementation |
| Produce complex objects more conveniently | |
| Alternative to inheritance for configuration presets | |

## Related Patterns

- **Abstract Factory**: Can use Prototype to create products
- **Composite**: Often used with Prototype for copying complex trees
- **Memento**: Sometimes uses Prototype to store state snapshots
- **Factory Method**: Based on inheritance; Prototype based on cloning
