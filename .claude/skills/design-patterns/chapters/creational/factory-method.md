# Factory Method Pattern

## Intent

Define an interface for creating an object, but let subclasses decide which class to instantiate. Factory Method lets a class defer instantiation to subclasses.

## Structure

```
┌─────────────────────────────────────────────────────────────────┐
│                          Creator                                 │
│  ─────────────────────────────────────────────────────────────  │
│  + someOperation()                                               │
│  + createProduct(): Product  ◄─── factory method (abstract)     │
└───────────────────────────────┬─────────────────────────────────┘
                                │
                ┌───────────────┴───────────────┐
                │                               │
┌───────────────▼──────────────┐  ┌────────────▼────────────────┐
│     ConcreteCreatorA         │  │     ConcreteCreatorB        │
│  ──────────────────────────  │  │  ─────────────────────────  │
│  + createProduct(): Product  │  │  + createProduct(): Product │
│    { return new ProductA }   │  │    { return new ProductB }  │
└──────────────────────────────┘  └─────────────────────────────┘
                │                               │
                │ creates                       │ creates
                ▼                               ▼
┌───────────────────────────────────────────────────────────────┐
│                      <<interface>>                             │
│                         Product                                │
│  ─────────────────────────────────────────────────────────────│
│  + operation()                                                 │
└───────────────────────────────┬───────────────────────────────┘
                                │
                ┌───────────────┴───────────────┐
                │                               │
┌───────────────▼──────────────┐  ┌────────────▼────────────────┐
│        ProductA              │  │        ProductB             │
│  ──────────────────────────  │  │  ─────────────────────────  │
│  + operation()               │  │  + operation()              │
└──────────────────────────────┘  └─────────────────────────────┘
```

## Participants

- **Product**: Defines interface of objects the factory method creates
- **ConcreteProduct**: Implements the Product interface
- **Creator**: Declares factory method returning Product; may define default implementation
- **ConcreteCreator**: Overrides factory method to return ConcreteProduct instance

## When to Use

✅ When you don't know exact types of objects your code will work with  
✅ When you want to provide users a way to extend internal components  
✅ When you want to save resources by reusing existing objects instead of rebuilding  

## Example: Logistics Application

### Python Implementation

```python
from abc import ABC, abstractmethod

# Product interface
class Transport(ABC):
    @abstractmethod
    def deliver(self) -> str:
        pass

# Concrete Products
class Truck(Transport):
    def deliver(self) -> str:
        return "Delivering by land in a truck"

class Ship(Transport):
    def deliver(self) -> str:
        return "Delivering by sea in a ship"

class Plane(Transport):
    def deliver(self) -> str:
        return "Delivering by air in a plane"

# Creator
class Logistics(ABC):
    @abstractmethod
    def create_transport(self) -> Transport:
        """Factory method"""
        pass
    
    def plan_delivery(self) -> str:
        # Call factory method to create transport
        transport = self.create_transport()
        # Use the product
        return f"Logistics: {transport.deliver()}"

# Concrete Creators
class RoadLogistics(Logistics):
    def create_transport(self) -> Transport:
        return Truck()

class SeaLogistics(Logistics):
    def create_transport(self) -> Transport:
        return Ship()

class AirLogistics(Logistics):
    def create_transport(self) -> Transport:
        return Plane()

# Client code
def deliver_cargo(logistics: Logistics):
    print(logistics.plan_delivery())

# Usage
deliver_cargo(RoadLogistics())  # Delivering by land in a truck
deliver_cargo(SeaLogistics())   # Delivering by sea in a ship
deliver_cargo(AirLogistics())   # Delivering by air in a plane
```

### TypeScript Implementation

```typescript
// Product interface
interface Transport {
    deliver(): string;
}

// Concrete Products
class Truck implements Transport {
    deliver(): string {
        return "Delivering by land in a truck";
    }
}

class Ship implements Transport {
    deliver(): string {
        return "Delivering by sea in a ship";
    }
}

// Creator
abstract class Logistics {
    abstract createTransport(): Transport;
    
    planDelivery(): string {
        const transport = this.createTransport();
        return `Logistics: ${transport.deliver()}`;
    }
}

// Concrete Creators
class RoadLogistics extends Logistics {
    createTransport(): Transport {
        return new Truck();
    }
}

class SeaLogistics extends Logistics {
    createTransport(): Transport {
        return new Ship();
    }
}

// Usage
const road = new RoadLogistics();
console.log(road.planDelivery());

const sea = new SeaLogistics();
console.log(sea.planDelivery());
```

### Java Implementation

```java
// Product interface
interface Transport {
    String deliver();
}

// Concrete Products
class Truck implements Transport {
    @Override
    public String deliver() {
        return "Delivering by land in a truck";
    }
}

class Ship implements Transport {
    @Override
    public String deliver() {
        return "Delivering by sea in a ship";
    }
}

// Creator
abstract class Logistics {
    public abstract Transport createTransport();
    
    public String planDelivery() {
        Transport transport = createTransport();
        return "Logistics: " + transport.deliver();
    }
}

// Concrete Creators
class RoadLogistics extends Logistics {
    @Override
    public Transport createTransport() {
        return new Truck();
    }
}

class SeaLogistics extends Logistics {
    @Override
    public Transport createTransport() {
        return new Ship();
    }
}

// Usage
public class Main {
    public static void main(String[] args) {
        Logistics logistics = new RoadLogistics();
        System.out.println(logistics.planDelivery());
        
        logistics = new SeaLogistics();
        System.out.println(logistics.planDelivery());
    }
}
```

## Pros and Cons

| Pros | Cons |
|------|------|
| Avoids tight coupling between creator and products | Code may become more complicated with many subclasses |
| Single Responsibility: product creation in one place | Requires subclass for each product type |
| Open/Closed: add new products without breaking existing code | |

## Related Patterns

- **Abstract Factory**: Often implemented with Factory Methods
- **Prototype**: No subclassing needed but requires initialization
- **Template Method**: Factory Method is a specialization of Template Method
