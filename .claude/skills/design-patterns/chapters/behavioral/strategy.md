# Strategy Pattern

## Intent
Define a family of algorithms, encapsulate each one, and make them interchangeable.

## Structure
```
Context ──────► Strategy (interface)
- strategy       + execute(data)
+ setStrategy()        │
+ doWork() {     ┌─────┼─────┐
   strategy.execute()  │     │
 }             StratA StratB StratC
```

## When to Use
✅ Many related classes differ only in behavior  
✅ Need different algorithm variants  
✅ Avoid exposing complex algorithm structures  
✅ Switch algorithms at runtime  

## Example: Payment Processing

### Python
```python
from abc import ABC, abstractmethod

class PaymentStrategy(ABC):
    @abstractmethod
    def pay(self, amount: float) -> str:
        pass

class CreditCardPayment(PaymentStrategy):
    def __init__(self, card_number: str):
        self.card = card_number[-4:]
    def pay(self, amount: float) -> str:
        return f"Paid ${amount} with card ending {self.card}"

class PayPalPayment(PaymentStrategy):
    def __init__(self, email: str):
        self.email = email
    def pay(self, amount: float) -> str:
        return f"Paid ${amount} via PayPal ({self.email})"

class CryptoPayment(PaymentStrategy):
    def __init__(self, wallet: str):
        self.wallet = wallet[:8]
    def pay(self, amount: float) -> str:
        return f"Paid ${amount} in crypto to {self.wallet}..."

class ShoppingCart:
    def __init__(self):
        self.items = []
        self.payment_strategy = None
    
    def add(self, item: str, price: float):
        self.items.append((item, price))
    
    def set_payment(self, strategy: PaymentStrategy):
        self.payment_strategy = strategy
    
    def checkout(self) -> str:
        total = sum(price for _, price in self.items)
        return self.payment_strategy.pay(total)

# Usage
cart = ShoppingCart()
cart.add("Book", 29.99)
cart.add("Coffee", 4.99)

cart.set_payment(CreditCardPayment("1234567890123456"))
print(cart.checkout())  # Paid $34.98 with card ending 3456

cart.set_payment(PayPalPayment("user@email.com"))
print(cart.checkout())  # Paid $34.98 via PayPal
```

### TypeScript
```typescript
interface CompressionStrategy {
    compress(file: string): string;
}

class ZipCompression implements CompressionStrategy {
    compress(file: string): string {
        return `${file}.zip`;
    }
}

class RarCompression implements CompressionStrategy {
    compress(file: string): string {
        return `${file}.rar`;
    }
}

class Compressor {
    constructor(private strategy: CompressionStrategy) {}
    
    setStrategy(strategy: CompressionStrategy) {
        this.strategy = strategy;
    }
    
    compressFile(file: string): string {
        return this.strategy.compress(file);
    }
}
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Swap algorithms at runtime | Clients must know strategies |
| Isolate algorithm implementation | Overkill for few algorithms |
| Replace inheritance with composition | |
| Open/Closed | |

## Related Patterns
- **State**: Similar structure; State changes behavior based on internal state
- **Template Method**: Uses inheritance; Strategy uses composition
- **Command**: Commands can be strategies
