# Decorator Pattern

## Intent
Attach additional responsibilities to an object dynamically. Decorators provide a flexible alternative to subclassing for extending functionality.

## Structure
```
        Component (interface)
        + operation()
              │
    ┌─────────┴─────────┐
    │                   │
ConcreteComponent    Decorator
+ operation()        - component: Component
                     + operation() {
                         component.operation()
                       }
                          │
              ┌───────────┴───────────┐
              │                       │
      ConcreteDecoratorA      ConcreteDecoratorB
      + operation() {         + operation() {
          extra behavior          component.operation()
          super.operation()       extra behavior
        }                       }
```

## Participants
- **Component**: Common interface for objects that can be decorated
- **ConcreteComponent**: Object to which behaviors can be added
- **Decorator**: Maintains reference to Component; conforms to Component interface
- **ConcreteDecorator**: Adds responsibilities to the component

## When to Use
✅ Add responsibilities dynamically and transparently  
✅ When extension by subclassing is impractical (too many combinations)  
✅ I/O streams, UI components, HTTP middleware  

## Example: Coffee Shop

### Python
```python
from abc import ABC, abstractmethod

# Component
class Coffee(ABC):
    @abstractmethod
    def get_description(self) -> str:
        pass
    
    @abstractmethod
    def get_cost(self) -> float:
        pass

# Concrete Component
class SimpleCoffee(Coffee):
    def get_description(self) -> str:
        return "Simple coffee"
    
    def get_cost(self) -> float:
        return 2.00

# Decorator base
class CoffeeDecorator(Coffee):
    def __init__(self, coffee: Coffee):
        self._coffee = coffee
    
    def get_description(self) -> str:
        return self._coffee.get_description()
    
    def get_cost(self) -> float:
        return self._coffee.get_cost()

# Concrete Decorators
class Milk(CoffeeDecorator):
    def get_description(self) -> str:
        return f"{self._coffee.get_description()}, milk"
    
    def get_cost(self) -> float:
        return self._coffee.get_cost() + 0.50

class Sugar(CoffeeDecorator):
    def get_description(self) -> str:
        return f"{self._coffee.get_description()}, sugar"
    
    def get_cost(self) -> float:
        return self._coffee.get_cost() + 0.25

class Whip(CoffeeDecorator):
    def get_description(self) -> str:
        return f"{self._coffee.get_description()}, whipped cream"
    
    def get_cost(self) -> float:
        return self._coffee.get_cost() + 0.75

# Usage - stack decorators
coffee = SimpleCoffee()
coffee = Milk(coffee)
coffee = Sugar(coffee)
coffee = Whip(coffee)

print(f"{coffee.get_description()}: ${coffee.get_cost():.2f}")
# Simple coffee, milk, sugar, whipped cream: $3.50
```

### TypeScript
```typescript
interface Coffee {
    getDescription(): string;
    getCost(): number;
}

class SimpleCoffee implements Coffee {
    getDescription(): string { return "Simple coffee"; }
    getCost(): number { return 2.00; }
}

abstract class CoffeeDecorator implements Coffee {
    constructor(protected coffee: Coffee) {}
    getDescription(): string { return this.coffee.getDescription(); }
    getCost(): number { return this.coffee.getCost(); }
}

class Milk extends CoffeeDecorator {
    getDescription(): string { return `${this.coffee.getDescription()}, milk`; }
    getCost(): number { return this.coffee.getCost() + 0.50; }
}

class Whip extends CoffeeDecorator {
    getDescription(): string { return `${this.coffee.getDescription()}, whip`; }
    getCost(): number { return this.coffee.getCost() + 0.75; }
}

// Usage
let coffee: Coffee = new SimpleCoffee();
coffee = new Milk(coffee);
coffee = new Whip(coffee);
console.log(`${coffee.getDescription()}: $${coffee.getCost()}`);
```

## Real-World Example: I/O Streams

```python
# Python I/O is decorator pattern
from io import BufferedReader, FileIO, TextIOWrapper

# FileIO → BufferedReader → TextIOWrapper (stacked decorators)
file = TextIOWrapper(BufferedReader(FileIO("file.txt", "r")))
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Extend behavior without subclassing | Many small objects |
| Add/remove at runtime | Hard to remove specific wrapper from stack |
| Combine behaviors via stacking | Order of decorators matters |
| Single Responsibility | |

## Related Patterns
- **Adapter**: Changes interface; Decorator keeps interface same
- **Composite**: Similar structure; Decorator adds responsibilities, Composite sums results
- **Strategy**: Changes object's guts; Decorator changes skin
