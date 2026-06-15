# Visitor Pattern

## Intent
Represent an operation to be performed on elements of an object structure. Visitor lets you define a new operation without changing the classes of the elements on which it operates.

## Structure
```
Element (interface)          Visitor (interface)
+ accept(visitor) {          + visitElementA(ElementA)
    visitor.visitX(this)     + visitElementB(ElementB)
  }                                  │
      │                       ┌──────┴──────┐
  ┌───┴───┐                   │             │
  │       │              ConcreteVisitor1  ConcreteVisitor2
ElementA  ElementB       + visitElementA()  + visitElementA()
                         + visitElementB()  + visitElementB()
```

## Double Dispatch
Visitor uses "double dispatch" - the operation executed depends on:
1. Type of visitor (which operation)
2. Type of element (which element method)

## When to Use
✅ Perform operations on all elements of complex structure  
✅ Clean up business logic of auxiliary behaviors  
✅ Behavior only makes sense for some classes in hierarchy  

## Example: Shape Export

### Python
```python
from abc import ABC, abstractmethod
from typing import List

# Element interface
class Shape(ABC):
    @abstractmethod
    def accept(self, visitor: "ShapeVisitor"):
        pass

# Concrete Elements
class Circle(Shape):
    def __init__(self, radius: float):
        self.radius = radius
    
    def accept(self, visitor: "ShapeVisitor"):
        return visitor.visit_circle(self)

class Rectangle(Shape):
    def __init__(self, width: float, height: float):
        self.width = width
        self.height = height
    
    def accept(self, visitor: "ShapeVisitor"):
        return visitor.visit_rectangle(self)

class Triangle(Shape):
    def __init__(self, base: float, height: float):
        self.base = base
        self.height = height
    
    def accept(self, visitor: "ShapeVisitor"):
        return visitor.visit_triangle(self)

# Visitor interface
class ShapeVisitor(ABC):
    @abstractmethod
    def visit_circle(self, circle: Circle): pass
    @abstractmethod
    def visit_rectangle(self, rect: Rectangle): pass
    @abstractmethod
    def visit_triangle(self, tri: Triangle): pass

# Concrete Visitors
class AreaCalculator(ShapeVisitor):
    def visit_circle(self, c: Circle) -> float:
        return 3.14159 * c.radius ** 2
    
    def visit_rectangle(self, r: Rectangle) -> float:
        return r.width * r.height
    
    def visit_triangle(self, t: Triangle) -> float:
        return 0.5 * t.base * t.height

class XMLExporter(ShapeVisitor):
    def visit_circle(self, c: Circle) -> str:
        return f'<circle radius="{c.radius}"/>'
    
    def visit_rectangle(self, r: Rectangle) -> str:
        return f'<rectangle width="{r.width}" height="{r.height}"/>'
    
    def visit_triangle(self, t: Triangle) -> str:
        return f'<triangle base="{t.base}" height="{t.height}"/>'

class JSONExporter(ShapeVisitor):
    def visit_circle(self, c: Circle) -> str:
        return f'{{"type":"circle","radius":{c.radius}}}'
    
    def visit_rectangle(self, r: Rectangle) -> str:
        return f'{{"type":"rectangle","width":{r.width},"height":{r.height}}}'
    
    def visit_triangle(self, t: Triangle) -> str:
        return f'{{"type":"triangle","base":{t.base},"height":{t.height}}}'

# Usage
shapes: List[Shape] = [
    Circle(5),
    Rectangle(4, 6),
    Triangle(3, 4)
]

# Calculate areas
area_calc = AreaCalculator()
for shape in shapes:
    area = shape.accept(area_calc)
    print(f"{type(shape).__name__}: area = {area}")

# Export to XML
xml_export = XMLExporter()
print("\nXML Export:")
for shape in shapes:
    print(shape.accept(xml_export))

# Export to JSON
json_export = JSONExporter()
print("\nJSON Export:")
for shape in shapes:
    print(shape.accept(json_export))
```

### TypeScript
```typescript
interface Visitor {
    visitCircle(c: Circle): string;
    visitRectangle(r: Rectangle): string;
}

interface Shape {
    accept(visitor: Visitor): string;
}

class Circle implements Shape {
    constructor(public radius: number) {}
    accept(visitor: Visitor): string {
        return visitor.visitCircle(this);
    }
}

class Rectangle implements Shape {
    constructor(public width: number, public height: number) {}
    accept(visitor: Visitor): string {
        return visitor.visitRectangle(this);
    }
}

class XMLExporter implements Visitor {
    visitCircle(c: Circle): string {
        return `<circle r="${c.radius}"/>`;
    }
    visitRectangle(r: Rectangle): string {
        return `<rect w="${r.width}" h="${r.height}"/>`;
    }
}

// Add new operations without changing shapes
class SVGExporter implements Visitor {
    visitCircle(c: Circle): string {
        return `<circle cx="0" cy="0" r="${c.radius}"/>`;
    }
    visitRectangle(r: Rectangle): string {
        return `<rect width="${r.width}" height="${r.height}"/>`;
    }
}
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Open/Closed: add operations without changing elements | Must update all visitors when adding element |
| Single Responsibility: move operations to visitor | Visitors may lack access to private fields |
| Accumulate state while traversing | |

## Related Patterns
- **Composite**: Visitor can operate over Composite tree
- **Iterator**: Use with Visitor to traverse complex structures
