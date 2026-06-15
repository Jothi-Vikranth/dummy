# Bridge Pattern

## Intent
Decouple an abstraction from its implementation so that the two can vary independently.

## Structure
```
      Abstraction ─────────────► Implementation (interface)
      - impl                      + operationImpl()
      + operation() {                    │
          impl.operationImpl()           │
        }                         ┌──────┴──────┐
           │                      │             │
    RefinedAbstraction    ConcreteImplA   ConcreteImplB
```

## Participants
- **Abstraction**: High-level control layer, delegates to Implementation
- **RefinedAbstraction**: Extends Abstraction with additional operations
- **Implementation**: Interface for implementation classes
- **ConcreteImplementation**: Platform-specific implementation

## When to Use
✅ Avoid permanent binding between abstraction and implementation  
✅ Both abstraction and implementation should be extensible  
✅ Prevent class explosion from multiple dimensions of variation  
✅ Switch implementations at runtime  

## Example: Cross-Platform UI

### Python
```python
from abc import ABC, abstractmethod

# Implementation interface
class Renderer(ABC):
    @abstractmethod
    def render_circle(self, x: int, y: int, radius: int) -> str:
        pass

# Concrete Implementations
class VectorRenderer(Renderer):
    def render_circle(self, x: int, y: int, radius: int) -> str:
        return f"Drawing circle as vectors at ({x},{y}) r={radius}"

class RasterRenderer(Renderer):
    def render_circle(self, x: int, y: int, radius: int) -> str:
        return f"Drawing circle as pixels at ({x},{y}) r={radius}"

# Abstraction
class Shape(ABC):
    def __init__(self, renderer: Renderer):
        self.renderer = renderer
    
    @abstractmethod
    def draw(self) -> str:
        pass

# Refined Abstraction
class Circle(Shape):
    def __init__(self, renderer: Renderer, x: int, y: int, radius: int):
        super().__init__(renderer)
        self.x, self.y, self.radius = x, y, radius
    
    def draw(self) -> str:
        return self.renderer.render_circle(self.x, self.y, self.radius)
    
    def resize(self, factor: float):
        self.radius = int(self.radius * factor)

# Usage - same abstraction, different implementations
circle_vector = Circle(VectorRenderer(), 5, 10, 20)
circle_raster = Circle(RasterRenderer(), 5, 10, 20)

print(circle_vector.draw())  # vectors
print(circle_raster.draw())  # pixels
```

### TypeScript
```typescript
interface Renderer {
    renderCircle(x: number, y: number, radius: number): string;
}

class VectorRenderer implements Renderer {
    renderCircle(x: number, y: number, radius: number): string {
        return `Drawing vectors at (${x},${y}) r=${radius}`;
    }
}

class RasterRenderer implements Renderer {
    renderCircle(x: number, y: number, radius: number): string {
        return `Drawing pixels at (${x},${y}) r=${radius}`;
    }
}

abstract class Shape {
    constructor(protected renderer: Renderer) {}
    abstract draw(): string;
}

class Circle extends Shape {
    constructor(renderer: Renderer, private x: number, private y: number, private radius: number) {
        super(renderer);
    }
    
    draw(): string {
        return this.renderer.renderCircle(this.x, this.y, this.radius);
    }
}

// Switch renderer at runtime
const circle = new Circle(new VectorRenderer(), 5, 10, 20);
console.log(circle.draw());
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Platform-independent classes | Complexity for highly cohesive classes |
| Open/Closed for both hierarchies | |
| Single Responsibility: high-level logic separate from platform | |

## Related Patterns
- **Adapter**: Makes unrelated classes work; Bridge separates upfront
- **Abstract Factory**: Can create and configure Bridge
- **Strategy**: Similar but Strategy is about algorithms; Bridge is about structure
