# Observer Pattern

## Intent
Define a one-to-many dependency between objects so that when one object changes state, all its dependents are notified and updated automatically.

## Structure
```
     Subject (Observable)
     - observers: Observer[]
     - state
     + attach(Observer)
     + detach(Observer)
     + notify() {
         for o in observers:
             o.update(this)
       }
     + getState()
            │
            │ notifies
            ▼
     Observer (interface)
     + update(subject)
            │
    ┌───────┴───────┐
    │               │
ObserverA       ObserverB
+ update()      + update()
```

## Participants
- **Subject (Observable)**: Knows its observers; provides attach/detach interface; sends notifications
- **Observer**: Interface for objects that should be notified of changes
- **ConcreteObserver**: Maintains reference to Subject; implements update to keep state consistent

## When to Use
✅ Change in one object requires changing others, unknown how many  
✅ Object should notify others without knowing who they are  
✅ Event handling, MVC, reactive programming  

## Example: Stock Market

### Python
```python
from abc import ABC, abstractmethod
from typing import List, Dict
from dataclasses import dataclass

# Observer interface
class StockObserver(ABC):
    @abstractmethod
    def update(self, stock: "Stock"):
        pass

# Subject
class Stock:
    def __init__(self, symbol: str, price: float):
        self.symbol = symbol
        self._price = price
        self._observers: List[StockObserver] = []
    
    def attach(self, observer: StockObserver):
        self._observers.append(observer)
    
    def detach(self, observer: StockObserver):
        self._observers.remove(observer)
    
    def notify(self):
        for observer in self._observers:
            observer.update(self)
    
    @property
    def price(self) -> float:
        return self._price
    
    @price.setter
    def price(self, value: float):
        old_price = self._price
        self._price = value
        if old_price != value:
            self.notify()

# Concrete Observers
class PriceAlert(StockObserver):
    def __init__(self, name: str, threshold: float):
        self.name = name
        self.threshold = threshold
    
    def update(self, stock: Stock):
        if stock.price > self.threshold:
            print(f"🚨 {self.name}: {stock.symbol} exceeded ${self.threshold}! Now ${stock.price}")

class StockDisplay(StockObserver):
    def __init__(self, name: str):
        self.name = name
    
    def update(self, stock: Stock):
        print(f"📊 {self.name}: {stock.symbol} = ${stock.price}")

class TradingBot(StockObserver):
    def __init__(self, name: str, buy_below: float, sell_above: float):
        self.name = name
        self.buy_below = buy_below
        self.sell_above = sell_above
    
    def update(self, stock: Stock):
        if stock.price < self.buy_below:
            print(f"🤖 {self.name}: BUY {stock.symbol} at ${stock.price}")
        elif stock.price > self.sell_above:
            print(f"🤖 {self.name}: SELL {stock.symbol} at ${stock.price}")

# Usage
apple = Stock("AAPL", 150.0)

# Add observers
display = StockDisplay("Main Display")
alert = PriceAlert("Price Alert", 160.0)
bot = TradingBot("AutoTrader", 140.0, 165.0)

apple.attach(display)
apple.attach(alert)
apple.attach(bot)

# Price changes trigger notifications
print("=== Price: $155 ===")
apple.price = 155.0

print("\n=== Price: $162 ===")
apple.price = 162.0

print("\n=== Price: $138 ===")
apple.price = 138.0

# Detach observer
apple.detach(display)
print("\n=== Price: $170 (display detached) ===")
apple.price = 170.0
```

### Event System (Common Implementation)

```python
from typing import Callable, Dict, List, Any

class EventEmitter:
    def __init__(self):
        self._listeners: Dict[str, List[Callable]] = {}
    
    def on(self, event: str, callback: Callable):
        """Subscribe to event"""
        if event not in self._listeners:
            self._listeners[event] = []
        self._listeners[event].append(callback)
        return lambda: self.off(event, callback)  # Return unsubscribe function
    
    def off(self, event: str, callback: Callable):
        """Unsubscribe from event"""
        if event in self._listeners:
            self._listeners[event].remove(callback)
    
    def emit(self, event: str, *args, **kwargs):
        """Notify all listeners"""
        if event in self._listeners:
            for callback in self._listeners[event]:
                callback(*args, **kwargs)

# Usage
class UserService(EventEmitter):
    def create_user(self, name: str, email: str):
        user = {"name": name, "email": email}
        print(f"Created user: {name}")
        self.emit("user_created", user)
        return user
    
    def delete_user(self, user: dict):
        print(f"Deleted user: {user['name']}")
        self.emit("user_deleted", user)

# Subscribe to events
service = UserService()

def send_welcome_email(user):
    print(f"  📧 Sending welcome email to {user['email']}")

def log_user_creation(user):
    print(f"  📝 Logging: User {user['name']} created")

def cleanup_user_data(user):
    print(f"  🗑️ Cleaning up data for {user['name']}")

service.on("user_created", send_welcome_email)
service.on("user_created", log_user_creation)
service.on("user_deleted", cleanup_user_data)

# Trigger events
user = service.create_user("John", "john@example.com")
service.delete_user(user)
```

### TypeScript
```typescript
interface Observer<T> {
    update(data: T): void;
}

class Subject<T> {
    private observers: Observer<T>[] = [];
    
    attach(observer: Observer<T>): void {
        this.observers.push(observer);
    }
    
    detach(observer: Observer<T>): void {
        const index = this.observers.indexOf(observer);
        if (index > -1) this.observers.splice(index, 1);
    }
    
    notify(data: T): void {
        this.observers.forEach(o => o.update(data));
    }
}

// Example: Newsletter
interface Article {
    title: string;
    content: string;
}

class Newsletter extends Subject<Article> {
    publish(article: Article): void {
        console.log(`Publishing: ${article.title}`);
        this.notify(article);
    }
}

class Subscriber implements Observer<Article> {
    constructor(private name: string) {}
    
    update(article: Article): void {
        console.log(`${this.name} received: "${article.title}"`);
    }
}

// Usage
const newsletter = new Newsletter();
newsletter.attach(new Subscriber("Alice"));
newsletter.attach(new Subscriber("Bob"));

newsletter.publish({ title: "Design Patterns", content: "..." });
```

## Push vs Pull Model

| Model | Description | Pros | Cons |
|-------|-------------|------|------|
| **Push** | Subject sends data with notification | Observer gets exactly what it needs | Subject must know what observers need |
| **Pull** | Subject notifies; observer fetches | Flexible for observers | Extra calls to subject |

## Pros and Cons
| Pros | Cons |
|------|------|
| Open/Closed: add subscribers without changing publisher | Subscribers notified in random order |
| Establish relations at runtime | Potential memory leaks if not detached |
| Loose coupling | Can cause cascade updates |

## Related Patterns
- **Mediator**: Centralizes communication; Observer is decentralized
- **Singleton**: Subject is often a Singleton
- **Command**: Commands can be observers
