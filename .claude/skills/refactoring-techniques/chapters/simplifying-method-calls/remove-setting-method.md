# Remove Setting Method

*Simplifying Method Calls · refactoring.guru/remove-setting-method*

**Problem** — A field should be set only at creation and stay immutable afterward, yet a setter exposes it.

**Solution** — Remove the setter; set the field exclusively through constructor parameters.

**Why**
- Prevents unintended field modification.
- Enforces immutability for predictable behavior.
- Reduces coupling between objects.

**How to**
1. Ensure the constructor takes a parameter for the field (add one if missing).
2. Find all setter calls:
   - If called right after construction, move the argument into the constructor call and drop the setter.
   - If called within the constructor, replace it with direct field assignment.
3. Delete the setter method.

**Payoff** — Guarantees immutability after initialization; simpler reasoning about object state; fewer accidental modifications. Enables **Change Reference to Value** and pairs with **Replace Constructor with Factory Method**.
