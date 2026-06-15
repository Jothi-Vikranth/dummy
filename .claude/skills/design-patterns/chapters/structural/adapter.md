# Adapter Pattern

## Intent
Convert the interface of a class into another interface clients expect. Adapter lets classes work together that couldn't otherwise because of incompatible interfaces.

## Structure
```
Client ──────► Target (interface)
                  │
                  ▼
              Adapter ──has-a──► Adaptee
              + request() {        + specificRequest()
                 adaptee.specificRequest()
               }
```

## Participants
- **Target**: Interface client expects
- **Adaptee**: Existing class with incompatible interface
- **Adapter**: Converts Adaptee interface to Target
- **Client**: Uses Target interface

## When to Use
✅ Use existing class with incompatible interface  
✅ Create reusable class that cooperates with unrelated classes  
✅ Integrate legacy code with new systems  

## Example: Payment Gateway Integration

### Python
```python
from abc import ABC, abstractmethod

# Target interface
class PaymentProcessor(ABC):
    @abstractmethod
    def pay(self, amount: float) -> dict:
        pass

# Adaptee - third-party service with different interface
class StripeAPI:
    def create_charge(self, amount_cents: int, currency: str) -> dict:
        return {"id": f"ch_{amount_cents}", "status": "succeeded"}

# Adapter
class StripeAdapter(PaymentProcessor):
    def __init__(self, stripe: StripeAPI):
        self._stripe = stripe
    
    def pay(self, amount: float) -> dict:
        # Convert dollars to cents
        response = self._stripe.create_charge(int(amount * 100), "usd")
        return {
            "status": "success" if response["status"] == "succeeded" else "failed",
            "transaction_id": response["id"]
        }

# Usage
processor = StripeAdapter(StripeAPI())
result = processor.pay(99.99)
```

### TypeScript
```typescript
interface PaymentProcessor {
    pay(amount: number): { status: string; transactionId: string };
}

class StripeAPI {
    createCharge(amountCents: number, currency: string) {
        return { id: `ch_${amountCents}`, status: "succeeded" };
    }
}

class StripeAdapter implements PaymentProcessor {
    constructor(private stripe: StripeAPI) {}
    
    pay(amount: number) {
        const response = this.stripe.createCharge(Math.round(amount * 100), "usd");
        return {
            status: response.status === "succeeded" ? "success" : "failed",
            transactionId: response.id
        };
    }
}
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Single Responsibility: separate conversion logic | Adds complexity |
| Open/Closed: add adapters without changing code | Sometimes simpler to change service directly |

## Related Patterns
- **Bridge**: Separates abstraction upfront; Adapter makes incompatible work
- **Decorator**: Same interface; Adapter changes interface
- **Facade**: New interface to subsystem; Adapter reuses existing
